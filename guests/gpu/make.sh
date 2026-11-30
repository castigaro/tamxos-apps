#!/bin/sh
# Writes the gpu guest set into the directory given (default /out): Debian's kernel, a busybox initramfs with the daemon tamxd, NVIDIA's open modules, the GSP firmware and nvidia-smi, the command line, a disk with Ollama, its models, ffmpeg and the files of /videos, and the about file with the version of /app.txt.
set -e
out=${1:-/out}
mkdir -p "$out"
kernel=$(ls /boot/vmlinuz-* | head -1)
version=${kernel#/boot/vmlinuz-}
cp "$kernel" "$out/kernel"
work=$(mktemp -d)
mkdir -p "$work/bin" "$work/sbin" "$work/proc" "$work/sys" "$work/dev" "$work/etc" "$work/tmp" "$work/mnt" "$work/lib/modules" "$work/lib64" "$work/lib/x86_64-linux-gnu" "$work/etc/udhcpc"
cp /bin/busybox "$work/bin/busybox"
# The daemon of M61 that answers TamXOs over vsock.
cp /tamxd "$work/sbin/tamxd"
for name in sh mount umount setsid cttyhack echo uname cat ls ps sleep dmesg free date insmod mke2fs sync mkdir head grep cut sed lsmod udhcpc wget ar tar xz unxz ifconfig route ip ping nslookup hostname rm cp mv chmod test [ devmem; do
    ln -s busybox "$work/bin/$name"
done
# Debian's loader and C library, so that programs from Debian's packages run in the guest.
cp -L /lib64/ld-linux-x86-64.so.2 "$work/lib64/"
cp -L /lib/x86_64-linux-gnu/libc.so.6 "$work/lib/x86_64-linux-gnu/"
# The script udhcpc runs on a lease (Debian's busybox looks for it under /etc/udhcpc): the address and netmask, the default route and the name servers.
cat > "$work/etc/udhcpc/default.script" <<'DHCP'
#!/bin/sh
case "$1" in
    deconfig)
        ifconfig "$interface" 0.0.0.0 up
        ;;
    bound|renew)
        ifconfig "$interface" "$ip" netmask "${subnet:-255.255.255.0}" up
        while route del default dev "$interface" 2>/dev/null; do :; done
        for r in $router; do
            route add default gw "$r" dev "$interface"
            break
        done
        : > /etc/resolv.conf
        for d in $dns; do echo "nameserver $d" >> /etc/resolv.conf; done
        ;;
esac
exit 0
DHCP
chmod +x "$work/etc/udhcpc/default.script"
# The modules in the order they are loaded: the guest's disk, network card and vsock first, crc32c_generic ahead for the softdep of ext4 and jbd2, then the cards a guest takes over in M62 (e1000e, nvme, HD audio with the codec drivers that the controller cannot request in the initramfs, so they come before it).
wanted="crc32c_generic crc16 mbcache jbd2 ext4 virtio_blk failover net_failover virtio_net vsock vmw_vsock_virtio_transport_common vmw_vsock_virtio_transport e1000e nvme_core nvme snd_hda_codec_generic snd_hda_codec_realtek snd_hda_codec_hdmi snd_hda_intel bochs"
dep="/lib/modules/$version/modules.dep"
builtin="/lib/modules/$version/modules.builtin"
if [ ! -f "$dep" ]; then
    echo "make-gpu: no $dep" >&2
    exit 1
