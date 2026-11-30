# Builds the gpu guest set: Debian's kernel and a busybox initramfs with the daemon tamxd from the TamXOs checkout (copy its docker/guest/tamxd.c here first), NVIDIA's open modules, Ollama with its smallest model and ffmpeg; the steps up to Ollama's download match TamXOs' docker/guest/Dockerfile of 1.1.0, so Docker reuses those layers.
FROM debian:trixie-20261005-slim
RUN apt-get update \
    && apt-get install -y --no-install-recommends linux-image-amd64 busybox-static cpio gzip gcc libc6-dev \
    && rm -rf /var/lib/apt/lists/*
# The GPU guest of M63: NVIDIA's open kernel modules built by DKMS for the kernel above (its headers of the same version), the GSP firmware and nvidia-smi from Debian's non-free components.
# Debian's 6.12 headers give pci_resize_resource a fourth argument that the 550 modules do not pass, so the first DKMS build fails, the source gets 0 (exclude no BAR) and dpkg builds again.
RUN sed -i 's/^Components: main$/Components: main contrib non-free non-free-firmware/' /etc/apt/sources.list.d/debian.sources \
    && version=$(ls /boot/vmlinuz-* | head -1 | sed 's|^/boot/vmlinuz-||') \
    && apt-get update \
    && { apt-get install -y --no-install-recommends "linux-headers-$version" dkms nvidia-open-kernel-dkms firmware-nvidia-gsp nvidia-smi libnvidia-ml1 xz-utils || true; } \
    && src=$(ls -d /usr/src/nvidia-current-open-* | head -1) \
    && if grep -q exclude_bars "/usr/src/linux-headers-${version%-amd64}-common/include/linux/pci.h"; then \
           sed -i 's/pci_resize_resource(pci_dev, NV_GPU_BAR1, requested_size)/pci_resize_resource(pci_dev, NV_GPU_BAR1, requested_size, 0)/' "$src/nvidia/nv-pci.c"; \
       fi \
    && dpkg --configure -a \
    && test -z "$(dpkg --audit)" \
    && depmod "$version" \
    && grep -q '^updates/dkms/nvidia-current-open.ko' "/lib/modules/$version/modules.dep" \
    && grep -q '^updates/dkms/nvidia-current-open-uvm.ko' "/lib/modules/$version/modules.dep" \
    && rm -rf /var/lib/apt/lists/*
# M64a: Ollama's CUDA runner opens libcuda.so.1, which opens libnvidia-ptxjitcompiler.so.1, both of the driver's version; e2fsprogs makes the disk image, curl and zstd fetch Ollama.
RUN apt-get update \
    && apt-get install -y --no-install-recommends libcuda1 libnvidia-ptxjitcompiler1 e2fsprogs curl ca-certificates zstd \
    && rm -rf /var/lib/apt/lists/*
# The Ollama release for the disk image, the latest on 2026-11-07 (gh api repos/ollama/ollama/releases/latest --jq .tag_name); pinned so the download layer stays cached, and written into the image as /ollama/VERSION.
ARG OLLAMA_VERSION=v0.40.15
RUN mkdir -p /ollama-tree/ollama /ollama-tree/models \
    && curl -fsSL "https://github.com/ollama/ollama/releases/download/$OLLAMA_VERSION/ollama-linux-amd64.tar.zst" | zstd -d | tar -x -C /ollama-tree/ollama \
    && test -x /ollama-tree/ollama/bin/ollama \
    && test -d /ollama-tree/ollama/lib/ollama/cuda_v12 \
    && rm -rf /ollama-tree/ollama/lib/ollama/cuda_v13 \
    && echo "$OLLAMA_VERSION" > /ollama-tree/ollama/VERSION
# The models pulled one after the other into the tree's models directory through a server that needs no GPU for that; OLLAMA_MODELS is Ollama's own variable, hence the other name.
ARG OLLAMA_MODELS_PULL="qwen2.5:0.5b"
RUN export OLLAMA_MODELS=/ollama-tree/models OLLAMA_HOST=127.0.0.1:11434 HOME=/tmp/ollama-home \
    && { /ollama-tree/ollama/bin/ollama serve > /tmp/ollama-serve.log 2>&1 & pid=$!; } \
    && for i in $(seq 60); do /ollama-tree/ollama/bin/ollama list > /dev/null 2>&1 && break; sleep 1; done \
    && for model in $OLLAMA_MODELS_PULL; do /ollama-tree/ollama/bin/ollama pull "$model" || exit 1; done \
    && /ollama-tree/ollama/bin/ollama list \
    && kill "$pid" \
    && { wait "$pid" || true; } \
    && test -d /ollama-tree/models/manifests \
    && rm -rf /tmp/ollama-serve.log /tmp/ollama-home
# 0.68.2: every model gets num_gpu 99 under its own name, since Ollama's estimate leaves part of a 4b model in the guest's one CPU and clients through the forward send no num_gpu; a step of its own, so the pull's layer stays cached.
RUN export OLLAMA_MODELS=/ollama-tree/models OLLAMA_HOST=127.0.0.1:11434 HOME=/tmp/ollama-home \
    && { /ollama-tree/ollama/bin/ollama serve > /tmp/ollama-serve.log 2>&1 & pid=$!; } \
    && for i in $(seq 60); do /ollama-tree/ollama/bin/ollama list > /dev/null 2>&1 && break; sleep 1; done \
    && for model in $OLLAMA_MODELS_PULL; do \
        printf 'FROM %s\nPARAMETER num_gpu 99\n' "$model" > /tmp/Modelfile \
        && /ollama-tree/ollama/bin/ollama create "$model" -f /tmp/Modelfile \
        && /ollama-tree/ollama/bin/ollama show --parameters "$model" | grep -q 'num_gpu *99' || exit 1; \
    done \
    && kill "$pid" \
    && { wait "$pid" || true; } \
    && rm -rf /tmp/Modelfile /tmp/ollama-serve.log /tmp/ollama-home
# M64b: ffmpeg and ffprobe for the disk image, and libnvcuvid1, the decode library of the driver's version that ffmpeg's cuda path opens, for the initramfs.
RUN apt-get update \
    && apt-get install -y --no-install-recommends ffmpeg libnvcuvid1 \
    && rm -rf /var/lib/apt/lists/*
# Video sound: amixer for the initramfs, which unmutes the card handed to the guest, and the configuration under /usr/share/alsa that ffmpeg's libasound reads.
RUN apt-get update \
    && apt-get install -y --no-install-recommends alsa-utils \
    && rm -rf /var/lib/apt/lists/*
COPY tamxd.c /tamxd.c
RUN gcc -static -Os -s -Wall -o /tamxd /tamxd.c
COPY app.txt /app.txt
COPY make.sh /make.sh
RUN chmod +x /make.sh
