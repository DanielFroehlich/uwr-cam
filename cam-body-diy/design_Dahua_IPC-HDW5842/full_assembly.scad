/**
 * ============================================================================
 * DIY Underwater Camera Housing - Full System Assembly (rev. B)
 * ============================================================================
 * Source of truth for dimensions: housing_params.scad
 * Front closure : PVC-U Festflansch mit Klebemuffe d140/DN125 (MCM 02230)
 *                 + full-face EPDM gasket EN 1514-1 FF DN125
 *                 + 8 mm cast PMMA window, 8x M10x60 A4 @ 8 N·m
 * Body          : PVC-U pipe d140 x 5.4, cut length 250 mm
 * Rear closure  : PVC-U Klebekappe d140 (MCM 040712), tapped M16x1.5 for a
 *                 nylon IP68 cable gland, 4-8 mm (no locknut)
 * Mount         : A4 pipe clamp on the exposed pipe + 1" scuba ball
 *
 * Datum: Z = 0 is the front face of the PMMA window; -Z = rearwards.
 * Controls: explode_distance, show_cutaway, visibility toggles (can be set
 * from the command line with -D, see render_views.sh).
 * ============================================================================
 */


// TODOS:
// 1: What prevents the camera from sliding against the window? I think we need a small rim in front of the housing.
// 2: can the camera slide in from back? arent the rear legs too thick? --> Fixed
// 3: Arent the rear legs to thin now? Any danger that they crack? Maybe haven some rings 1cm to stabilize/protect?
// 4: internal friction ribs: are those realy friction? should they be slighty rotated?
// 5: verfiy against printing provider design Designrichtlinien
 
include <housing_params.scad>

use <camera_cradle.scad>

$fn = 120;

/* [Visualization & Inspection Controls] */
explode_distance  = 0;      // [0:5:80]
show_cutaway      = true;
cut_angle         = 0;      // rotates the cut-away about Z
cut_half          = true;   // true: remove X>0 half (section view); false: remove one quadrant
view_horizontal   = true;  // true: lay the housing along X (window to the right) for renders
show_fasteners    = true;
show_window       = true;
show_hull         = true;
show_cradle       = true;
show_camera       = true;
show_gland        = true;
show_mount        = true;


/* [Colours] */
color_pmma   = [0.82, 0.94, 1.00, 0.40];
color_pvcu   = [0.28, 0.30, 0.33, 1.00];
color_ff     = [0.36, 0.39, 0.44, 1.00];
color_petg   = [0.12, 0.65, 0.88, 1.00];
color_epdm   = [0.10, 0.10, 0.11, 1.00];
color_foam   = [0.95, 0.55, 0.15, 1.00];
color_v4a    = [0.80, 0.82, 0.85, 1.00];
color_camera = [0.96, 0.96, 0.96, 1.00];
color_lens   = [0.08, 0.08, 0.09, 1.00];
color_gel    = [0.90, 0.88, 0.75, 1.00];

/* ============================================================================
   PARTS
   ============================================================================ */

module bolt_circle() {
    for (i = [0 : num_bolts - 1])
        rotate([0, 0, i * 360 / num_bolts + 360 / num_bolts / 2])  // straddle the vertical axis
            translate([pcd / 2, 0, 0]) children();
}

module ring(od, id, h) { difference() { cylinder(d = od, h = h); translate([0,0,-1]) cylinder(d = id, h = h + 2); } }

// NOTE: part modules are colour-free; colour is applied by sc() AFTER the
// section cut, so cut faces keep the material colour in --render mode.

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
        translate([0, 0, -ff_z - 1]) cylinder(d = ff_web_bore, h = ff_z + 2);              // 5 mm web bore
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

// Nylon (PA) IP68 cable gland screwed into the tapped cap base (no locknut); local Z = 0 at outer cap face
module part_gland_body() {
    cylinder(r = 20 / sqrt(3), h = 8, $fn = 6);                 // hex body
    translate([0, 0, 8]) cylinder(d1 = 19, d2 = 15, h = 12);    // dome nut
    translate([0, 0, -cap_base]) cylinder(d = 16, h = cap_base); // 10 mm thread in tapped cap
}
module part_gland_oring() { translate([0, 0, -0.01]) ring(22, 16, 1.5); }
module part_cable()       { translate([0, 0, -cap_base - 20]) cylinder(d = 6.2, h = 90); }

module part_front_pads()   { bolt_circle() ring(washer_od, washer_id, pad_thick); }
module part_front_steel()  {
    bolt_circle() {
        translate([0, 0, pad_thick]) ring(washer_od, washer_id, washer_thick);
        translate([0, 0, pad_thick + washer_thick]) {
            cylinder(r = bolt_head_af / sqrt(3), h = bolt_head_h, $fn = 6);
            translate([0, 0, -bolt_len]) cylinder(d = bolt_dia, h = bolt_len);
        }
    }
}
module part_rear_hardware() {   // local Z = 0 at rear face of flange
    bolt_circle() {
        translate([0, 0, -washer_thick]) ring(washer_od, washer_id, washer_thick);
        translate([0, 0, -washer_thick - nut_h]) cylinder(r = bolt_head_af / sqrt(3), h = nut_h, $fn = 6);
    }
}

