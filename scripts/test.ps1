# Checks every program's entries (main.tmxl and others with a kmain, such as chat's llm.tmxl) and runs its host tests (*_test.tmxl) with the tamxlc of the TamXOs checkout; a test passes with result 0.
param(
    [string[]]$Program = @()
)

$ErrorActionPreference = "Stop"
. (Join-Path $PSScriptRoot "site.ps1")

$tamxlc = Get-Tamxlc
$failures = 0
$passed = 0

function Check([bool]$ok, [string]$what, [string]$detail) {
    if ($ok) {
        Write-Output "OK: $what"
        $script:passed++
    } else {
        Write-Output "FAIL: $what"
        if ($detail -ne "") { Write-Output $detail }
        $script:failures++
    }
}

# A use path with a leading slash starts at the working directory under tamxlc, so /lib/ is the checkout's.
Push-Location $script:TamxosDir
try {
    foreach ($app in (Get-Apps $Program)) {
        foreach ($source in (Get-ChildItem $app.Dir -Filter "*.tmxl" | Where-Object { $_.Name -notlike "*_test.tmxl" -and (Select-String -Path $_.FullName -Pattern '^proc kmain\(' -Quiet) } | Sort-Object Name)) {
            $out = (& $tamxlc check $source.FullName 2>&1 | Out-String)
            Check ($LASTEXITCODE -eq 0 -and $out -match "checked:") "$($app.Id)/$($source.Name) compiles" $out
        }
        foreach ($test in (Get-ChildItem $app.Dir -Filter "*_test.tmxl" | Sort-Object Name)) {
            $out = (& $tamxlc run $test.FullName 2>&1 | Out-String)
            Check ($out -match "(?m)^result: 0\s*$") "$($app.Id)/$($test.Name) ends with result 0" $out
        }
    }
} finally {
    Pop-Location
}

if ($failures -eq 0) { Write-Output "OK: $passed check(s) passed"; exit 0 }
Write-Output "FAIL: $failures check(s) failed"
exit 1
