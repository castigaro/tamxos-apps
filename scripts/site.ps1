# Reads scripts/site.env, finds the TamXOs checkout, loads its scripts/site.ps1 for the Docker host and the key, and reads the programs' app.txt.
$script:AppsValues = @{}
$appsSiteFile = Join-Path $PSScriptRoot "site.env"
if (Test-Path $appsSiteFile) {
    foreach ($appsLine in Get-Content $appsSiteFile) {
        if ($appsLine -match '^\s*([A-Z0-9_]+)\s*=\s*(.*?)\s*$') { $script:AppsValues[$Matches[1]] = $Matches[2] }
    }
}
$script:AppsRoot = Split-Path $PSScriptRoot -Parent
$script:TamxosDir = $script:AppsValues["TAMXOS_DIR"]
if (-not $script:TamxosDir) { throw "scripts/site.env: TAMXOS_DIR is missing (see scripts/site.env.example)" }
if (-not (Test-Path (Join-Path $script:TamxosDir "kernel/main.tmxl"))) { throw "TAMXOS_DIR '$($script:TamxosDir)' is no TamXOs checkout" }
. (Join-Path $script:TamxosDir "scripts/site.ps1")

# The seed compiler of the TamXOs checkout.
function Get-Tamxlc {
    foreach ($exe in @("tamxlc.exe", "tamxlc")) {
        $path = Join-Path $script:TamxosDir "seed/target/release/$exe"
        if (Test-Path $path) { return $path }
    }
    throw "no tamxlc under $($script:TamxosDir)/seed/target/release; run cargo build --release in seed/"
}

# One program: its folder name, its directory and the lines of its app.txt.
function Read-App([string]$dir) {
    $file = Join-Path $dir "app.txt"
    if (-not (Test-Path $file)) { throw "$dir has no app.txt" }
    $values = @{}
    foreach ($line in Get-Content $file) {
        if ($line -match '^\s*([a-z]+)\s+(.*?)\s*$') { $values[$Matches[1]] = $Matches[2] }
    }
    foreach ($key in @("name", "version", "needs")) {
        if (-not $values[$key]) { throw "$file has no $key" }
    }
    if (-not (Test-Path (Join-Path $dir "main.tmxl"))) { throw "$dir has no main.tmxl" }
    return [pscustomobject]@{
        Id = Split-Path $dir -Leaf
        Dir = $dir
        Name = $values["name"]
        Version = [version]$values["version"]
        Needs = [version]$values["needs"]
        Icon = $values["icon"]
    }
}

# The programs named, or every program under programs/ when none is.
function Get-Apps([string[]]$names) {
    $root = Join-Path $script:AppsRoot "programs"
    if (-not $names -or $names.Count -eq 0) {
        $names = @(Get-ChildItem $root -Directory | Sort-Object Name | ForEach-Object { $_.Name })
    }
    $apps = @()
    foreach ($n in $names) {
        $dir = Join-Path $root $n
        if (-not (Test-Path $dir)) { throw "no program '$n' under programs/" }
        $apps += Read-App $dir
    }
    return $apps
}
