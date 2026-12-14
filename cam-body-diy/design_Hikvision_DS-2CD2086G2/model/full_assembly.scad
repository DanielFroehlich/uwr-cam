/**
 * ============================================================================
 * DIY Underwater Camera Housing (Hikvision DS-2CD2086G2-IU/C) - Full Assembly
 * ============================================================================
 * Source of truth for dimensions: housing_params.scad
 * Front closure : PVC-U Festflansch mit Klebemuffe d110/DN100 (PVC-Welt AF0704)
 *                 + full-face EPDM gasket EN 1514-1 FF DN100 (220 x 120 x 3)
 *                 + 8 mm cast PMMA window 220, 8x M10x60 A4 @ 8 N·m
 * Body          : PVC-U pipe d110 x 4.2, cut length L = 204 (fixed)
 * Rear closure  : PVC-U flat Endkappe d110 (PVC-Welt AF0819), tapped M16x1.5 for a
 *                 nickel-plated BRASS IP68 gland, 4-8 mm (no locknut)
 * Mount         : dual-pad suction lifter (2x Ø118, lever, aluminium) on the
 *                 tiled wall -> M8 adapter -> 1" base ball -> double-ball arm
 *                 -> 1" ball on a rubber-lined A4 pipe clamp at the rear pipe
 *
 * Datum: Z = 0 is the front face of the PMMA window; -Z = rearwards.
 * Original +Z = housing axis, original +Y = camera 12 o'clock.
 * view_horizontal maps: housing axis -> +X (window right), +Y -> world up.
 * Controls: explode_distance, show_cutaway, visibility toggles (all can be
 * set from the command line with -D, see render_views.sh).
 * ============================================================================
 */

include <housing_params.scad>

use <camera_cradle.scad>

$fn = 120;

/* [Visualization & Inspection Controls] */
explode_distance  = 0;      // [0:5:80]
show_cutaway      = true;
cut_angle         = 0;      // rotates the cut-away about the original Z axis
cut_half          = true;   // true: remove the near half (section view)
view_horizontal   = true;   // lay the housing along X (window to the right)
show_fasteners    = true;
show_window       = true;
show_hull         = true;
show_pipe         = true;   // set false for the exploded view (reveals internals)
show_cradle       = true;
show_camera       = true;
show_gland        = true;
show_termination  = true;   // DIGITUS keystone + RJ45 plug + cable runs behind the stub
show_strain       = true;   // external strain relief: P-clip + slack loop
show_mount        = true;   // A4 pipe clamp at the rear exposed pipe
show_lifter       = true;   // suction lifter + ball arm articulation
show_wall         = true;   // tiled wall slab + grout lines
show_force_arrows = false;  // CoG / CoB arrow overlay (top view)
clip_axial        = false;  // axial band clip for close-up renders
clip_z_min        = -1000;  // keep geometry with z >= clip_z_min
clip_z_max        =  1000;  // keep geometry with z <= clip_z_max

/* [Colours] */
color_pmma   = [0.82, 0.94, 1.00, 0.40];
color_pvcu   = [0.28, 0.30, 0.33, 1.00];
color_ff     = [0.36, 0.39, 0.44, 1.00];
color_petg   = [0.12, 0.65, 0.88, 1.00];
color_epdm   = [0.10, 0.10, 0.11, 1.00];
color_foam   = [0.95, 0.55, 0.15, 1.00];
color_v4a    = [0.80, 0.82, 0.85, 1.00];
color_brass  = [0.72, 0.58, 0.30, 1.00];
color_camera = [0.70, 0.72, 0.74, 1.00];
color_lens   = [0.08, 0.08, 0.09, 1.00];
color_gel    = [0.90, 0.88, 0.75, 1.00];
color_keystone = [0.55, 0.58, 0.64, 1.00];
color_plug     = [0.92, 0.55, 0.16, 1.00];
color_cable  = [0.16, 0.17, 0.18, 1.00];
color_tile   = [0.80, 0.85, 0.88, 1.00];
color_grout  = [0.55, 0.55, 0.52, 1.00];
color_alu    = [0.70, 0.72, 0.75, 1.00];
color_rubber = [0.08, 0.08, 0.08, 1.00];
color_arrow  = [0.85, 0.15, 0.10, 1.00];

