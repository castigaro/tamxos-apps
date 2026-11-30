# Copies programs onto a running TamXOs into /programs/<name>/ over SCP once its version meets each program's needs; -Shortcut puts each on the desktop of the user who logs in, with its picture; -Key names another key than the checkout's, as a PC may want.
param(
    [string[]]$Program = @(),
    [string]$Instance = "next",
    [string]$HostName = "",
    [int]$Port = 0,
    [string]$User = "tam",
    [string]$Key = "",
    [switch]$Shortcut,
    [int]$TimeoutSeconds = 20
)

$ErrorActionPreference = "Stop"
. (Join-Path $PSScriptRoot "site.ps1")

# An instance on the Docker host by its forwarded port, or a PC by its address.
if ($HostName -eq "") {
    $HostName = Get-SiteHost (Get-SiteAlias)
    if ($Port -eq 0) { $Port = if ($Instance -eq "next") { 2223 } else { 2222 } }
} elseif ($Port -eq 0) {
    $Port = 22
}

if ($Key -eq "") { $Key = Get-SiteKey }
$common = @("-i", $Key, "-o", "IdentitiesOnly=yes", "-o", "StrictHostKeyChecking=no", "-o", "UserKnownHostsFile=$env:TEMP/tamxos-known-hosts", "-o", "ConnectTimeout=$TimeoutSeconds", "-o", "PreferredAuthentications=publickey", "-o", "BatchMode=yes", "-o", "LogLevel=ERROR")
$sshOptions = @("-p", "$Port") + $common
$scpOptions = @("-O", "-r", "-P", "$Port") + $common
$target = "$User@$HostName"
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

$apps = Get-Apps $Program
$answer = Remote "version"
if ($answer -notmatch "TamXOs (\d+\.\d+\.\d+)") {
    Write-Output "FAIL: $target answers no TamXOs version"
    Write-Output $answer
    exit 1
}
$running = [version]$Matches[1]
Write-Output "OK: $target runs TamXOs $running"

$stageRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("tamxos-apps-" + [guid]::NewGuid().ToString("N").Substring(0, 8))
try {
    foreach ($app in $apps) {
        if ($running -lt $app.Needs) {
            Check $false "$($app.Name) $($app.Version) needs TamXOs $($app.Needs)" ""
            continue
        }
        # Only what runs goes over: the sources without the host tests, the pictures and app.txt.
        $stage = Join-Path $stageRoot $app.Id
        New-Item -ItemType Directory -Force $stage | Out-Null
        Get-ChildItem $app.Dir -File | Where-Object {
            ($_.Extension -eq ".tmxl" -and $_.Name -notlike "*_test.tmxl") -or $_.Extension -eq ".ppm" -or $_.Name -eq "app.txt"
        } | Copy-Item -Destination $stage
        & scp @scpOptions $stage "${target}:/programs/" 2>&1 | Out-Null
        Check ($LASTEXITCODE -eq 0) "scp copied $($app.Id) to /programs/$($app.Id)" "scp exit code $LASTEXITCODE"
        $ls = Remote "ls /programs/$($app.Id)"
        Check ($ls -match "main\.tmxl") "/programs/$($app.Id) holds main.tmxl" $ls
        if (-not $Shortcut) { continue }
        $list = Remote "shortcut"
        if ($list -match "(?m)^$([regex]::Escape($app.Name)): ") {
            Write-Output "OK: $User already has the shortcut $($app.Name), its command stays"
        } else {
            $added = Remote "shortcut add `"$($app.Name)`" start /programs/$($app.Id)"
            Check ($added -match "added $([regex]::Escape($app.Name)): ") "$User got the shortcut $($app.Name)" $added
        }
        if ($app.Icon) {
            $icon = Remote "shortcut icon `"$($app.Name)`" /programs/$($app.Id)/$($app.Icon)"
            Check ($icon -match "icon /programs/$($app.Id)/") "the shortcut $($app.Name) shows $($app.Icon)" $icon
        }
    }
} finally {
    Remove-Item -Recurse -Force $stageRoot -ErrorAction SilentlyContinue
}

if ($failures -eq 0) { Write-Output "OK: installed on $target"; exit 0 }
Write-Output "FAIL: $failures check(s) failed"
exit 1
