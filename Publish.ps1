<#
.SYNOPSIS
    Builds the mod and packs it into a zip that Reloaded-II can install.
.DESCRIPTION
    Writes Publish/ff16.clothfix.zip, which holds the ff16.clothfix mod folder for Reloaded-II's Mods folder.
    The build goes to a private folder, so the copy in your Reloaded-II Mods folder is left alone.
#>
$ErrorActionPreference = 'Stop'

$root = $PSScriptRoot
$project = Join-Path $root 'src/ff16.clothfix/ff16.clothfix.csproj'
$publish = Join-Path $root 'Publish'
$staging = Join-Path $publish 'ff16.clothfix'
$zip = Join-Path $publish 'ff16.clothfix.zip'

Remove-Item $publish -Recurse -Force -ErrorAction SilentlyContinue

dotnet publish $project -c Release -o $staging -p:OutputPath="$publish/build/" -p:DebugType=none
if ($LASTEXITCODE -ne 0) { throw "dotnet publish failed with exit code $LASTEXITCODE" }

Compress-Archive -Path $staging -DestinationPath $zip
Write-Host "Packed $zip"
