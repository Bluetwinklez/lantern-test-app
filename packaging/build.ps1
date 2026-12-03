param([Parameter(Mandatory)] [string] $OutputDirectory)
$ErrorActionPreference = 'Stop'
$repo = Split-Path $PSScriptRoot -Parent
Push-Location $repo
try {
    $version = (cargo metadata --no-deps --format-version 1 | ConvertFrom-Json).packages[0].version
    if ($LASTEXITCODE -or $version -notmatch '^\d+\.\d+\.\d+$') { throw 'Invalid package version.' }
    cargo build --release --locked --target x86_64-pc-windows-msvc
    if ($LASTEXITCODE) { throw 'Build failed.' }
    $exe = (Resolve-Path "target/x86_64-pc-windows-msvc/release/craft-hub-test-app.exe").Path
    New-Item -ItemType Directory -Force -Path $OutputDirectory | Out-Null
    $name = "craft-hub-test-app-$version-windows-x64.msi"
    $msi = Join-Path (Resolve-Path $OutputDirectory).Path $name
    wix build (Join-Path $PSScriptRoot 'test-app.wxs') -arch x64 -d "Version=$version" -d "Exe=$exe" -o $msi
    if ($LASTEXITCODE) { throw 'MSI build failed.' }
    Get-Item -LiteralPath $msi
} finally { Pop-Location }
