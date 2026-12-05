# Zips a program's folder as build\<name>.zip, the folder itself inside, for its rolling release <name>-latest, whose asset keeps its name from version to version; -Publish creates that release on GitHub or replaces its asset and text.
param(
    [Parameter(Mandatory = $true)][string]$Name,
    [switch]$Publish
)

$ErrorActionPreference = "Stop"
$root = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$dir = Join-Path $root "programs\$Name"
$appTxt = Join-Path $dir "app.txt"
if (-not (Test-Path $appTxt)) { throw "no program with an app.txt at $dir" }
$app = @{}
foreach ($line in Get-Content $appTxt) {
    $at = $line.IndexOf(" ")
    if ($at -gt 0) { $app[$line.Substring(0, $at)] = $line.Substring($at + 1).Trim() }
}
foreach ($key in @("name", "version", "needs")) { if (-not $app.ContainsKey($key)) { throw "app.txt of $Name names no $key" } }

Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$build = Join-Path $root "build"
New-Item -ItemType Directory -Force $build | Out-Null
$zipPath = Join-Path $build "$Name.zip"
if (Test-Path $zipPath) { Remove-Item -Force $zipPath }
$zip = [IO.Compression.ZipFile]::Open($zipPath, [IO.Compression.ZipArchiveMode]::Create)
try {
    $base = (Resolve-Path $dir).Path
    foreach ($f in (Get-ChildItem -Recurse -File $base | Sort-Object FullName)) {
        $rel = ("$Name/" + $f.FullName.Substring($base.Length + 1)) -replace '\\', '/'
        [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $f.FullName, $rel, [IO.Compression.CompressionLevel]::Optimal)
    }
} finally { $zip.Dispose() }
$hash = (Get-FileHash $zipPath -Algorithm SHA256).Hash.ToLower()
Write-Output ("{0} {1}: build\{2}.zip, {3:N0} KiB, sha256 {4}" -f $app["name"], $app["version"], $Name, ((Get-Item $zipPath).Length / 1KB), $hash)

if ($Publish) {
    $tag = "$Name-latest"
    $title = "$($app["name"]) $($app["version"])"
    $notes = Join-Path $build "$Name-notes.md"
    [IO.File]::WriteAllText($notes, @"
$($app["name"]) $($app["version"]) for TamXOs $($app["needs"]) or later. This release always carries the newest version as ``$Name.zip``.

Unzip it and copy the folder ``$Name`` to ``/programs/`` on TamXOs as an admin: from a FAT32 or exFAT USB stick with ``mount`` and ``cp -r /mnt/<stick>/$Name /programs/``, or over the network with ``scp -O -r $Name <admin>@<address>:/programs/``. It starts with ``start /programs/$Name``.

SHA-256 of ``$Name.zip``: ``$hash``
"@)
    & gh release view $tag 2>$null | Out-Null
    if ($LASTEXITCODE -eq 0) {
        & gh release upload $tag $zipPath --clobber
        if ($LASTEXITCODE -ne 0) { throw "gh release upload failed" }
        & gh release edit $tag --title $title --notes-file $notes
        if ($LASTEXITCODE -ne 0) { throw "gh release edit failed" }
    } else {
        & gh release create $tag $zipPath --title $title --notes-file $notes --target main
        if ($LASTEXITCODE -ne 0) { throw "gh release create failed" }
    }
    Remove-Item -Force $notes
    Write-Output "Published $title as $Name.zip in the release $tag"
}
