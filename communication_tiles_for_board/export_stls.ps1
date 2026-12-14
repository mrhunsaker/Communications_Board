#Requires -Version 5.1

param(
    [string]$ScadFile = ".\communication_tiles.scad",
    [string]$OutputDir = ".\stl_output",
    [string]$OpenScadExe = "C:\Program Files\OpenSCAD\openscad.exe"
)

if (-not (Test-Path -LiteralPath $OpenScadExe)) {
    $cmd = Get-Command openscad -ErrorAction SilentlyContinue
    if ($cmd) {
        $OpenScadExe = $cmd.Source
    } else {
        throw "OpenSCAD executable not found. Pass -OpenScadExe 'path\to\openscad.exe'."
    }
}

if (-not (Test-Path -LiteralPath $ScadFile)) {
    throw "SCAD file not found: $ScadFile"
}

New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null

# Map each OpenSCAD module name directly to its corresponding tile value
$modules = [ordered]@{
    "tile_drink"    = "Drink"
    "tile_snack"    = "Snack"
    "tile_fidget"   = "Fidget"
    "tile_bathroom" = "Bathroom"
    "tile_hugs"     = "Hugs"
    "tile_quiet"    = "Quiet"
    "tile_tablet"   = "Tablet"
    "tile_outside"  = "Outside"
    "tile_play"     = "Play"
    "tile_all_done" = "All_Done"
    "tile_more"     = "More"
    "tile_go_home"  = "Go_Home"
    "tile_help"     = "Help"
    "tile_break"    = "Break"
}

foreach ($entry in $modules.GetEnumerator()) {
    $moduleName = $entry.Key
    $tileValue  = $entry.Value
    $outStl     = Join-Path -Path $OutputDir -ChildPath "$moduleName.stl"

    Write-Host "Exporting $moduleName -> $outStl"

    & $OpenScadExe `
        -o $outStl `
        -D "tile=`"$tileValue`"" `
        $ScadFile

    if ($LASTEXITCODE -ne 0) {
        Write-Warning "OpenSCAD exited with code $LASTEXITCODE for $moduleName"
    }
}

Write-Host "Done. STL files saved to: $OutputDir"