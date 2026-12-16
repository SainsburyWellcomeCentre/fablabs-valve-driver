#!/usr/bin/env bash
# Build the release files and notes from the KiCad and SolidCraft sources.
# Usage: build-release.sh <output folder> <templates/release folder of fablabs-documentation>
# Writes the files to publish to <output folder>/files and the notes to <output folder>/notes.md.
# Needs kicad-cli, solidcraft-cli, zip and python3 on the PATH.
set -euo pipefail

name=valve_driver
mkdir -p "$1/files"
out=$(cd "$1" && pwd)
files="$out/files"
template=$(cd "$2" && pwd)
cd "$(dirname "$0")/../.."

# Work on a copy, so the sources are never changed. Renaming it also names the Gerbers.
work=.release-build
trap 'rm -rf .release-build' EXIT
rm -rf "$work"
mkdir -p "$work/fabrication"
for ext in kicad_pro kicad_pcb kicad_sch; do
  cp "hardware/eCAD/valve driver.$ext" "$work/$name.$ext"
done
pcb="$work/$name.kicad_pcb"
sch="$work/$name.kicad_sch"

# solidcraft-cli sometimes hangs at startup, so limit its time and try again.
export_part() {
  for attempt in 1 2 3; do
    timeout -k 5 120 solidcraft-cli run --in "$1" --out "$2" < /dev/null && return
    echo "Export of $2 failed (attempt $attempt)" >&2
  done
  return 1
}

# Covers: STEP for editing, STL for printing
for part in "top cover" "bottom cover" "top cover-pin header" "bottom cover-pin header"; do
  for format in step stl; do
    export_part "hardware/mCAD/$part.sc" "$files/$part.$format"
  done
done

# Gerber and drill files, measured from the board's lower left corner
kicad-cli pcb export gerbers --use-drill-file-origin --no-protel-ext \
  --layers F.Cu,B.Cu,F.Mask,B.Mask,F.Paste,B.Paste,F.SilkS,B.SilkS,Edge.Cuts \
  --output "$work/fabrication/" "$pcb"
kicad-cli pcb export drill --format gerber --drill-origin plot --output "$work/fabrication/" "$pcb"
mv "$work/fabrication/$name-PTH-drl.gbr" "$work/fabrication/${name}_PTH.gbr"
mv "$work/fabrication/$name-NPTH-drl.gbr" "$work/fabrication/${name}_NPTH.gbr"
rm -f "$files/Fabrication.zip"
(cd "$work/fabrication" && zip -q "$files/Fabrication.zip" ./*)

# Assembly: column names follow what JLCPCB expects
pos="$files/${name}_pick_and_place.csv"
bom="$files/${name}_BOM.csv"
kicad-cli pcb export pos --format csv --units mm --use-drill-file-origin --output "$pos" "$pcb"
sed -i '1s/.*/Designator,Comment,Footprint,Mid X,Mid Y,Rotation,Layer/' "$pos"
kicad-cli sch export bom --group-by Value,Footprint --ref-range-delimiter '' \
  --fields 'Value,Reference,Footprint,ALTIUM_VALUE,${QUANTITY},Description,PARTNUMBER,LCSC PART N.' \
  --labels 'Comment,Designator,Footprint,Value,Quantity,Description,Part Number,LCSC Part Number' \
  --output "$bom" "$sch"
sed -i 's/"valve driver-import-fps:/"/' "$bom"  # drop the footprint library name

# Assembled board
kicad-cli pcb export dxf --mode-single --output-units mm --use-drill-origin \
  --layers Edge.Cuts,F.Mask,F.SilkS --output "$files/${name}_PCBA.DXF" "$pcb"
kicad-cli pcb export step --force --drill-origin --output "$files/${name}_PCBA.step" "$pcb"

# Design sources, with their licence
git archive --format=zip --output "$files/source_code.zip" HEAD hardware

# Release notes: the shared template, this project's sections and values read from the board
repo=$(basename -s .git "$(git remote get-url origin)")
kicad-cli pcb export stats --format json --units mm --output "$work/stats.json" "$pcb"
python3 "$template/fill_release_notes.py" "$repo" .github/release-notes.md "$pcb" \
  "$work/stats.json" "$work/fabrication/$name-job.gbrjob" "$files" > "$out/notes.md"
