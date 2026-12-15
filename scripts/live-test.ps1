# Installs the programs on tamxos-next as their pages say, with a shortcut for tam, and plays them on its local screen through QMP: a throwaway user logs in and opens a shell window, TamX Invaders starts a run, fires, turns, thrusts, pauses, goes back to the title and ends, TamX Puck starts a match against Glimm, hits the puck with QEMU's mouse, pauses, gives up and ends and plays a match blind from SSH with the word blind, and their logs are read over SSH; then TamXOs' small linux guest stands in for the gpu set, Chat's llm.tmxl reports its missing model server and Video plays test pictures blind.
param(
    [string]$ServerHost = "",
    [string]$RemoteAlias = "",
    [int]$Port = 2223,
    [string]$User = "tam",
    [string]$Container = "tamxos-next",
    [int]$TimeoutSeconds = 20
)

$ErrorActionPreference = "Stop"
. (Join-Path $PSScriptRoot "site.ps1")
if ($RemoteAlias -eq "") { $RemoteAlias = Get-SiteAlias }
if ($ServerHost -eq "") { $ServerHost = Get-SiteHost $RemoteAlias }

$common = @("-i", (Get-SiteKey), "-o", "IdentitiesOnly=yes", "-o", "StrictHostKeyChecking=no", "-o", "UserKnownHostsFile=$env:TEMP/tamxos-known-hosts", "-o", "ConnectTimeout=$TimeoutSeconds", "-o", "PreferredAuthentications=publickey", "-o", "BatchMode=yes", "-o", "LogLevel=ERROR")
$sshOptions = @("-p", "$Port") + $common
$target = "$User@$ServerHost"
$alphabet = "abcdefghijklmnopqrstuvwxyz0123456789"
$iterations = 10000
$failures = 0

function Check([bool]$ok, [string]$what, [string]$detail) {
    if ($ok) {
        Write-Output "OK: $what"
    } else {
        Write-Output "FAIL: $what"
        if ($detail -ne "") { Write-Output $detail }
        $script:failures++
    }
}

# The server takes one SSH session per client slot; a connection right after another may be dropped, so an empty answer is retried.
function Remote([string]$command) {
    $out = ""
    for ($try = 1; $try -le 3; $try++) {
        $out = (& ssh @sshOptions $target $command 2>&1 | Out-String)
        if ($out.Trim() -ne "") { return $out }
        Start-Sleep -Seconds 3
    }
    return $out
}

function New-Secret([int]$length) {
    $bytes = [System.Security.Cryptography.RandomNumberGenerator]::GetBytes($length)
    return -join ($bytes | ForEach-Object { $alphabet[$_ % $alphabet.Length] })
}

# The hash string TamXOs stores, computed here with a fresh salt, so the password never crosses the network.
function Get-PasswordHash([string]$text) {
    $salt = [System.Security.Cryptography.RandomNumberGenerator]::GetBytes(16)
    $hash = [System.Security.Cryptography.Rfc2898DeriveBytes]::Pbkdf2([System.Text.Encoding]::UTF8.GetBytes($text), $salt, $iterations, [System.Security.Cryptography.HashAlgorithmName]::SHA256, 32)
    return 'pbkdf2-sha256$' + $iterations + '$' + [Convert]::ToHexString($salt).ToLower() + '$' + [Convert]::ToHexString($hash).ToLower()
}

# Bash prelude run inside the container: connects to QMP, checks the greeting, negotiates, and gives qmp() which sends one command and waits for its answer; events in between are skipped.
$qmpPrelude = @'
exec 3<>/dev/tcp/127.0.0.1/4444 || { echo QMP-NOCONNECT; exit 1; }
qmp_wait() {
    local line
    while IFS= read -r -t 5 line <&3; do
        case "$line" in
            '{"return"'*) return 0 ;;
            '{"error"'*) echo "QMP-ERROR $line"; return 1 ;;
        esac
    done
    echo "QMP-TIMEOUT"
    return 1
}
qmp() {
    printf '%s\n' "$1" >&3
    qmp_wait || exit 1
}
IFS= read -r -t 5 greeting <&3 || { echo QMP-NOGREETING; exit 1; }
case "$greeting" in
    *'"QMP"'*) ;;
    *) echo "QMP-BADGREETING $greeting"; exit 1 ;;