fi
modules=""
# Prints the module name of a path in modules.dep, with underscores for dashes.
modname() {
    b=${1##*/}
    echo "${b%%.ko*}" | tr - _
}
# Prints a pattern that matches a module's file name with dashes or underscores.
modpat() {
    echo "$1" | sed 's/_/[-_]/g'
}
# Unpacks one module file under its name into the initramfs, once.
add_module() {
    case " $modules " in *" $1 "*) return 0 ;; esac
    file="/lib/modules/$version/$2"
    case "$file" in
        *.ko.xz) busybox unxz -c "$file" > "$work/lib/modules/$1.ko" ;;
        *.ko) cp "$file" "$work/lib/modules/$1.ko" ;;
        *) echo "make-gpu: module $1 has a compression this script cannot unpack ($2)" >&2; exit 1 ;;
    esac
    modules="$modules $1"
}
# Adds a module after every module modules.dep names for it, in the order modprobe loads them (the list read backwards).
resolve() {
    pat=$(modpat "$1")
    line=$(grep -E "(^|/)$pat\.ko(\.[a-z]+)?:" "$dep" | head -1)
    if [ -z "$line" ]; then
        if [ -f "$builtin" ] && grep -qE "(^|/)$pat\.ko\$" "$builtin"; then
            echo "make-gpu: module $1 is built into the kernel"
            return 0
        fi
        echo "make-gpu: module $1 missing in Debian's kernel $version" >&2
        exit 1
    fi
    rev=""
    for d in ${line#*:}; do rev="$d $rev"; done
    for d in $rev; do add_module "$(modname "$d")" "$d"; done
    add_module "$1" "${line%%:*}"
}
for m in $wanted; do
    resolve "$m"
done
modules=${modules# }
gpu_modules=""
gpu_libs=""
# NVIDIA's open modules as DKMS installed them (nvidia-current-open is the module nvidia, -uvm nvidia_uvm, -modeset nvidia_modeset, -drm nvidia_drm for the guest's text console on the card), after ecdh_generic for nvidia's softdep; /init loads them only when a GPU of NVIDIA's is there.
before="$modules"
modules=" $modules"
for m in ecdh_generic nvidia_current_open nvidia_current_open_uvm nvidia_current_open_modeset nvidia_current_open_drm; do
    resolve "$m"
done
gpu_modules=${modules#" $before"}
gpu_modules=${gpu_modules# }
modules="$before"
firmware=$(ls -d /lib/firmware/nvidia/*/gsp_tu10x.bin | head -1)
if [ -z "$firmware" ]; then
    echo "make-gpu: no GSP firmware for Turing" >&2
    exit 1
fi
mkdir -p "$work${firmware%/*}"
cp -L "$firmware" "$work$firmware"
ln -s busybox "$work/bin/mknod"
smi=$(readlink -f /usr/bin/nvidia-smi)
cp -L "$smi" "$work/bin/nvidia-smi"
# nvidia-smi opens libnvidia-ml.so.1 at run time, so its libraries come from ldd of both, less the loader and the C library the image already has.
cp -L /usr/lib/x86_64-linux-gnu/libnvidia-ml.so.1 "$work/lib/x86_64-linux-gnu/libnvidia-ml.so.1"
gpu_libs="libnvidia-ml.so.1"
# Ollama's CUDA runner opens libcuda.so.1 (M64a), which opens libnvidia-ptxjitcompiler.so.1, and ffmpeg's cuda path opens libnvcuvid.so.1 (M64b); all come from the driver's packages, through Debian's alternative or its directory.
cuda=""
for name in libcuda.so.1 libnvidia-ptxjitcompiler.so.1 libnvcuvid.so.1; do
    file=""
    for d in /usr/lib/x86_64-linux-gnu /usr/lib/x86_64-linux-gnu/nvidia/current; do
        if [ -e "$d/$name" ]; then
            file=$(readlink -f "$d/$name")
            break
        fi
    done
    if [ -z "$file" ]; then
        echo "make-gpu: no $name" >&2
        exit 1
    fi
    cp -L "$file" "$work/lib/x86_64-linux-gnu/$name"
    cuda="$cuda $file"
    gpu_libs="$gpu_libs $name"
done
# amixer, which tamxd runs to unmute the sound card, and ALSA's configuration, which ffmpeg's libasound on the disk reads from /usr/share/alsa.
amixer=$(readlink -f /usr/bin/amixer)
mkdir -p "$work/usr/bin" "$work/usr/share"
cp -L "$amixer" "$work/usr/bin/amixer"
cp -rL /usr/share/alsa "$work/usr/share/alsa"
alsa_kib=$(du -sk "$work/usr/share/alsa" | cut -f1)
for lib in $(ldd "$smi" /usr/lib/x86_64-linux-gnu/libnvidia-ml.so.1 $cuda "$amixer" | sed -n 's/.*=> \(\/[^ ]*\) .*/\1/p' | sort -u); do
    name=${lib##*/}
    case " libc.so.6 ld-linux-x86-64.so.2 $gpu_libs " in *" $name "*) continue ;; esac
    cp -L "$lib" "$work/lib/x86_64-linux-gnu/$name"
    gpu_libs="$gpu_libs $name"
done
cat > "$work/init" <<'INIT'
#!/bin/sh
mount -t proc proc /proc
mount -t sysfs sysfs /sys
mount -t devtmpfs devtmpfs /dev
# busybox insmod reads no parameters from the command line, so this hands a module its <name>.<param>=<value> words, Debian's nvidia_current_open files being the modules nvidia, nvidia_drm and so on.
params() {
    n=$(echo "$1" | sed 's/_current_open//')
    for w in $(cat /proc/cmdline); do
        case "$w" in "$n".*) echo "${w#"$n".}" ;; esac
    done
}
for m in MODULES; do
    insmod "/lib/modules/$m.ko" $(params "$m") || echo "init: insmod $m failed"
done
INIT
cat >> "$work/init" <<'INIT'
gpu=""
for v in /sys/bus/pci/devices/*/vendor; do
    [ "$(cat "$v" 2>/dev/null)" = 0x10de ] && gpu=1
done
if [ -n "$gpu" ]; then
    for m in GPU_MODULES; do
        insmod "/lib/modules/$m.ko" $(params "$m") || echo "init: insmod $m failed"
    done
    mknod -m 666 /dev/nvidiactl c 195 255
    mknod -m 666 /dev/nvidia0 c 195 0
    uvm=$(sed -n 's/^ *\([0-9]*\) nvidia-uvm$/\1/p' /proc/devices)
    if [ -n "$uvm" ]; then
        mknod -m 666 /dev/nvidia-uvm c "$uvm" 0
        mknod -m 666 /dev/nvidia-uvm-tools c "$uvm" 1
    else
        echo "init: no nvidia-uvm in /proc/devices"
    fi
    echo "init: nvidia modules loaded"
else
    echo "init: no NVIDIA GPU, nvidia modules skipped"
fi
mkdir -p /mnt/disk
if [ -b /dev/vda ] && mount -t ext4 /dev/vda /mnt/disk 2>/dev/null; then
    if [ -f /mnt/disk/ollama/start.sh ]; then
        ifconfig lo 127.0.0.1 up
        sh /mnt/disk/ollama/start.sh &
        echo "init: ollama started"
    fi
fi
INIT
cat >> "$work/init" <<'INIT'
ifconfig lo 127.0.0.1 up
ifconfig eth0 up 2>/dev/null
/sbin/tamxd &
echo "TamXOs guest ready"
exec setsid cttyhack sh
INIT
sed -i "s/GPU_MODULES/$gpu_modules/; s/MODULES/$modules/" "$work/init"
chmod +x "$work/init"
mknod -m 600 "$work/dev/console" c 5 1 || true
# The firmware and nvidia's module make the gpu initramfs large, so it is xz (CRC32, as the kernel's decompressor wants, and a 16 MiB dictionary) to fit a small TamFS.
(cd "$work" && find . | cpio -o -H newc --quiet | xz --check=crc32 --lzma2=preset=9,dict=16MiB -T1) > "$out/initrd"
printf 'console=tty0 console=ttyS0,115200 earlyprintk=serial,ttyS0,115200 rdinit=/init nokaslr noapic panic=-1 nvidia.NVreg_OpenRmEnableUnsupportedGpus=1 nvidia_drm.modeset=1 nvidia_drm.fbdev=1 video=HDMI-A-1:1920x1080@60e\n' > "$out/cmdline"
# The set's description for the program that takes guest sets over from the stick (M76b): titles, texts, memory, what it needs, the cards it fits and its start words, @gpu standing for this PC's card.
cat > "$out/about" <<'ABOUT'
title de Sprachmodelle und Videos auf der Grafikkarte
title en Language models and videos on the graphics card
text de Ollama mit dem Modell qwen2.5:0.5b für den Chat, ffmpeg für die Videos, NVIDIAs Treiber 550 mit der Firmware für Turing (GTX 16xx, RTX 20xx); Port 11434 geht ins LAN.
text en Ollama with the model qwen2.5:0.5b for the chat, ffmpeg for the videos, NVIDIA's driver 550 with the firmware for Turing (GTX 16xx, RTX 20xx); port 11434 reaches the LAN.
ram 4096
needs vtd
gpu 10de:1e00-1fff 10de:2180-21ff
start 4096 pci @gpu pci @gpu-audio shm 32 forward 11434
ABOUT
# The package's version from its app.txt, which TamXOs skips and a later package manager reads.
echo "version $(sed -n 's/^version //p' /app.txt)" >> "$out/about"
rm -rf "$work"
# The disk image of M64a from the tree the Dockerfile fetched: Ollama, its model, the libraries ldd names for Ollama and its runners beyond the initramfs' loader, C library and driver, and the script /init runs.
tree=/ollama-tree
runners="$tree/ollama/lib/ollama:$tree/ollama/lib/ollama/cuda_v12"
# The Vulkan runner needs a libvulkan.so.1 the guest does not have; the card is served by the CUDA runner.
rm -rf "$tree/ollama/lib/ollama/vulkan"
mkdir -p "$tree/lib"
ollama_libs=""
found=$(find "$tree/ollama/bin/ollama" "$tree/ollama/lib/ollama" -type f \( -name ollama -o -name '*.so*' \) | xargs env LD_LIBRARY_PATH="$runners" ldd 2>/dev/null || true)
for lib in $(echo "$found" | sed -n 's/.*=> \(\/[^ ]*\) .*/\1/p' | sort -u); do
    case "$lib" in "$tree"/*) continue ;; esac
    name=${lib##*/}
    case "$name" in libc.so.6|ld-linux-x86-64.so.2|libcuda.so*|libnvidia-*) continue ;; esac
    cp -L "$lib" "$tree/lib/$name"
    ollama_libs="$ollama_libs $name"
done
missing=$(echo "$found" | sed -n 's/^[[:space:]]*\([^ ]*\) => not found.*/\1/p' | sort -u | tr '\n' ' ')
if [ -n "$missing" ]; then
    echo "make-gpu: ldd finds no $missing" >&2
fi
# ffmpeg and ffprobe of M64b, which tamxd starts from /mnt/disk/ffmpeg/bin, with the libraries ldd names beyond those above, the initramfs' loader, C library and driver.
mkdir -p "$tree/ffmpeg/bin" "$tree/ffmpeg/lib"
cp -L /usr/bin/ffmpeg /usr/bin/ffprobe "$tree/ffmpeg/bin/"
ffmpeg_version=$(/usr/bin/ffmpeg -version | sed -n '1s/^ffmpeg version \([^ ]*\).*/\1/p')
found=$(ldd /usr/bin/ffmpeg /usr/bin/ffprobe 2>/dev/null || true)
for lib in $(echo "$found" | sed -n 's/.*=> \(\/[^ ]*\) .*/\1/p' | sort -u); do
    name=${lib##*/}
    case "$name" in libc.so.6|ld-linux-x86-64.so.2|libcuda.so*|libnvidia-*|libnvcuvid*) continue ;; esac
    if [ ! -e "$tree/lib/$name" ]; then
        cp -L "$lib" "$tree/ffmpeg/lib/$name"
    fi
done
missing=$(echo "$found" | sed -n 's/^[[:space:]]*\([^ ]*\) => not found.*/\1/p' | sort -u | tr '\n' ' ')
if [ -n "$missing" ]; then
    echo "make-gpu: ldd finds no $missing for ffmpeg" >&2
fi
cat > "$tree/ollama/start.sh" <<'START'
#!/bin/sh
# Starts Ollama's server from the guest's disk with its models and libraries; /init of the gpu guest runs it in the background.
export OLLAMA_MODELS=/mnt/disk/models
export OLLAMA_HOST=127.0.0.1:11434
export OLLAMA_KEEP_ALIVE=30m
export LD_LIBRARY_PATH=/mnt/disk/lib:/mnt/disk/ollama/lib/ollama:/mnt/disk/ollama/lib/ollama/cuda_v12
export HOME=/root
mkdir -p /var/log /root
exec /mnt/disk/ollama/bin/ollama serve >> /var/log/ollama.log 2>&1
START
chmod +x "$tree/ollama/start.sh"
# The files of a directory /videos mounted into the container go to /videos on the disk, which the guest sees at /mnt/disk/videos.
videos="none"
rm -rf "$tree/videos"
if [ -d /videos ] && [ -n "$(find /videos -maxdepth 1 -type f | head -1)" ]; then
    mkdir -p "$tree/videos"
    find /videos -maxdepth 1 -type f -exec cp -L {} "$tree/videos/" \;
    videos="$(find "$tree/videos" -type f | wc -l) $(du -sm "$tree/videos" | cut -f1)M"
fi
# The models line reads Ollama's manifests-v2 layout, which ollama create migrates to (0.68.2), else the old one.
# The image holds the tree and about a quarter more, sparse; the quarter stops at 1 GiB, since videos of several GB would otherwise leave GBs of empty space.
used=$(du -sm "$tree" | cut -f1)
headroom=$((used / 4 > 1024 ? 1024 : used / 4))
rm -f "$out/disk"
mkfs.ext4 -q -F -m 0 -L ollama -d "$tree" "$out/disk" "$((used + headroom + 64))M"
echo "make-gpu: gpu disk $(stat -c %s "$out/disk") bytes, $(($(stat -c %b "$out/disk") * $(stat -c %B "$out/disk"))) allocated, ollama $(cat "$tree/ollama/VERSION"), ffmpeg $ffmpeg_version, models $(cd "$tree/models/manifests-v2/ollama.com/library" 2>/dev/null || cd "$tree/models/manifests/registry.ollama.ai/library" && for m in */*; do printf '%s ' "${m%/*}:${m#*/}"; done)videos $videos, libraries$ollama_libs"
echo "make-gpu: gpu $(basename "$kernel") $(stat -c %s "$out/kernel") bytes, initrd $(stat -c %s "$out/initrd") bytes, modules $modules, gpu modules $gpu_modules, firmware ${firmware#/lib/firmware/}, libraries $gpu_libs, alsa amixer yes, /usr/share/alsa $alsa_kib KiB, tamxd $(stat -c %s /tamxd) bytes"
