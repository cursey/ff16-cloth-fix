<#
.SYNOPSIS
    Builds the mod and packages it as a Reloaded-II release.
.DESCRIPTION
    Writes Publish/ToUpload: the mod package (.7z) and the release metadata Reloaded-II reads to
    find updates. Upload both to a GitHub release whose tag is the ModVersion in ModConfig.json,
    without a "v" (for example 1.0.0).

    The first run downloads Reloaded-II's publishing tools into Publish/Tools.
    The build goes to a private folder, so the copy in your Reloaded-II Mods folder is left alone.
.PARAMETER ChangelogPath
    Optional Markdown changelog shown by Reloaded-II for this version.
#>
param(
    [string] $ChangelogPath
)

$ErrorActionPreference = 'Stop'

$root = $PSScriptRoot
$project = Join-Path $root 'FF16ClothFix/FF16ClothFix.csproj'
$publish = Join-Path $root 'Publish'
$build = Join-Path $publish 'Build/ff16.clothfix'
$toUpload = Join-Path $publish 'ToUpload'
$tools = Join-Path $publish 'Tools'
$publisher = Join-Path $tools 'Reloaded.Publisher.exe'

if (-not (Test-Path $publisher)) {
    Write-Host 'Downloading Reloaded-II tools'
    $zip = Join-Path $publish 'Tools.zip'
    New-Item $publish -ItemType Directory -Force | Out-Null
    Invoke-WebRequest 'https://github.com/Reloaded-Project/Reloaded-II/releases/latest/download/Tools.zip' -OutFile $zip
    Expand-Archive $zip -DestinationPath $tools -Force
    Remove-Item $zip
}

Remove-Item (Join-Path $publish 'Build'), $toUpload -Recurse -Force -ErrorAction SilentlyContinue

dotnet publish $project -c Release -o $build -p:OutputPath="$publish/Build/obj/" -p:DebugType=none
if ($LASTEXITCODE -ne 0) { throw "dotnet publish failed with exit code $LASTEXITCODE" }

$arguments = @(
    '--modfolder', $build,
    '--packagename', 'ff16.clothfix',
    '--outputfolder', $toUpload,
    '--readmepath', (Join-Path $root 'README.md')
)
if ($ChangelogPath) { $arguments += '--changelogpath', (Resolve-Path $ChangelogPath) }

# The publisher targets .NET 5; let it run on the newer runtime that is installed.
$rollForward = $env:DOTNET_ROLL_FORWARD
$env:DOTNET_ROLL_FORWARD = 'Major'
try { & $publisher @arguments }
finally { $env:DOTNET_ROLL_FORWARD = $rollForward }
if ($LASTEXITCODE -ne 0) { throw "Reloaded.Publisher failed with exit code $LASTEXITCODE" }

Write-Host "Upload the files in $toUpload to a GitHub release tagged with the ModVersion."