esac
qmp '{"execute":"qmp_capabilities"}'
'@

function Qmp-Line($command) {
    return "qmp '" + ($command | ConvertTo-Json -Compress -Depth 10) + "'"
}

# Runs the steps in one QMP connection; Ok is false when the connection, a command or a timeout failed.
function Invoke-Qmp([string[]]$steps) {
    $ErrorActionPreference = "Continue"
    $text = ($qmpPrelude + "`n" + ($steps -join "`n") + "`necho QMP-DONE`nexit 0`n") -replace "`r", ""
    $out = ($text | & ssh $RemoteAlias "docker exec -i $Container timeout 300 bash -s" 2>&1 | Out-String)
    return [pscustomobject]@{ Ok = ($out -match "QMP-DONE"); Output = $out }
}

# Steps that press and release one key, or a chord of keys, by QEMU qcodes and give the guest time to take the bytes.
function Key-Steps([string[]]$qcodes) {
    $keys = @()
    foreach ($q in $qcodes) { $keys += [ordered]@{ type = "qcode"; data = $q } }
    $command = [ordered]@{ execute = "send-key"; arguments = [ordered]@{ keys = $keys } }
    return @((Qmp-Line $command), "sleep 0.06")
}

$special = @{ ' ' = 'spc'; '/' = 'slash'; '.' = 'dot'; '-' = 'minus' }
# Steps that type text of a-z, 0-9, space, slash, dot and minus with the us layout.
function Type-Steps([string]$text, [bool]$enter) {
    $steps = @()
    foreach ($c in $text.ToCharArray()) {
        if ($special.ContainsKey([string]$c)) { $steps += Key-Steps @($special[[string]$c]) }
        elseif (($c -ge 'a' -and $c -le 'z') -or ($c -ge '0' -and $c -le '9')) { $steps += Key-Steps @([string]$c) }
        else { throw "cannot type '$c'" }
    }
    if ($enter) { $steps += Key-Steps @("ret") }
    return $steps
}

# The comma keeps the one step an array, or a list that starts with a pause would be joined into one string.
function Pause([double]$seconds) { return ,@("sleep $seconds") }

# Steps that hold one key down for the given seconds, so a program with raw keys sees a press and, later, the release.
function Hold-Steps([string]$qcode, [double]$seconds) {
    $steps = @()
    foreach ($down in @($true, $false)) {
        $events = @([ordered]@{ type = "key"; data = [ordered]@{ down = $down; key = [ordered]@{ type = "qcode"; data = $qcode } } })
        $steps += Qmp-Line ([ordered]@{ execute = "input-send-event"; arguments = [ordered]@{ events = $events } })
        if ($down) { $steps += "sleep $seconds" }
    }
    return $steps + @("sleep 0.3")
}

# Steps that move the mouse by dx and dy counts in one event, as a program with the raw mouse sees it.
function Mouse-Steps([int]$dx, [int]$dy) {
    $events = @([ordered]@{ type = "rel"; data = [ordered]@{ axis = "x"; value = $dx } }, [ordered]@{ type = "rel"; data = [ordered]@{ axis = "y"; value = $dy } })
    return @((Qmp-Line ([ordered]@{ execute = "input-send-event"; arguments = [ordered]@{ events = $events } })), "sleep 0.03")
}

# Steps that move the mouse to and fro for the given seconds, a stroke of 24 events each way.
function Wiggle-Steps([double]$seconds) {
    $steps = @()
    $strokes = [int]($seconds / 1.5)
    for ($s = 0; $s -lt $strokes; $s++) {
        $sx = 1
        if ($s % 2 -eq 1) { $sx = -1 }
        for ($i = 0; $i -lt 24; $i++) { $steps += Mouse-Steps (4 * $sx) (-3) }
        for ($i = 0; $i -lt 24; $i++) { $steps += Mouse-Steps (-2 * $sx) 3 }
    }
    return $steps
}

# The id of the newest live process of the throwaway user running the program.
function Find-Process([string]$program) {
    $ps = Remote "ps"
    $id = ""
    foreach ($line in ($ps -split "`n")) {
        if ($line -match "^\s*(\d+)\s+$name\s+(wait|ready|running|sleep)\s.*\s$program(\s|$)") { $id = $Matches[1] }
    }
    return $id
}