/* ============================================================================
   PART MODULES (colour-free; colour applied by sc() after the section cut)
   ============================================================================ */

module bolt_circle() {
    for (i = [0 : num_bolts - 1])
        rotate([0, 0, i * 360 / num_bolts + 360 / num_bolts / 2])  // straddle vertical axis
            translate([pcd / 2, 0, 0]) children();
}

module ring(od, id, h) {
    difference() { cylinder(d = od, h = h); translate([0, 0, -1]) cylinder(d = id, h = h + 2); }
}

module part_pmma_window() {
    difference() {
        cylinder(d = pmma_od, h = pmma_thick);
        bolt_circle() translate([0, 0, -1]) cylinder(d = bolt_hole_dia, h = pmma_thick + 2);
    }
}

module part_ff_gasket(h = gasket_compressed) {
    difference() {
        ring(gasket_od, gasket_id, h);
        bolt_circle() translate([0, 0, -1]) cylinder(d = bolt_hole_dia, h = h + 2);
    }
}

// Festflansch: local Z = 0 at the sealing face, body extends to -Z
module part_festflansch() {
    difference() {
        union() {
            translate([0, 0, -ff_thick]) cylinder(d = ff_od, h = ff_thick);
            translate([0, 0, -ff_overall]) cylinder(d = ff_hub_od, h = ff_overall);
        }
        translate([0, 0, -ff_z - 1]) cylinder(d = ff_web_bore, h = ff_z + 2);               // 5 mm web bore
        translate([0, 0, -ff_overall - 1]) cylinder(d = pipe_od, h = ff_socket_depth + 1);  // solvent socket
        bolt_circle() translate([0, 0, -ff_thick - 1]) cylinder(d = bolt_hole_dia, h = ff_thick + 2);
    }
}

module part_pipe() { ring(pipe_od, pipe_id, pipe_length); }

// Klebekappe: local Z = 0 at its open (front) edge, body extends to -Z
module part_cap() {
    difference() {
        translate([0, 0, -(cap_socket_depth + cap_gap + cap_base)])
            cylinder(d = cap_od, h = cap_socket_depth + cap_gap + cap_base);
        translate([0, 0, -cap_socket_depth]) cylinder(d = pipe_od, h = cap_socket_depth + 1);
        translate([0, 0, -cap_socket_depth - cap_gap]) cylinder(d = pipe_id, h = cap_gap + 1);
        // tapped M16x1.5 gland hole (drawn at minor diameter 14.5)
        translate([0, 0, -(cap_socket_depth + cap_gap + cap_base) - 1]) cylinder(d = 14.5, h = cap_base + 2);
    }
}

// Nickel-plated brass IP68 gland in the tapped cap base; local Z = 0 at the outer cap face
module part_gland_body() {
    cylinder(r = 22 / sqrt(3), h = 9, $fn = 6);                    // hex body
    translate([0, 0, 9]) cylinder(d1 = 20, d2 = 16, h = 13);       // dome nut
    translate([0, 0, -cap_base]) cylinder(d = 16, h = cap_base);   // thread in the tapped cap
}
module part_gland_oring() { translate([0, 0, -0.01]) ring(24, 16, 1.5); }
module part_cable_core()  { translate([0, 0, -cap_base - 12]) cylinder(d = cable_od, h = 12); }

module part_front_pads()  { bolt_circle() ring(washer_od, washer_id, pad_thick); }
module part_front_steel() {
    bolt_circle() {
        translate([0, 0, pad_thick]) ring(washer_od, washer_id, washer_thick);
        translate([0, 0, pad_thick + washer_thick]) {
            cylinder(r = bolt_head_af / sqrt(3), h = bolt_head_h, $fn = 6);
            translate([0, 0, -bolt_len]) cylinder(d = bolt_dia, h = bolt_len);
        }
    }
}
module part_rear_hardware() {   // local Z = 0 at the rear face of the flange
    bolt_circle() {
        translate([0, 0, -washer_thick]) ring(washer_od, washer_id, washer_thick);
        translate([0, 0, -washer_thick - nut_h]) cylinder(r = bolt_head_af / sqrt(3), h = nut_h, $fn = 6);
    }
}

