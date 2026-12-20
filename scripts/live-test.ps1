# Installs the programs on tamxos-next as their pages say, with a shortcut for tam, and plays them on its local screen through QMP: a throwaway user logs in and opens a shell window, TamX Invaders starts a run, fires, turns, thrusts, pauses, goes back to the title and ends, TamX Puck starts a match against Glimm, hits the puck with QEMU's mouse, pauses, gives up and ends, plays a match blind from SSH with the word blind, plays a blind duel of two bots over the loop, joins a blind host from its window's menu and hosts a blind guest in its window, and with -Peer plays a blind duel against a host on another machine, TamX Mars asks for the language and the rover's name, walks, sleeps until day 2, calls the rover, drives, saves, leaves and goes on, takes a find on a visit to another world and plays its bot's three days blind; their logs are read over SSH; then TamXOs' small linux guest stands in for the gpu set, Chat's llm.tmxl reports its missing model server and Video plays test pictures blind.
param(
    [string]$ServerHost = "",
    [string]$RemoteAlias = "",
    [int]$Port = 2223,
    [string]$User = "tam",
    [string]$Container = "tamxos-next",
    [int]$TimeoutSeconds = 20,
    [string]$Peer = "",
    [string]$PeerUser = "tam",
    [string]$PeerKey = ""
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

function Ends-Done([string]$id, [string]$owner = "") {
    if ($owner -eq "") { $owner = $name }
    $ps = Remote "ps"
    return [pscustomobject]@{ Ok = ($ps -match "(?m)^\s*$id\s+$owner\s+done 0\s"); Output = $ps }
}

# Waits until the process ended with 0 or the seconds passed.
function Wait-Done([string]$id, [string]$owner, [int]$seconds) {
    $deadline = (Get-Date).AddSeconds($seconds)
    do {
        $done = Ends-Done $id $owner
        if ($done.Ok) { return $done }
        Start-Sleep -Seconds 2
    } while ((Get-Date) -lt $deadline)
    return $done
}

# A duel's result from its log: win, lose or draw, the goals here and the rival's.
function Duel-Result([string]$log) {
    if ($log -match "tamxpuck: duel over (win|lose|draw) (\d+):(\d+) ticks (\d+)") {
        return [pscustomobject]@{ Ok = $true; Word = $Matches[1]; Me = [int]$Matches[2]; Rival = [int]$Matches[3]; Text = $Matches[0] }
    }
    return [pscustomobject]@{ Ok = $false; Text = "no result" }
}

# Whether two sides' results are the same match seen from either end.
function Duel-Mirrored($a, $b) {
    if (-not $a.Ok -or -not $b.Ok -or $a.Me -ne $b.Rival -or $a.Rival -ne $b.Me) { return $false }
    if ($a.Word -eq "draw") { return $b.Word -eq "draw" }
    if ($a.Word -eq "win") { return $b.Word -eq "lose" }
    return $b.Word -eq "win"
}

# The duel's network lines of a log, for the record.
function Show-Net([string]$who, [string]$log) {
    foreach ($m in [regex]::Matches($log, "tamxpuck: duel (net|over|goal)[^\r\n]*")) { Write-Output "  ${who}: $($m.Value)" }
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
$madeMarsShortcut = $false
$game = "TamX Invaders"
$puck = "TamX Puck"
$mars = "TamX Mars"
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

    # 7: A blind duel of two bots over the loop: a host to two goals and a guest at 127.0.0.1, both started from SSH, end the same match seen from either end; the guest measures round trips and both end with 0.
    $hostId = Started (Remote "start /programs/tamxpuck duel host 7300 bot blind goals 2")
    $hlog = Wait-Log $hostId "tamxpuck: duel host 7300 at" 20
    Check ($hlog -match "tamxpuck: duel host 7300 at \d+\.\d+\.\d+\.\d+") "a blind host listens on 7300" $hlog
    $guestId = Started (Remote "start /programs/tamxpuck duel join 127.0.0.1 7300 bot blind")
    Check ($guestId -ne "0") "a blind guest joins 127.0.0.1" ""
    $glog = Wait-Log $guestId "tamxpuck: duel (over|lost|protocol|refused|no answer)" 240
    $hlog = Wait-Log $hostId "tamxpuck: duel (left|lost|bye|protocol)" 60
    Check (($hlog -match "tamxpuck: duel start") -and ($glog -match "tamxpuck: duel start") -and ($glog -match "tamxpuck: duel joined arena stage 0 goals 2")) "host and guest logged the start of the duel" "$hlog`n$glog"
    $hr = Duel-Result $hlog
    $gr = Duel-Result $glog
    Check (Duel-Mirrored $hr $gr) "the blind duel ended the same on both sides: host $($hr.Text), guest $($gr.Text)" "$hlog`n$glog"
    Check ($glog -match "tamxpuck: duel net rtt \d+ gap \d+ records \d+") "the guest logged its round trips" $glog
    Check (($hlog -notmatch "duel (lost|protocol)") -and ($glog -notmatch "duel (lost|protocol)")) "nothing was lost or broken" "$hlog`n$glog"
    Show-Net "host" $hlog
    Show-Net "guest" $glog
    Check (Wait-Done $hostId "tam" 40).Ok "ps shows the blind host done with 0" ""
    Check (Wait-Done $guestId "tam" 20).Ok "ps shows the blind guest done with 0" ""

    # 8: The window joins a blind host to one goal from its menu: DUEL, JOIN, 127.0.0.1 typed and Enter; QEMU's mouse plays until the match ends, Esc leaves, Esc goes back to the title and QUIT ends the game. A log keeps its last 4 KiB, and while a window runs its threads take an ended process's entry at once, so the logs are read early and while their processes live; a blind duel stays three seconds after its end.
    $hostId = Started (Remote "start /programs/tamxpuck duel host 7300 bot blind goals 1")
    $hlog = Wait-Log $hostId "tamxpuck: duel host 7300 at" 20
    Check ($hlog -match "tamxpuck: duel host 7300 at") "a blind host listens on 7300 for the window" $hlog
    $start = Invoke-Qmp ((Type-Steps "start /programs/tamxpuck" $true) + (Pause 8))
    Check $start.Ok "QMP typed start /programs/tamxpuck" $start.Output
    $pidJ = Find-Process "tamxpuck"
    Check ($pidJ -ne "") "ps shows tamxpuck running as $name" (Remote "ps")
    $j = Invoke-Qmp ((Key-Steps @("down")) + (Pause 0.3) + (Key-Steps @("ret")) + (Pause 1) + (Key-Steps @("down")) + (Pause 0.3) + (Key-Steps @("ret")) + (Pause 1) + (Type-Steps "127.0.0.1" $true) + (Pause 2))
    Check $j.Ok "QMP chose DUEL and JOIN and typed 127.0.0.1" $j.Output
    $early = Wait-Log $pidJ "tamxpuck: duel (start|lost|protocol|refused|no answer)" 30
    $log = ""
    for ($r = 0; $r -lt 40; $r++) {
        $log = Remote "log $pidJ"
        if ($log -match "tamxpuck: duel (over|lost|left|protocol|refused|no answer)") { break }
        Invoke-Qmp (Wiggle-Steps 6) | Out-Null
    }
    $hlog = Remote "log $hostId"
    $q = Invoke-Qmp ((Key-Steps @("esc")) + (Pause 4.5) + (Key-Steps @("esc")) + (Pause 1) + (Key-Steps @("up")) + (Pause 0.3) + (Key-Steps @("ret")) + (Pause 2))
    Check $q.Ok "QMP left the duel, went back to the title and quit" $q.Output
    $log = Remote "log $pidJ"
    $windowDone = Ends-Done $pidJ
    Check (In-Order ($early + "`n" + $log) @("tamxpuck: duel join 127.0.0.1 7300", "tamxpuck: duel joined", "tamxpuck: duel start", "tamxpuck: fps", "tamxpuck: duel over", "tamxpuck: duel bye", "tamxpuck: bye")) "the window logged join, joined, start, its frame rate, over, bye and bye in order" "$early`n$log"
    Check (Duel-Mirrored (Duel-Result $hlog) (Duel-Result $log)) "the window and the blind host saw the same match: $((Duel-Result $log).Text)" "$hlog`n$log"
    Show-Net "window" $log
    foreach ($m in [regex]::Matches($log, "tamxpuck: fps [^\r\n]*")) { Write-Output "  window: $($m.Value)" }
    Check $windowDone.Ok "ps shows the window done with 0" ""

    # 9: The window hosts with its bot from the start words, a blind guest joins over the loop; the window logs the guest's address, its frame rate in the duel and the end, then goes back to the title and quits.
    $start = Invoke-Qmp ((Type-Steps "start /programs/tamxpuck duel host bot goals 2" $true) + (Pause 8))
    Check $start.Ok "QMP typed start /programs/tamxpuck duel host bot goals 2" $start.Output
    $pidH = Find-Process "tamxpuck"
    $wlog = Wait-Log $pidH "tamxpuck: duel host 7300 at" 20
    Check ($wlog -match "tamxpuck: duel host 7300 at (\d+\.\d+\.\d+\.\d+)") "the window hosts on 7300" $wlog
    $own = ""
    if ($wlog -match "tamxpuck: duel host 7300 at (\d+\.\d+\.\d+\.\d+)") { $own = $Matches[1] }
    $guestId = Started (Remote "start /programs/tamxpuck duel join 127.0.0.1 bot blind")
    $early = Wait-Log $pidH "tamxpuck: duel (start|lost|protocol)" 30
    $glog = Wait-Log $guestId "tamxpuck: duel (over|lost|protocol|refused|no answer)" 300
    $wlog = Wait-Log $pidH "tamxpuck: duel (left|lost|bye|protocol)" 40
    Start-Sleep -Seconds 4
    $q = Invoke-Qmp ((Key-Steps @("esc")) + (Pause 1) + (Key-Steps @("up")) + (Pause 0.3) + (Key-Steps @("ret")) + (Pause 2))
    Check $q.Ok "QMP went back to the title and quit" $q.Output
    $wlog = Remote "log $pidH"
    $windowDone = Ends-Done $pidH
    Check ($own -ne "" -and $early -match "tamxpuck: duel guest from $([regex]::Escape($own))") "the window logged its guest from its own address $own" $early
    Check (In-Order ($early + "`n" + $wlog) @("tamxpuck: duel start", "tamxpuck: fps", "tamxpuck: duel over")) "the window logged its frame rate during the duel" "$early`n$wlog"
    Check (Duel-Mirrored (Duel-Result $wlog) (Duel-Result $glog)) "the window and the blind guest saw the same match: $((Duel-Result $wlog).Text)" "$wlog`n$glog"
    Show-Net "window" $wlog
    Show-Net "guest" $glog
    foreach ($m in [regex]::Matches($wlog, "tamxpuck: fps [^\r\n]*")) { Write-Output "  window: $($m.Value)" }
    Check $windowDone.Ok "ps shows the window done with 0" ""

    # 10: With -Peer, the program goes to the other machine too, a blind host waits there and a blind guest from here joins it out through the container's network; both see the same match.
    if ($Peer -ne "") {
        $pkey = $PeerKey
        if ($pkey -eq "") { $pkey = Get-SiteKey }
        if ($pkey.StartsWith("~")) { $pkey = Join-Path $HOME $pkey.Substring(1).TrimStart('/', '\') }
        $peerCommon = @("-i", $pkey, "-o", "IdentitiesOnly=yes", "-o", "StrictHostKeyChecking=no", "-o", "UserKnownHostsFile=$env:TEMP/tamxos-known-hosts", "-o", "ConnectTimeout=$TimeoutSeconds", "-o", "BatchMode=yes", "-o", "LogLevel=ERROR")
        $peerTarget = "$PeerUser@$Peer"
        $scpOut = (& scp -O -r @peerCommon (Join-Path $AppsRoot "programs\tamxpuck") "${peerTarget}:/programs/" 2>&1 | Out-String)
        Check ($LASTEXITCODE -eq 0) "scp copied programs/tamxpuck to /programs/ on $Peer" $scpOut
        $o = (& ssh -n @peerCommon $peerTarget "start /programs/tamxpuck duel host 7300 bot blind goals 2" 2>&1 | Out-String)
        $peerId = Started $o
        Check ($peerId -ne "0") "a blind host started on $Peer" $o
        Start-Sleep -Seconds 2
        $guestId = Started (Remote "start /programs/tamxpuck duel join $Peer 7300 bot blind")
        $glog = Wait-Log $guestId "tamxpuck: duel (over|lost|protocol|refused|no answer)" 240
        Start-Sleep -Seconds 3
        $plog = (& ssh -n @peerCommon $peerTarget "log $peerId" 2>&1 | Out-String)
        Check (Duel-Mirrored (Duel-Result $plog) (Duel-Result $glog)) "$Peer's host and the guest here saw the same match: $((Duel-Result $plog).Text)" "$plog`n$glog"
        Check (($plog -notmatch "duel (lost|protocol)") -and ($glog -notmatch "duel (lost|protocol)")) "nothing was lost or broken between the machines" "$plog`n$glog"
        Show-Net $Peer $plog
        Show-Net "guest" $glog
    }

    # 11: TamX Mars is installed as its page says, with tam's shortcut and its picture unless tam has it already.
    $folder = Join-Path $AppsRoot "programs\tamxmars"
    $scpOut = (& scp -O -r -P $Port @common $folder "${target}:/programs/" 2>&1 | Out-String)
    Check ($LASTEXITCODE -eq 0) "scp copied programs/tamxmars to /programs/ on $Container" $scpOut
    $listing = Remote "ls /programs/tamxmars"
    Check ($listing -match "main\.tmxl" -and $listing -match "icon\.ppm") "/programs/tamxmars holds main.tmxl and icon.ppm" $listing
    $had = (Remote "shortcut") -match "(?m)^$([regex]::Escape($mars)): "
    if (-not $had) {
        $added = Remote "shortcut add `"$mars`" start /programs/tamxmars"
        $madeMarsShortcut = $added -match "added $([regex]::Escape($mars)): "
        Check $madeMarsShortcut "tam added the shortcut $mars" $added
        $icon = Remote "shortcut icon `"$mars`" /programs/tamxmars/icon.ppm"
        Check ($icon -match "icon /programs/tamxmars/icon\.ppm") "tam gave $mars its picture" $icon
    }

    # 12: TamX Mars starts from the shell in the throwaway user's home and asks for the language; Down and Enter choose German, Enter begins a world, the second name is taken for the rover, and after the first morning W goes straight to the dome's door, where E sleeps until day 2. A log keeps its last 4 KiB, so it is read after every few steps.
    $start = Invoke-Qmp ((Type-Steps "start /programs/tamxmars" $true) + (Pause 8))
    Check $start.Ok "QMP typed start /programs/tamxmars" $start.Output
    $pidM = Find-Process "tamxmars"
    Check ($pidM -ne "") "ps shows tamxmars running as $name" (Remote "ps")
    $q = Invoke-Qmp ((Key-Steps @("down")) + (Pause 0.3) + (Key-Steps @("ret")) + (Pause 1) + (Key-Steps @("ret")) + (Pause 1) + (Key-Steps @("right")) + (Pause 0.3) + (Key-Steps @("ret")) + (Pause 4) + (Key-Steps @("ret")) + (Pause 1))
    Check $q.Ok "QMP chose the language, began a world and named the rover" $q.Output
    $log = Remote "log $pidM"
    Check (In-Order $log @("tamxmars: ready", "tamxmars: saves in /home/$name", "tamxmars: page language", "tamxmars: page title", "tamxmars: page name", "tamxmars: new world", "tamxmars: saved day 1 ", "tamxmars: page morning", "tamxmars: page play")) "tamxmars logged ready, its folder, the language, the title, the name, the new world, saved, and the first morning in order" $log
    $q = Invoke-Qmp ((Hold-Steps "w" 2.8) + (Pause 0.5) + (Key-Steps @("e")) + (Pause 9) + (Key-Steps @("ret")) + (Pause 1))
    Check $q.Ok "QMP walked to the dome's door and slept" $q.Output
    $log = Remote "log $pidM"
    Check (In-Order $log @("tamxmars: sleep", "tamxmars: saved day 2 ")) "the night passed and day 2 was saved" $log

    # 13: R calls the rover, which comes by itself, E gets in, W drives, E gets out; the menu saves, its last entry goes back to the title, Enter goes on where the world was left, and the title's last entry ends the game.
    $q = Invoke-Qmp ((Key-Steps @("r")) + (Pause 0.3))
    $log = Wait-Log $pidM "tamxmars: the rover is here" 40
    Check (In-Order $log @("tamxmars: call", "tamxmars: the rover is here")) "the rover came when it was called" $log
    $q = Invoke-Qmp ((Key-Steps @("e")) + (Pause 1.5) + (Hold-Steps "w" 2.5) + (Pause 1.5) + (Key-Steps @("e")) + (Pause 2))
    Check $q.Ok "QMP got in, drove and got out" $q.Output
    $log = Remote "log $pidM"
    Check (In-Order $log @("tamxmars: the rover is here", "tamxmars: in the rover", "tamxmars: out of the rover")) "tamxmars logged getting in and out" $log
    foreach ($m in [regex]::Matches($log, "tamxmars: fps [^\r\n]*")) { Write-Output $m.Value }
    $gaps = @([regex]::Matches($log, "sound gap (\d+)") | ForEach-Object { [int]$_.Groups[1].Value })
    Check ($gaps.Count -gt 0 -and ($gaps | Measure-Object -Maximum).Maximum -le 60) "TamX Mars fed the sound at least every 60 ms, also while its world grows (largest gap $(($gaps | Measure-Object -Maximum).Maximum) ms)" $log
    $q = Invoke-Qmp ((Key-Steps @("esc")) + (Pause 0.6) + (Key-Steps @("down")) + (Pause 0.3) + (Key-Steps @("ret")) + (Pause 1) + (Key-Steps @("esc")) + (Pause 0.6) + (Key-Steps @("esc")) + (Pause 0.6) + (Key-Steps @("up")) + (Pause 0.3) + (Key-Steps @("ret")) + (Pause 3))
    Check $q.Ok "QMP saved from the menu and went back to the title" $q.Output
    $log = Remote "log $pidM"
    $left = ""
    foreach ($m in [regex]::Matches($log, "tamxmars: saved day 2 at (\d+ \d+ rover \d+ \d+)")) { $left = $m.Groups[1].Value }
    Check ($left -ne "" -and (In-Order $log @("tamxmars: page menu", "tamxmars: saved day 2 ", "tamxmars: page title"))) "the world was saved at $left and the title came back" $log
    $q = Invoke-Qmp ((Key-Steps @("ret")) + (Pause 3) + (Key-Steps @("esc")) + (Pause 0.6) + (Key-Steps @("up")) + (Pause 0.3) + (Key-Steps @("ret")) + (Pause 3) + (Key-Steps @("up")) + (Pause 0.3) + (Key-Steps @("ret")) + (Pause 2))
    Check $q.Ok "QMP went on with the world, left it again and quit" $q.Output
    $log = Remote "log $pidM"
    $back = ""
    foreach ($m in [regex]::Matches($log, "tamxmars: go on at (\d+ \d+ rover \d+ \d+)")) { $back = $m.Groups[1].Value }
    Check ($left -ne "" -and $back -eq $left) "the world went on where it was left: $back" $log
    Check (In-Order $log @("tamxmars: go on", "tamxmars: page title", "tamxmars: bye")) "tamxmars logged going on, the title and bye in order" $log
    $done = Ends-Done $pidM
    Check $done.Ok "ps shows tamxmars done with 0" $done.Output
    $kept = Remote "ls /home/$name"
    Check ($kept -match "tamxmars-1\.save" -and $kept -match "tamxmars\.cfg") "the world and the settings lie in the home" $kept

    # 14: The word seed visits world 373, where a find lies straight behind the first steps: S walks backwards to it and E takes it on the way; the visit is not saved over the world that is there.
    $start = Invoke-Qmp ((Type-Steps "start /programs/tamxmars seed 373" $true) + (Pause 8) + (Key-Steps @("ret")) + (Pause 1))
    Check $start.Ok "QMP typed start /programs/tamxmars seed 373" $start.Output
    $pidS = Find-Process "tamxmars"
    $grab = @((Qmp-Line ([ordered]@{ execute = "input-send-event"; arguments = [ordered]@{ events = @([ordered]@{ type = "key"; data = [ordered]@{ down = $true; key = [ordered]@{ type = "qcode"; data = "s" } } }) } })), "sleep 11.4")
    for ($i = 0; $i -lt 6; $i++) { $grab += (Key-Steps @("e")) + (Pause 0.2) }
    $grab += (Hold-Steps "s" 0.1)
    $q = Invoke-Qmp ($grab + (Pause 1) + (Key-Steps @("esc")) + (Pause 0.6) + (Key-Steps @("up")) + (Pause 0.3) + (Key-Steps @("ret")) + (Pause 3) + (Key-Steps @("up")) + (Pause 0.3) + (Key-Steps @("ret")) + (Pause 2))
    Check $q.Ok "QMP walked to the find, took it, left and quit" $q.Output
    $log = Remote "log $pidS"
    Check (In-Order $log @("tamxmars: world 373 ", "tamxmars: new world", "tamxmars: took ", "tamxmars: page title", "tamxmars: bye")) "world 373 was visited and a find taken" $log
    Check ($log -notmatch "tamxmars: saved") "the visit was not saved" $log

    # 15: Started from SSH with the word blind, TamX Mars' bot plays three Mars days without a window to the sum stay_test.tmxl holds for the developer machine.
    $sum = (Select-String -Path (Join-Path $AppsRoot "programs\tamxmars\stay_test.tmxl") -Pattern '^const T_BLIND: u64 = (\d+)').Matches[0].Groups[1].Value
    $blindId = Started (Remote "start /programs/tamxmars blind")
    Check ($blindId -ne "0") "tamxmars started blind" ""
    $log = Wait-Log $blindId "tamxmars: blind done sum" 120
    Check ($log -match "tamxmars: blind done sum $sum ") "the blind stay ended with the sum $sum" $log
    foreach ($m in [regex]::Matches($log, "tamxmars: blind [^\r\n]*")) { Write-Output $m.Value }

    # 16: Chat, Video and Videos are installed as their pages say: their folders go to /programs/.
    foreach ($p in @("chat", "video", "videos")) {
        $scpOut = (& scp -O -r -P $Port @common (Join-Path $AppsRoot "programs\$p") "${target}:/programs/" 2>&1 | Out-String)
        Check ($LASTEXITCODE -eq 0) "scp copied programs/$p to /programs/ on $Container" $scpOut
    }

    # 17: TamXOs' small linux guest stands in for the gpu set, which needs a graphics card: it is built on the server from the checkout's docker/guest, reaches /vm/linux/ through this machine and boots to its daemon.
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

    # 18: Chat's llm.tmxl finds the guest by its name and, since it runs no model server, logs the daemon's refusal.
    $llmId = Started (Remote "start /programs/chat/llm.tmxl linux qwen2.5:0.5b hello")
    Check ($llmId -ne "0") "llm.tmxl started for the guest linux" ""
    $log = Wait-Log $llmId "llm: (error|no guest|status)" 30
    Check ($log -match "llm: error: cannot connect") "llm.tmxl found the guest and logged the missing model server" $log

    # 19: Video asks for 60 test pictures of 320x180 at 30 per second and plays them blind, every picture shown or dropped in about two seconds.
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
    if ($madeMarsShortcut) {
        $rm = Remote "shortcut rm `"$mars`""
        Check ($rm -match "removed $([regex]::Escape($mars))") "tam's shortcut $mars went again" $rm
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
