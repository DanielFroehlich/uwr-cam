#!/usr/bin/env bash
# Renders the geometry views for diagrams.md from the OpenSCAD models.
# The SCAD files (housing_params.scad) are the single source of truth;
# re-run this script after changing any parameter.
#
#   bash render_views.sh          (requires OpenSCAD >= 2021 on PATH)
#
# --camera = translate_x,y,z,rot_x,y,z,distance   (gimbal camera)
set -euo pipefail
cd "$(dirname "$0")"
OUT=renders
mkdir -p "$OUT"
OSC=(openscad --render --imgsize=1600,900 --colorscheme=Tomorrow --projection=o)
H=(-D view_horizontal=true -D cut_angle=180 -D cut_half=true)   # window -> right, 12 o'clock -> up, near half removed (independent of the SCAD default)

# 1. Full assembly, longitudinal half-section (side view)
"${OSC[@]}" -o "$OUT/assembly_cutaway.png" "${H[@]}" -D show_cutaway=true \
  --camera=-130,0,0,90,0,0,950 full_assembly.scad

# 2. Exploded assembly, 3/4 view, no cut
"${OSC[@]}" -o "$OUT/assembly_exploded.png" "${H[@]}" -D show_cutaway=false -D explode_distance=45 \
  --camera=-110,0,0,70,0,25,1250 full_assembly.scad

# 3. Front flange stack close-up (half-section, 12 o'clock region: bolt, gasket, cradle lip + foam ring)
"${OSC[@]}" -o "$OUT/front_flange_stack.png" "${H[@]}" -D show_cutaway=true \
  -D show_mount=false -D show_gland=false \
  --camera=-18,0,92,90,0,0,240 full_assembly.scad

# 4. Camera cradle, isometric from the rear (legs, snap fingers, centering leaves)
openscad --render --imgsize=1600,900 --colorscheme=Tomorrow --projection=p -o "$OUT/camera_cradle.png" \
  --camera=0,0,130,55,0,300,760 camera_cradle.scad

echo "Rendered: $(ls "$OUT" | tr '\n' ' ')"