// Hikvision bullet envelope: local Z = 0 at the camera front face, extends to -Z.
// Stepped barrel: Ø68 front cap 0..22, Ø70 mid tube 22..60 (step at 22, 1 mm chamfer),
// Ø68 rear 70..89.56 (MEASURED values; step position ⚠ cam_step_z).
module part_camera_body() {
    union() {
        translate([0, 0, -22]) cylinder(d = cam_od_front, h = 22);                   // front cap to the step
        translate([0, 0, -22]) cylinder(d1 = cam_od_front, d2 = cam_od_mid, h = 1);  // 1 mm chamfer
        translate([0, 0, -60]) cylinder(d = cam_od_mid, h = 38);                     // main tube
        translate([0, 0, -70]) cylinder(d1 = cam_od_mid, d2 = cam_od_rear, h = 10);  // step down
        translate([0, 0, -cam_core_len]) cylinder(d = cam_od_rear, h = cam_core_len - 70); // rear cap
        translate([0, 0, -cam_total_len]) cylinder(d = cam_stub_od, h = cam_stub_len); // cable stub
    }
}
module part_camera_glass() {
    translate([0, 0, -0.5]) cylinder(d = cam_glass_od - 4, h = 1.0);
    translate([0, 0, -4]) cylinder(d = cam_glass_od - 14, h = 3.5);   // recessed lens barrel
}

// 10 g desiccant pouch, hung OFF-AXIS on the cradle rear plate. Keep it clear
// of the floating keystone/plug sag path (see housing_params.desiccant_y).
module part_desiccant() { cube([desiccant_w, desiccant_h, desiccant_d], center = true); }

// Internal termination: DIGITUS Cat.6A shielded tool-free keystone + standard
// 8P8C RJ45 plug on the camera cable. Both float inline on the cable runs.
// No holder, no cable ties. The keystone stays behind the Ø22 cradle plate hole.
module part_keystone() {   // local Z = 0 at the jack face; body extends -Z
    translate([0, 0, z_ks_face]) {
        difference() {
            translate([-ks_w / 2, -ks_h / 2, -ks_len]) cube([ks_w, ks_h, ks_len]);
            // jack recess at the front; cable entry/punch-down at the rear
            translate([-(rj45_plug_w + 0.6) / 2, -(rj45_plug_h + 0.6) / 2,
                       -ks_jack_depth])
                cube([rj45_plug_w + 0.6, rj45_plug_h + 0.6, ks_jack_depth + 1]);
            translate([0, 0, -ks_len - 1]) cylinder(d = cable_od + 1.0, h = 8);
        }
    }
}

module part_rj45_plug() {  // local Z = 0 at the cable entry; body extends -Z
    translate([0, 0, z_plug_boot]) {
        translate([-rj45_plug_w / 2, -rj45_plug_h / 2, -rj45_plug_len])
            cube([rj45_plug_w, rj45_plug_h, rj45_plug_len]);
        translate([0, 0, 0]) cylinder(d1 = rj45_boot_d, d2 = rj45_plug_h, h = 6);
    }
}

module part_camera_cable_internal() {
    translate([0, 0, z_plug_boot]) cylinder(d = cable_od, h = cam_cable_run);
}

module part_external_cable_internal() {
    translate([0, 0, z_cap_inner]) cylinder(d = cable_od, h = ext_cable_run);
}

/* ---- Cradle (module from camera_cradle.scad, translated into place) ---- */
module part_cradle() { translate([0, 0, z_cage_front]) camera_retention_cradle(); }

