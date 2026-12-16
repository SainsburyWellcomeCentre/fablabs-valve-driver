#!/usr/bin/env bash
# Build the release files from the KiCad and SolidCraft sources.
# Usage: build-release.sh <tag> <output folder>
# Needs kicad-cli, solidcraft-cli and zip on the PATH.
set -euo pipefail

tag=$1
mkdir -p "$2"
out=$(cd "$2" && pwd)
cd "$(dirname "$0")/../.."

# Work on a copy inside the repository folder, so the sources are never changed.
trap 'rm -rf .release-build' EXIT
rm -rf .release-build
mkdir -p .release-build/PCB/{Fabrication,Assembly,Drawing} .release-build/3DP
cp -r hardware/eCAD .release-build/eCAD
pcb=".release-build/eCAD/valve driver.kicad_pcb"
sch=".release-build/eCAD/valve driver.kicad_sch"

# kicad-cli cannot override ${REVISION}, so write the tag into the copied title block.
sed -i "s|\${REVISION}|$tag|" "$sch"

# Fabrication: Gerbers and drill files, measured from the board's lower left corner.
kicad-cli pcb export gerbers --use-drill-file-origin \
  --layers F.Cu,B.Cu,F.Mask,B.Mask,F.Paste,B.Paste,F.SilkS,B.SilkS,Edge.Cuts \
  --output .release-build/PCB/Fabrication/ "$pcb"
kicad-cli pcb export drill --drill-origin plot --excellon-separate-th \
  --output .release-build/PCB/Fabrication/ "$pcb"

# Assembly: column names follow what JLCPCB expects.
kicad-cli pcb export pos --format csv --units mm --use-drill-file-origin \
  --output .release-build/PCB/Assembly/pick_and_place.csv "$pcb"
sed -i '1s/.*/Designator,Comment,Footprint,Mid X,Mid Y,Rotation,Layer/' .release-build/PCB/Assembly/pick_and_place.csv
kicad-cli sch export bom --group-by Value,Footprint --ref-range-delimiter '' \
  --fields 'Value,Reference,Footprint,ALTIUM_VALUE,${QUANTITY},Description,PARTNUMBER,LCSC PART N.' \
  --labels 'Comment,Designator,Footprint,Value,Quantity,Description,Part Number,LCSC Part Number' \
  --output .release-build/PCB/Assembly/BOM.csv "$sch"
sed -i 's/"valve driver-import-fps:/"/' .release-build/PCB/Assembly/BOM.csv
kicad-cli pcb render --side top --width 1600 --height 1400 --background opaque \
  --output ".release-build/PCB/Assembly/top view.png" "$pcb"

# Drawing
kicad-cli pcb export step --drill-origin --output ".release-build/PCB/Drawing/valve driver.step" "$pcb"
kicad-cli pcb export dxf --mode-single --output-units mm --use-drill-origin \
  --layers Edge.Cuts,F.Mask,F.SilkS --output ".release-build/PCB/Drawing/valve driver.dxf" "$pcb"

# The schematic has its own title block, so leave out KiCad's drawing sheet.
kicad-cli sch export pdf --exclude-drawing-sheet --no-background-color \
  --output "$out/Schematic.pdf" "$sch"

# 3D prints
for part in "top cover" "bottom cover" "top cover-pin header" "bottom cover-pin header"; do
  solidcraft-cli run --in "hardware/mCAD/$part.sc" --out ".release-build/3DP/$part.stl" < /dev/null
done

# The hardware licence asks for its notices to travel with the design.
cp hardware/LICENSE .release-build/PCB/LICENSE
cp hardware/LICENSE .release-build/3DP/LICENSE
rm -f "$out/PCB.zip" "$out/3DP.zip"
(cd .release-build/PCB && zip -qr "$out/PCB.zip" .)
(cd .release-build/3DP && zip -qr "$out/3DP.zip" .)