// Dahua turret envelope; local Z = 0 at the camera front face, extends to +Z (rear)
module part_camera_body() {
    difference() {
        union() {
            translate([0, 0, camera_eyeball / 2]) sphere(d = camera_eyeball);
            translate([0, 0, camera_len - 35]) cylinder(d = camera_od, h = 35);
        }
        translate([0, 0, -10]) cylinder(d = 68, h = 12);
        translate([0, 0, camera_len]) cylinder(d = camera_od + 10, h = 60);
    }
    translate([0, 10, camera_len]) cylinder(d = 6, h = 40);   // pigtail stub
}
module part_camera_lens() { translate([0, 0, 2]) cylinder(d = 62, h = 3); translate([0, 0, 4.5]) sphere(d = 14); }

module part_clamp()  { translate([0, 0, -clamp_width / 2]) ring(pipe_od + 8, pipe_od + 1, clamp_width);
                       translate([0, -(pipe_od / 2 + 4), 0]) rotate([90, 0, 0]) {
                           cylinder(d = 16, h = 22); translate([0, 0, 22 + 12.5]) sphere(d = 25.4); } }
module part_clamp_liner() { translate([0, 0, -clamp_width / 2]) ring(pipe_od + 1, pipe_od, clamp_width); }

/* ============================================================================
   SECTION + COLOUR WRAPPER
   ============================================================================ */
module cutter() {
    rotate([0, 0, cut_angle])
        translate([0, cut_half ? -400 : 0, -400]) cube([400, cut_half ? 800 : 400, 800]);
}
module sc(col) {
    color(col)
    if (show_cutaway) difference() { children(); cutter(); }
    else children();
}

/* ============================================================================
   ASSEMBLY
   ============================================================================ */

module full_housing_assembly() {
    e = explode_distance;
    z_cradle_front = z_pmma_rear - foam_compressed;
    if (show_fasteners) {
        sc(color_epdm) translate([0, 0, 5 * e]) part_front_pads();
        sc(color_v4a)  translate([0, 0, 5 * e]) part_front_steel();
        sc(color_v4a)  translate([0, 0, 1 * e + z_ff_rear]) part_rear_hardware();
    }
    if (show_window) sc(color_pmma) translate([0, 0, 4 * e + z_pmma_rear]) part_pmma_window();
    if (show_hull) {
        sc(color_epdm) translate([0, 0, 3 * e + z_ff_face]) part_ff_gasket();
        sc(color_ff)   translate([0, 0, 2 * e + z_ff_face]) part_festflansch();
        sc(color_pvcu) translate([0, 0, z_pipe_rear]) part_pipe();
        sc(color_pvcu) translate([0, 0, -2 * e + z_cap_socket_end]) part_cap();
    }
    if (show_gland) translate([0, 0, -3 * e + z_cap_rear]) {
        sc([0.22, 0.23, 0.25]) rotate([180, 0, 0]) part_gland_body();   // black polyamide
        sc(color_epdm) rotate([180, 0, 0]) part_gland_oring();
        sc([0.15, 0.15, 0.16]) rotate([180, 0, 0]) part_cable();
    }
    if (show_mount) translate([0, 0, z_clamp]) {
        sc(color_v4a) part_clamp();
        sc(color_epdm) part_clamp_liner();
    }
    if (show_cradle) translate([0, 0, 1.5 * e]) {
        sc(color_foam) translate([0, 0, z_cradle_front]) ring(cradle_od - 0.6, 117, foam_compressed);
        sc(color_petg) translate([0, 0, z_cradle_front]) rotate([0, 180, 0]) camera_retention_cradle();
        // 10 g desiccant pouch tied to the 6 o'clock leg
        sc(color_gel) translate([-18, -57.5, z_cradle_front - 108 - 75]) cube([36, 12, 50]);
    }
    if (show_camera)
        translate([0, 0, 2.5 * e + z_pmma_rear - foam_compressed - 2.5]) {
            sc(color_camera) rotate([0, 180, 0]) part_camera_body();
            sc(color_lens) rotate([0, 180, 0]) part_camera_lens();
        }
}

if (view_horizontal) rotate([0, 90, 0]) rotate([0, 0, 90]) full_housing_assembly();   // window -> +X, 12 o'clock -> +Z
else full_housing_assembly();

echo(str("ASSEMBLY: pipe=", pipe_length, " exposed=", exposed_pipe, " z_clamp=", z_clamp,
         " cavity=", cavity_length, " overall=", overall_length, " bolt_stack=", bolt_stack,
         " bolt_len=", bolt_len));