module part_plate_foam() {   // compressed disc on the cradle rear plate
    difference() {
        translate([0, 0, z_plate_front]) ring(plate_foam_od, plate_foam_id, plate_foam_c);
        for (a = cam_rear_hole_angles)
            rotate([0, 0, a]) translate([cam_rear_hole_pcd / 2, 0, z_plate_front - 1])
                cylinder(d = pin_dia + 0.6, h = plate_foam_c + 2);
    }
}

/* ---- Housing clamp at the rear exposed pipe (ear along +X) ---- */
module part_clamp() {
    translate([0, 0, z_clamp - clamp_width / 2]) ring(pipe_od + 8, pipe_od + 1, clamp_width);
    translate([pipe_od / 2 + 2, 0, z_clamp]) rotate([0, 90, 0]) {
        cylinder(d = 16, h = 14);                                   // clamp boss
        translate([0, 0, 14 + 12]) sphere(d = ball_dia);            // 1" housing ball
    }
}
module part_clamp_liner() {
    translate([0, 0, z_clamp - clamp_width / 2]) ring(pipe_od + 1, pipe_od, clamp_width);
}

/* ---- Suction lifter, wall and articulation arm (housing frame) ----
   The WALL IS BEHIND THE HOUSING and PERPENDICULAR to the optical axis.
   The camera looks +Z, away from the wall, into the pool; the cap faces the
   wall. The clamp boss on the rear exposed pipe points +X with the 1" housing
   ball at x = ball_x. The 90 mm double-ball arm runs rearward along the axis
   at x = ball_x, beside the housing, to the base ball on the lifter bridge.
   The pads lie side by side on the wall face z = wall_z, at x = ball_x ± 70.
   One grout line passes under each pad in the close-up render. ---- */

bar_x0 = ball_x - pad_spacing / 2 - pad_dia / 2 - 8;   // -54: lifter bar left end
bar_x1 = ball_x + pad_spacing / 2 + pad_dia / 2 + 8;   // 220: lifter bar right end
wall_x0 = bar_x0 - 26;                                 // -80: wall slab
wall_x1 = bar_x1 + 26;                                 // 246

module part_tiles() {   // wall slab behind z = wall_z
    translate([wall_x0, -tile_size, wall_z - 12])
        cube([wall_x1 - wall_x0, tile_size * 2.0, 12]);
}
module part_grout_lines() {   // strips on the wall face; one vertical line under each pad
    grout_x = concat([for (k = [-2 : 2]) ball_x + k * tile_size],
                     [ball_x - pad_spacing / 2, ball_x + pad_spacing / 2]);
    grout_y = [for (k = [-1 : 1]) k * tile_size];
    translate([wall_x0, -tile_size, wall_z])
        union() {
            for (x = grout_x)
                if (x > wall_x0 + 2 && x < wall_x1 - 2)
                    translate([x - wall_x0 - grout_width / 2, 0, 0])
                        cube([grout_width, tile_size * 2.0, 0.6]);
            for (y = grout_y)
                translate([0, y + tile_size - grout_width / 2, 0])
                    cube([wall_x1 - wall_x0, grout_width, 0.6]);
        }
}

module part_suction_pads() {   // 2x Ø118 pads side by side on the wall, axis +Z
    for (s = [-1, 1])
        translate([ball_x + s * pad_spacing / 2, 0, wall_z]) {
            cylinder(d = pad_dia, h = 4);                                   // rubber lip on the wall
            translate([0, 0, 4]) cylinder(d1 = pad_dia, d2 = 70, h = 10);   // cup dish
            translate([0, 0, 14]) cylinder(d = 44, h = 8);                  // boss to the bar
        }
}

module part_lifter_body() {    // aluminium bar across the pads + forward bridge to the ball
    translate([bar_x0, -30, wall_z + 20])                                  // bar across the pads
        cube([bar_x1 - bar_x0, 60, 22]);
    translate([ball_x - 14, -14, wall_z + 42])                             // bridge to the boss
        cube([28, 28, lifter_depth - 42]);
    for (s = [-1, 1]) {        // lever handles beside the housing, pointing into the pool
        translate([ball_x, s * (pad_spacing / 2 + pad_dia / 2 - 8), wall_z + 22]) {
            cylinder(d = 10, h = 55);
            translate([0, 0, 55]) sphere(d = 18);
        }
    }
}

