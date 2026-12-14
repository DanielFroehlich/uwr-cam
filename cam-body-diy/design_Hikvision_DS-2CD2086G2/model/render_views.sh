#!/usr/bin/env bash
# Renders all diagram views for diagrams.md from the OpenSCAD models.
# The SCAD files (housing_params.scad) are the single source of truth;
# re-run this script after changing any parameter.
#
#   bash render_views.sh          (requires OpenSCAD >= 2021 on PATH)
#
# Framing uses --viewall --autocenter, so the camera only sets the viewing
# direction: --camera=tx,ty,tz,rx,ry,rz,dist (gimbal camera).
# Close-ups are framed by an axial clip band (clip_axial + clip_z_min/max).
set -euo pipefail
cd "$(dirname "$0")"
OUT=renders
mkdir -p "$OUT"
OSC=(openscad --render --imgsize=1600,1000 --colorscheme=Tomorrow --projection=o --viewall --autocenter)
CUT=(-D show_cutaway=true -D cut_angle=180)   # near half removed, section faces the camera

# 1. Overall system, top view: wall mount, articulation joint, housing orientation
"${OSC[@]}" -o "$OUT/assembly_top.png" \
  --camera=0,0,0,0,0,0,0 -D show_cutaway=false full_assembly.scad

# 2. Side cutaway half-section: camera behind the window, cradle, pins, cable, desiccant
"${OSC[@]}" -o "$OUT/assembly_cutaway.png" "${CUT[@]}" \
  -D show_lifter=false -D show_wall=false -D show_strain=false \
  --camera=0,0,0,65,0,25,0 full_assembly.scad

# 2b. Internal termination: camera stub -> camera cable -> RJ45 plug -> keystone -> external cable
"${OSC[@]}" -o "$OUT/internal_termination.png" "${CUT[@]}" \
  -D clip_axial=true -D clip_z_min=-235 -D clip_z_max=-85 \
  -D show_lifter=false -D show_wall=false -D show_strain=false \
  --camera=0,0,0,90,0,0,0 full_assembly.scad

# 3. Exploded assembly (pipe hidden so the internal stack is visible)
"${OSC[@]}" -o "$OUT/assembly_exploded.png" \
  -D show_cutaway=false -D explode_distance=45 -D show_pipe=false \
  -D show_mount=false -D show_lifter=false -D show_wall=false -D show_strain=false \
  --camera=0,0,0,65,0,25,0 full_assembly.scad

# 4. Front optical port: window / gasket / flange / bolt stack / camera front, sectioned
"${OSC[@]}" -o "$OUT/front_port_seal.png" "${CUT[@]}" \
  -D clip_axial=true -D clip_z_min=-75 -D clip_z_max=12 \
  -D show_lifter=false -D show_wall=false -D show_strain=false -D show_gland=false \
  --camera=0,0,0,90,0,0,0 full_assembly.scad

# 5. Rear cable gland, sealing interface and strain relief, side profile in the wall gap
"${OSC[@]}" -o "$OUT/rear_gland_strain_relief.png" \
  -D view_horizontal=false -D show_cutaway=false \
  -D clip_axial=true -D clip_z_min=-400 -D clip_z_max=-150 \
  -D show_strain=true \
  --camera=0,0,0,20,70,0,0 full_assembly.scad

# 5b. Gland sealing interface in section: tapped M16x1.5 in the cap base, O-ring seat
"${OSC[@]}" -o "$OUT/rear_gland_section.png" "${CUT[@]}" \
  -D view_horizontal=false -D clip_axial=true -D clip_z_min=-285 -D clip_z_max=-170 \
  -D show_lifter=false -D show_wall=false -D show_strain=false -D show_cradle=false \
  --camera=0,0,0,100,0,0,0 full_assembly.scad

# 6. Wall mount: wall BEHIND the housing, pads on tiles, lever, adapter, ball joint
"${OSC[@]}" -o "$OUT/wall_mount_detail.png" \
  -D show_cutaway=false \
  -D show_window=false -D show_fasteners=false -D show_gland=false \
  -D show_cradle=false -D show_camera=false -D show_strain=true \
  --camera=0,0,0,15,55,0,0 full_assembly.scad

# 7. Camera retention cradle (printed part), perspective view
openscad --render --imgsize=1400,1100 --colorscheme=Tomorrow --projection=p --viewall --autocenter \
  -o "$OUT/camera_cradle.png" --camera=0,0,0,60,0,120,0 camera_cradle.scad

echo "Rendered: $(ls "$OUT" | tr '\n' ' ')"