function Ends-Done([string]$id) {
    $ps = Remote "ps"
    return [pscustomobject]@{ Ok = ($ps -match "(?m)^\s*$id\s+$name\s+done 0\s"); Output = $ps }
}

# Runs a command on the Docker host itself.
function Server([string]$command) {
    $ErrorActionPreference = "Continue"
    return (& ssh $RemoteAlias $command 2>&1 | Out-String)
}

function Started([string]$out) {
    if ($out -match "started (\d+) ") { return $Matches[1] }
    return "0"
}

# Waits until the log of id matches pattern or seconds pass; the log.
function Wait-Log([string]$id, [string]$pattern, [int]$seconds) {
    $deadline = (Get-Date).AddSeconds($seconds)
    $log = ""
    do {
        $log = Remote "log $id"
        if ($log -match $pattern) { return $log }
        Start-Sleep -Seconds 2
    } while ((Get-Date) -lt $deadline)
    return $log
}

# The last n lines of a text.
function Tail-Lines([string]$text, [int]$n) {
    $lines = $text -split "`r?`n"
    if ($lines.Count -le $n) { return ($lines -join "`n") }
    return ($lines[($lines.Count - $n)..($lines.Count - 1)] -join "`n")
}

# True when the log holds the lines in this order.
function In-Order([string]$log, [string[]]$lines) {
    $at = 0
    foreach ($line in $lines) {
        $i = $log.IndexOf($line, $at)
        if ($i -lt 0) { return $false }
        $at = $i + $line.Length
    }
    return $true
}

$name = "lt" + (New-Secret 6)
$password = New-Secret 16
$created = $false
$loggedIn = $false
$madeShortcut = $false
$madePuckShortcut = $false
$game = "TamX Invaders"
$puck = "TamX Puck"
$guestId = "0"