module part_suction_pads() {   // 2x Ø118 pads side by side on the wall, axis +Z
    for (s = [-1, 1])
        translate([ball_x + s * pad_spacing / 2, 0, wall_z]) {
            cylinder(d = pad_dia, h = 4);                                   // rubber lip on the wall
            translate([0, 0, 4]) cylinder(d1 = pad_dia, d2 = 70, h = 10);   // cup dish
            translate([0, 0, 14]) cylinder(d = 44, h = 8);                  // boss to the bar
        }
}

module part_lifter_body() {    // aluminium bar across the pads + forward bridge to the ball
    translate([-tile_size * 0.9, -30, wall_z + 20])                        // bar across the pads
        cube([tile_size * 1.7, 60, 22]);
    translate([ball_x - 14, -14, wall_z + 42])                             // bridge to the boss
        cube([28, 28, lifter_depth - 42]);
    for (s = [-1, 1]) {        // lever handles beside the housing, pointing into the pool
        translate([ball_x, s * (pad_spacing / 2 + pad_dia / 2 - 8), wall_z + 22]) {
            cylinder(d = 10, h = 55);
            translate([0, 0, 55]) sphere(d = 18);
        }
    }
}
module part_base_ball() { translate([ball_x, 0, base_ball_z]) sphere(d = ball_dia); }

module part_arm() {   // 90 mm double-ball clamp arm, along the axis behind the housing
    hull() {
        translate([ball_x, 0, base_ball_z]) sphere(d = 15);
        translate([ball_x, 0, z_clamp]) sphere(d = 15);
    }
    for (z = [base_ball_z, z_clamp])
        translate([ball_x, 0, z]) cylinder(d = 22, h = 14, center = true);   // clamp bodies
}

/* ---- External strain relief: cable anchored to the lifter, with a slack loop ----
   The wall sits 56 mm behind the cap, so the cable cannot run forward past the
   cap. It leaves the gland rearwards, turns into the gap between the cap and the
   wall, and is anchored by a P-clip on the lower edge of the lifter bar. A
   60-80 mm slack loop between the gland and the clip absorbs pan and tilt, then
   the cable runs down the wall (off-model). ---- */
module tube(p1, p2, d = cable_od) { hull() { translate(p1) sphere(d = d); translate(p2) sphere(d = d); } }

p_clip = [45, -34, wall_z + 31];   // P-clip on the lower edge of the lifter bar
module part_cable_run() {
    pts = [
        [0, 0, z_cap_rear - 14],                 // exit the gland dome nut
        [0, -20, z_cap_rear - 36],
        [18, -45, wall_z + 60],                  // 60-80 mm slack loop (bulges out)
        [38, -46, wall_z + 44],
        p_clip,
        [58, -26, wall_z + 19],
        [62, -48, wall_z + 10]                   // continues off-model, down the wall
    ];
    for (i = [0 : len(pts) - 2]) tube(pts[i], pts[i + 1]);
}
module part_pclip() {
    translate(p_clip) rotate([0, 90, 0])
        difference() { cylinder(d = 18, h = 10, center = true); cylinder(d = 9, h = 12, center = true); }
}

/* ============================================================================
   SECTION + COLOUR WRAPPER (colour after cut -> cut faces keep material colour)
   ============================================================================ */
module cutter() {
    rotate([0, 0, cut_angle])
        translate([0, cut_half ? -400 : 0, -400]) cube([400, cut_half ? 800 : 400, 800]);
}
module axial_clip() {
    translate([-500, -500, clip_z_min - 1000]) cube([1000, 1000, 1000]);   // below the band
    translate([-500, -500, clip_z_max]) cube([1000, 1000, 1000]);          // above the band
}
module sc(col) {
    color(col)
    if (show_cutaway || clip_axial)
        difference() {
            children();
            if (show_cutaway) cutter();
            if (clip_axial) axial_clip();
        }
    else children();
}

/* ============================================================================
   ASSEMBLY
   ============================================================================ */
module full_housing_assembly() {
    e = explode_distance;
    if (show_fasteners) {
        sc(color_epdm) translate([0, 0, 7.5 * e]) part_front_pads();
        sc(color_v4a)  translate([0, 0, 7.5 * e]) part_front_steel();
        sc(color_v4a)  translate([0, 0, 4.4 * e + z_ff_rear]) part_rear_hardware();
    }
    if (show_window) sc(color_pmma) translate([0, 0, 6.5 * e + z_pmma_rear]) part_pmma_window();
    if (show_hull) {
        sc(color_epdm) translate([0, 0, 5.5 * e + z_ff_face]) part_ff_gasket();
        sc(color_ff)   translate([0, 0, 4.5 * e + z_ff_face]) part_festflansch();
        if (show_pipe) sc(color_pvcu) translate([0, 0, z_pipe_rear]) part_pipe();
        sc(color_pvcu) translate([0, 0, -2 * e + z_cap_socket_end]) part_cap();
    }
    if (show_gland) {
        sc(color_brass) translate([0, 0, -3 * e + z_cap_rear]) rotate([180, 0, 0]) part_gland_body();
        sc(color_epdm)  translate([0, 0, -3 * e + z_cap_rear]) rotate([180, 0, 0]) part_gland_oring();
        sc(color_cable) translate([0, 0, -3 * e + z_cap_rear]) rotate([180, 0, 0]) part_cable_core();
    }
    if (show_termination) {
        sc(color_keystone) part_keystone();
        sc(color_plug)     part_rj45_plug();
        sc(color_cable)    part_camera_cable_internal();
        sc(color_cable)    part_external_cable_internal();
    }
    if (show_strain) sc(color_cable) part_cable_run();
    if (show_mount) {
        sc(color_v4a) part_clamp();
        sc(color_rubber) part_clamp_liner();
        if (show_strain) sc(color_alu) part_pclip();
    }
    if (show_lifter) {
        sc(color_alu) part_suction_pads();
        sc(color_alu) part_lifter_body();
        sc(color_v4a) part_base_ball();
        sc(color_alu) part_arm();
        if (show_wall) {
            sc(color_tile)  part_tiles();
            sc(color_grout) part_grout_lines();
        }
    }
    if (show_cradle) {
        sc(color_foam) translate([0, 0, 0.8 * e]) part_plate_foam();
        sc(color_petg) translate([0, 0, 0.8 * e]) part_cradle();
        sc(color_gel)  translate([0, desiccant_y, 0.8 * e + z_plate_front - 60]) part_desiccant();
    }
    if (show_camera) {
        sc(color_camera) translate([0, 0, 2.5 * e + z_cam_face]) part_camera_body();
        sc(color_lens)   translate([0, 0, 2.5 * e + z_cam_face]) part_camera_glass();
    }
    if (show_force_arrows) {
        // CoG (nose-heavy) and CoB (displaces rearwards) markers along the axis
        color(color_arrow) {
            translate([0, 0, z_cog]) { cylinder(d = 2, h = 40); translate([0, 0, 40]) cylinder(d1 = 10, d2 = 0, h = 12); }
            translate([0, 0, z_cob]) { cylinder(d = 2, h = 40); translate([0, 0, 40]) cylinder(d1 = 10, d2 = 0, h = 12); }
        }
    }
}

// First-pass centroids (updated with weighed masses in mechanical_design.md §5)
z_cog = -120;
z_cob = -150;

if (view_horizontal) rotate([0, 90, 0]) rotate([0, 0, 90]) full_housing_assembly();
else full_housing_assembly();

echo(str("ASSEMBLY: pipe=", pipe_length, " exposed=", exposed_pipe, " z_clamp=", z_clamp,
         " cavity=", cavity_length, " overall=", overall_length, " bolt_stack=", bolt_stack,
         " rear_free=", rear_free));