try {
    # 1: the game is installed as its page says: its folder goes to /programs/, and tam's shortcut with its picture comes along unless tam has it already.
    $folder = Join-Path $AppsRoot "programs\tamxinvaders"
    $scpOut = (& scp -O -r -P $Port @common $folder "${target}:/programs/" 2>&1 | Out-String)
    Check ($LASTEXITCODE -eq 0) "scp copied programs/tamxinvaders to /programs/ on $Container" $scpOut
    $listing = Remote "ls /programs/tamxinvaders"
    Check ($listing -match "main\.tmxl" -and $listing -match "icon\.ppm") "/programs/tamxinvaders holds main.tmxl and icon.ppm" $listing
    $had = (Remote "shortcut") -match "(?m)^$([regex]::Escape($game)): "
    if (-not $had) {
        $added = Remote "shortcut add `"$game`" start /programs/tamxinvaders"
        $madeShortcut = $added -match "added $([regex]::Escape($game)): "
        Check $madeShortcut "tam added the shortcut $game" $added
        $icon = Remote "shortcut icon `"$game`" /programs/tamxinvaders/icon.ppm"
        Check ($icon -match "icon /programs/tamxinvaders/icon\.ppm") "tam gave $game its picture" $icon
    }

    $probe = Invoke-Qmp @()
    if (-not $probe.Ok) {
        Check $false "QMP answers inside $Container" $probe.Output
        throw "no QMP"
    }
    Write-Output "OK: QMP answers inside $Container"
    $set = Remote "keymap us"
    Check ($set -match "keymap us") "tam set the layout us" $set

    # 2: a throwaway user logs in at the console and opens a shell window.
    $added = Remote "useradd $name $(Get-PasswordHash $password)"
    $created = $added -match "added user $name "
    Check $created "tam added $name" $added
    if (-not $created) { throw "no test user" }
    $login = Invoke-Qmp ((Key-Steps @("esc")) + (Pause 0.3) + (Key-Steps @("ret")) + (Pause 0.3) + (Type-Steps $name $false) + (Key-Steps @("tab")) + (Pause 0.3) + (Type-Steps $password $true) + (Pause 2) + (Key-Steps @("ret")) + (Pause 1))
    Check $login.Ok "QMP typed the login with Tab between name and password and opened a shell window" $login.Output
    $loggedIn = $login.Ok

    # 3: TamX Invaders starts from the shell, the title's second entry switches to the low-poly look, Enter on the first starts a run, F11 goes full screen and back, Space fires while the arrows turn and W thrusts, Esc pauses, the pause menu's last entry goes back to the title and the title's last entry ends the game.
    $start = Invoke-Qmp ((Type-Steps "start /programs/tamxinvaders" $true) + (Pause 8))
    Check $start.Ok "QMP typed start /programs/tamxinvaders" $start.Output
    $pid3 = Find-Process "tamxinvaders"
    Check ($pid3 -ne "") "ps shows tamxinvaders running as $name" (Remote "ps")
    $k = Invoke-Qmp ((Key-Steps @("down")) + (Pause 0.3) + (Key-Steps @("ret")) + (Pause 1) + (Key-Steps @("up")) + (Pause 0.3) + (Key-Steps @("ret")) + (Pause 1) + (Key-Steps @("f11")) + (Pause 2) + (Key-Steps @("f11")) + (Pause 1) + (Hold-Steps "spc" 3) + (Hold-Steps "right" 1.5) + (Hold-Steps "w" 1) + (Pause 4) + (Key-Steps @("esc")) + (Pause 1) + (Key-Steps @("up")) + (Pause 0.3) + (Key-Steps @("ret")) + (Pause 1.5) + (Key-Steps @("up")) + (Pause 0.3) + (Key-Steps @("ret")) + (Pause 2))
    Check $k.Ok "QMP switched to low-poly, started a run, went full screen and back, fired, turned, thrust, paused and went back to the title and out" $k.Output
    $log = Remote "log $pid3"
    Check (In-Order $log @("tamxinvaders: ready", "tamxinvaders: graphics low-poly", "tamxinvaders: start", "tamxinvaders: full screen on", "tamxinvaders: full screen off", "tamxinvaders: fps", "tamxinvaders: pause", "tamxinvaders: bye")) "tamxinvaders logged ready, low-poly, start, full screen on and off, its frame rate, pause and bye in order" $log
    foreach ($m in [regex]::Matches($log, "tamxinvaders: fps [^\r\n]*")) { Write-Output $m.Value }
    $gaps = @([regex]::Matches($log, "sound gap (\d+)") | ForEach-Object { [int]$_.Groups[1].Value })
    Check ($gaps.Count -gt 0 -and ($gaps | Measure-Object -Maximum).Maximum -lt 60) "the sound was fed at least every 60 ms, the mixer's lead (largest gap $(($gaps | Measure-Object -Maximum).Maximum) ms)" $log
    $done = Ends-Done $pid3
    Check $done.Ok "ps shows tamxinvaders done with 0" $done.Output

    # 4: TamX Puck is installed as its page says, with tam's shortcut and its picture unless tam has it already.
    $folder = Join-Path $AppsRoot "programs\tamxpuck"
    $scpOut = (& scp -O -r -P $Port @common $folder "${target}:/programs/" 2>&1 | Out-String)
    Check ($LASTEXITCODE -eq 0) "scp copied programs/tamxpuck to /programs/ on $Container" $scpOut
    $listing = Remote "ls /programs/tamxpuck"
    Check ($listing -match "main\.tmxl" -and $listing -match "icon\.ppm") "/programs/tamxpuck holds main.tmxl and icon.ppm" $listing
    $had = (Remote "shortcut") -match "(?m)^$([regex]::Escape($puck)): "
    if (-not $had) {
        $added = Remote "shortcut add `"$puck`" start /programs/tamxpuck"
        $madePuckShortcut = $added -match "added $([regex]::Escape($puck)): "
        Check $madePuckShortcut "tam added the shortcut $puck" $added
        $icon = Remote "shortcut icon `"$puck`" /programs/tamxpuck/icon.ppm"
        Check ($icon -match "icon /programs/tamxpuck/icon\.ppm") "tam gave $puck its picture" $icon
    }

    # 5: TamX Puck starts from the shell, Enter on PLAY opens the list, Enter takes Glimm, the first free one; after the introduction and the countdown the mouse pushes the paddle forward into the serve, F11 goes full screen and back, the mouse plays on until the arena puts its first thing on the table, Esc pauses, GIVE UP goes back to the list, Esc to the title and QUIT ends the game.
    $start = Invoke-Qmp ((Type-Steps "start /programs/tamxpuck" $true) + (Pause 8))
    Check $start.Ok "QMP typed start /programs/tamxpuck" $start.Output
    $pidP = Find-Process "tamxpuck"
    Check ($pidP -ne "") "ps shows tamxpuck running as $name" (Remote "ps")
    $push = @()
    for ($i = 0; $i -lt 10; $i++) { $push += Mouse-Steps 0 (-24) }
    $p = Invoke-Qmp ((Key-Steps @("ret")) + (Pause 1) + (Key-Steps @("ret")) + (Pause 6.5) + $push + (Pause 1) + (Key-Steps @("f11")) + (Pause 2) + (Key-Steps @("f11")) + (Pause 1) + (Wiggle-Steps 6) + (Key-Steps @("esc")) + (Pause 1) + (Key-Steps @("up")) + (Pause 0.3) + (Key-Steps @("ret")) + (Pause 1.5) + (Key-Steps @("esc")) + (Pause 1) + (Key-Steps @("up")) + (Pause 0.3) + (Key-Steps @("ret")) + (Pause 2))
    Check $p.Ok "QMP chose Glimm, hit the serve with the mouse, went full screen and back, played, paused, gave up and went out" $p.Output
    $log = Remote "log $pidP"
    Check (In-Order $log @("tamxpuck: ready", "tamxpuck: select", "tamxpuck: match GLIMM", "tamxpuck: countdown", "tamxpuck: go", "tamxpuck: first hit", "tamxpuck: full screen on", "tamxpuck: full screen off", "tamxpuck: fps", "tamxpuck: pause", "tamxpuck: select", "tamxpuck: bye")) "tamxpuck logged ready, the list, the match against Glimm, the countdown and go, the first hit, full screen on and off, its frame rate, pause, the list and bye in order" $log
    Check ($log -match "tamxpuck: item ") "tamxpuck's arena put a thing on the table" $log
    foreach ($m in [regex]::Matches($log, "tamxpuck: fps [^\r\n]*")) { Write-Output $m.Value }
    $gaps = @([regex]::Matches($log, "sound gap (\d+)") | ForEach-Object { [int]$_.Groups[1].Value })
    Check ($gaps.Count -gt 0 -and ($gaps | Measure-Object -Maximum).Maximum -lt 60) "TamX Puck fed the sound at least every 60 ms (largest gap $(($gaps | Measure-Object -Maximum).Maximum) ms)" $log
    $done = Ends-Done $pidP
    Check $done.Ok "ps shows tamxpuck done with 0" $done.Output

    # 6: Started from SSH with the word blind, TamX Puck plays Glimm against Brakk from its fixed seed without a window, which ends 4 to 7 after 32894 ticks as on the developer machine.
    $blindId = Started (Remote "start /programs/tamxpuck blind")
    Check ($blindId -ne "0") "tamxpuck started blind" ""
    $log = Wait-Log $blindId "tamxpuck: headless" 120
    Check ($log -match "tamxpuck: headless 4:7 ticks 32894") "the blind match ended 4:7 after 32894 ticks" $log

    # 7: Chat, Video and Videos are installed as their pages say: their folders go to /programs/.
    foreach ($p in @("chat", "video", "videos")) {
        $scpOut = (& scp -O -r -P $Port @common (Join-Path $AppsRoot "programs\$p") "${target}:/programs/" 2>&1 | Out-String)
        Check ($LASTEXITCODE -eq 0) "scp copied programs/$p to /programs/ on $Container" $scpOut
    }

    # 8: TamXOs' small linux guest stands in for the gpu set, which needs a graphics card: it is built on the server from the checkout's docker/guest, reaches /vm/linux/ through this machine and boots to its daemon.
    $guestDir = Join-Path $TamxosDir "docker\guest"
    $null = Server "mkdir -p /tmp/tamxos-guest-build"
    & scp -q (Join-Path $guestDir "Dockerfile") (Join-Path $guestDir "make-guest.sh") (Join-Path $guestDir "tamxd.c") "${RemoteAlias}:/tmp/tamxos-guest-build/"
    $made = Server "sed -i 's/\r$//' /tmp/tamxos-guest-build/make-guest.sh && docker build -q -t tamxos-guest:local /tmp/tamxos-guest-build > /dev/null && docker run --rm -v /tmp/tamxos-guest:/out tamxos-guest:local /make-guest.sh"
    Check ($made -match "make-guest: vmlinuz-\S+ \d+ bytes, initrd \d+ bytes, .*tamxd \d+ bytes") "the checkout's linux guest is built on the server" $made
    $local = Join-Path $env:TEMP "tamxos-apps-guest"
    New-Item -ItemType Directory -Force $local | Out-Null
    foreach ($f in "kernel", "initrd", "cmdline") { & scp -q "${RemoteAlias}:/tmp/tamxos-guest/$f" (Join-Path $local $f) }
    $null = Remote "mkdir /vm"
    $null = Remote "mkdir /vm/linux"
    $up = (& scp -O -q -P $Port @common (Join-Path $local "kernel") (Join-Path $local "initrd") (Join-Path $local "cmdline") "${target}:/vm/linux/" 2>&1 | Out-String)
    Check ($LASTEXITCODE -eq 0) "kernel, initrd and cmdline reached /vm/linux" $up
    $out = Remote "vm start linux 512 shm 4"
    $guestId = Started $out
    Check ($guestId -ne "0") "vm start linux started the guest" $out
    $console = ""
    $deadline = (Get-Date).AddSeconds(120)
    do {
        Start-Sleep -Seconds 3
        $console = Remote "vm output $guestId 65536"
    } while ($console -notmatch "tamxd: listening on vsock port 5000" -and (Get-Date) -lt $deadline)
    Check ($console -match "tamxd: listening on vsock port 5000") "the guest's daemon listens" (Tail-Lines $console 10)

    # 9: Chat's llm.tmxl finds the guest by its name and, since it runs no model server, logs the daemon's refusal.
    $llmId = Started (Remote "start /programs/chat/llm.tmxl linux qwen2.5:0.5b hello")
    Check ($llmId -ne "0") "llm.tmxl started for the guest linux" ""
    $log = Wait-Log $llmId "llm: (error|no guest|status)" 30
    Check ($log -match "llm: error: cannot connect") "llm.tmxl found the guest and logged the missing model server" $log

    # 10: Video asks for 60 test pictures of 320x180 at 30 per second and plays them blind, every picture shown or dropped in about two seconds.
    $videoId = Started (Remote "start /programs/video test:60 linux 320x180")
    Check ($videoId -ne "0") "video started for the guest linux" ""
    $log = Wait-Log $videoId "video: \d+x\d+ \d+/\d+ fps|video: no guest|video: no shared|video: bad ring|video: error" 60
    Check ($log -match "video: video 320x180 30/1 60 \d+ test") "video got the first text frame of the test source" $log
    $videoOk = $false
    if ($log -match "video: 320x180 30/1 fps test, (\d+) shown, (\d+) dropped of 60 in (\d+) ms") {
        $videoOk = ([int]$Matches[1] + [int]$Matches[2] -eq 60) -and ([int]$Matches[3] -ge 1900) -and ([int]$Matches[3] -le 2600)
    }
    Check $videoOk "video took the 60 pictures out of the ring at 30 per second" $log
} catch {
    Write-Output "FAIL: $($_.Exception.Message)"
    $failures++
} finally {
    if ($guestId -ne "0") {
        $stop = Remote "vm stop $guestId"
        Check ($stop -match "stopped $guestId") "vm stop ended the guest" $stop
    }
    # A shell takes Esc as the start of a sequence and would eat the next byte, so Enter comes between.
    if ($loggedIn) { Invoke-Qmp ((Key-Steps @("esc")) + (Pause 0.3) + (Key-Steps @("ret")) + (Pause 0.3) + (Type-Steps "logout" $true) + (Pause 1)) | Out-Null }
    if ($created) {
        $gone = Remote "userdel $name"
        # userdel keeps the home, so the throwaway user's goes with it.
        Remote "rm -r /home/$name" | Out-Null
        Check ($gone -match "removed user $name") "userdel removed $name" $gone
    }
    if ($madePuckShortcut) {
        $rm = Remote "shortcut rm `"$puck`""
        Check ($rm -match "removed $([regex]::Escape($puck))") "tam's shortcut $puck went again" $rm
    }
    if ($madeShortcut) {
        $rm = Remote "shortcut rm `"$game`""
        Check ($rm -match "removed $([regex]::Escape($game))") "tam's shortcut $game went again" $rm
    }
}

if ($failures -eq 0) { Write-Output "OK: live test passed"; exit 0 }
Write-Output "FAIL: $failures check(s) failed"
exit 1
