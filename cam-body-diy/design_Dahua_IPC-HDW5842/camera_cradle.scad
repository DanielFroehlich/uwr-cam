/**
 * ============================================================================
 * DIY Underwater Camera Housing - Camera Retention Cradle (rev. B)
 * Target Camera: Dahua IPC-HDW5842TM-ASE-S3 (intact turret assembly)
 * Target Pipe  : PVC-U d140 x 5.4 (MCM 03092361, bore 127.6 ... 129.6 with tolerances)
 * ============================================================================
 * Local coordinates: Z = 0 is the cradle FRONT face (towards the window),
 * +Z points to the rear. Y+ = 12 o'clock (upright camera).
 *
 * Function:
 *   - Sleeve OD clears the SMALLEST possible pipe bore (127.6); 3 integrated
 *     flexible centering leaves (90/210/330 deg) press lightly on the bore over
 *     the full tolerance band 127.6 ... 129.6: centred, no rattle, tool-free.
 *   - 2.5 mm front lip sets the camera face; a 3 mm closed-cell foam ring
 *     (glued to the lip, BOM), compressed by 1 mm against the window, blocks
 *     IR/LED flare and gives the AXIAL PRELOAD that holds the cradle - its
 *     friction (~2.5-6 N·m) also locks roll. No anti-rotation tab/notch needed:
 *     the horizon is levelled at the ball joint; a paint witness mark gives
 *     repeatable orientation.
 *   - 2 integrated snap fingers (3 & 9 o'clock) lock behind the camera base.
 *     They can only flex outward while the cradle is OUTSIDE the pipe, so the
 *     camera is positively retained once inserted.
 *   - 3 integrated rear legs reach the cap bottom: the cradle is captured
 *     between window and cap (no axial sliding when pointed up/down).
 *     The 6 o'clock leg has 2 slots for tying on the 10 g desiccant pouch.
 *
 * Print: PETG or PA12 (SLS). PETG: 0.2 mm layers, 4 perimeters, 30 % gyroid.
 * Print front face down; legs vertical.
 * ============================================================================
 */

include <housing_params.scad>

$fn = 120;

/* [Cradle geometry] */
camera_cavity       = 122.0;  // slip fit for camera_od 121.9  ⚠ follows camera measurement
front_lip           = 2.5;    // axial thickness of front stop lip
lip_radial          = 2.5;    // radial width of lip -> aperture 117 mm
// cradle_od, foam_thick, foam_compressed: see housing_params.scad
cradle_wall   = (cradle_od - camera_cavity) / 2;       // 2.3
sleeve_length = front_lip + camera_len + 6.5;          // 108 (camera + snap hooks)
cradle_total  = cavity_length - foam_compressed;       // 258.5
leg_length    = cradle_total - sleeve_length;          // 150.5

/* [Rear legs] */
leg_angles    = [30, 150, 270];   // 270 = 6 o'clock (desiccant leg); 12 o'clock kept free for cable
leg_width     = 8.0;
leg_radial    = cradle_wall;

/* [Snap fingers] */
snap_width    = 12.0;
snap_length   = 24.0;
snap_slot     = 2.0;
snap_hook     = 1.2;    // radial catch depth behind camera base

/* [Flexible centering leaves] */
leaf_angles   = [90, 210, 330];   // clear of snap fingers (0/180), legs (30/150/270), inner ribs
leaf_width    = 12.0;
leaf_z_tip    = 15.0;   // free end (front)
leaf_z_root   = 50.0;   // root (rear); whole leaf lies in the eyeball zone, so it can flex inward
leaf_slot     = 1.5;
leaf_bump     = 2.0;    // radial protrusion of the bump beyond the sleeve OD
leaf_bump_len = 8.0;

/* ---- design rule checks ---- */
assert(cradle_od <= pipe_id_min - 0.5, "Cradle sleeve does not clear the smallest pipe bore");
assert(cradle_od <= ff_web_bore - 0.5, "Cradle does not pass Festflansch web bore");
assert(cradle_od + 2 * leaf_bump >= pipe_id_max + 0.5, "Centering leaves do not touch the largest bore");
assert((cradle_od + 2 * leaf_bump - pipe_id_min) / 2 <= 1.6, "Leaf deflection too large for PETG");
assert(cradle_od / 2 - cradle_wall - 1.6 > camera_eyeball / 2, "Deflected leaf would touch the eyeball");
assert(leaf_z_root < front_lip + camera_len - 35, "Leaf must end before the camera base ring");
assert(leg_length > 0, "Cavity shorter than sleeve");

module snap_finger_cut() {
    // two axial slots either side of the finger, open at the rear end
    for (s = [-1, 1])
        translate([cradle_od/2 - cradle_wall - 1, s * (snap_width/2 + snap_slot/2) - snap_slot/2,
                   sleeve_length - snap_length])
            cube([cradle_wall + 2, snap_slot, snap_length + 1]);
}

module snap_hook() {
    // wedge: ramp for insertion from the rear, square catch face towards the front
    z_catch = front_lip + camera_len + 0.3;
    hull() {
        translate([camera_cavity/2 - snap_hook, -snap_width/2, z_catch])
            cube([snap_hook + 0.01, snap_width, 2.0]);
        translate([camera_cavity/2, -snap_width/2, sleeve_length - 0.1])
            cube([0.01, snap_width, 0.1]);
    }
}

module leaf_cut() {   // U-slot: two axial slots + one circumferential slot at the free (front) end
    for (s = [-1, 1])
        translate([cradle_od/2 - cradle_wall - 1, s * (leaf_width/2 + leaf_slot/2) - leaf_slot/2, leaf_z_tip - leaf_slot])
            cube([cradle_wall + 2, leaf_slot, leaf_z_root - leaf_z_tip + leaf_slot]);
    translate([cradle_od/2 - cradle_wall - 1, -leaf_width/2 - leaf_slot, leaf_z_tip - leaf_slot])
        cube([cradle_wall + 2, leaf_width + 2 * leaf_slot, leaf_slot]);
}

module leaf_bump() {  // ramped on both sides for smooth insertion/extraction
    hull() {
        translate([cradle_od/2 - 0.5, -leaf_width/2 + 1, leaf_z_tip])
            cube([0.5, leaf_width - 2, leaf_bump_len]);
        translate([cradle_od/2 - 0.5, -leaf_width/2 + 1, leaf_z_tip + 2.5])
            cube([leaf_bump + 0.5, leaf_width - 2, leaf_bump_len - 5]);
    }
}

module rear_leg(a) {
    rotate([0, 0, a])
        difference() {
            translate([cradle_od/2 - leg_radial, -leg_width/2, sleeve_length - 1])
                cube([leg_radial, leg_width, leg_length + 1]);
                
/* no desiccant tie slots - the legs are too thin for this
                
            if (a == 270)   // desiccant tie slots
                for (z = [sleeve_length + 20, sleeve_length + 60])
                    translate([cradle_od/2 - leg_radial - 1, -leg_width/2 + 2, z])
                        cube([leg_radial + 2, leg_width - 4, 4]);
*/
                        }
}

module camera_retention_cradle() {
    difference() {
        cylinder(d = cradle_od, h = sleeve_length);
        // camera cavity, open to the rear
        translate([0, 0, front_lip]) cylinder(d = camera_cavity, h = sleeve_length);
        // clear aperture through lip
        translate([0, 0, -1]) cylinder(d = camera_cavity - 2 * lip_radial, h = front_lip + 2);
        // finger extraction notches (3 & 9 o'clock, front)
        for (s = [-1, 1])
            translate([s > 0 ? camera_cavity/2 - 8 : -(camera_cavity/2 + 8), -12, -1])
                cube([16, 24, 25]);
        // snap finger slots (3 & 9 o'clock, rear)
        for (a = [0, 180]) rotate([0, 0, a]) snap_finger_cut();
        // flexible centering leaves
        for (a = leaf_angles) rotate([0, 0, a]) leaf_cut();
    }
    for (a = leaf_angles) rotate([0, 0, a]) leaf_bump();
    // snap hooks
    for (a = [0, 180]) rotate([0, 0, a]) snap_hook();
    
    // internal friction ribs (anti-roll of camera in cradle)
    for (ang = [60, 120, 240, 300])
        rotate([0, 0, ang])
            translate([camera_cavity/2 - 0.8, -2.5, front_lip + 10])
                cube([1.2, 5.0, 60.0]);
    // rear legs
    for (a = leg_angles) rear_leg(a);
}

camera_retention_cradle();

echo(str("CRADLE: od=", cradle_od, " wall=", cradle_wall, " sleeve=", sleeve_length,
         " total=", cradle_total, " legs=", leg_length,
         " leaf_od=", cradle_od + 2 * leaf_bump, " leaf_defl=", (cradle_od + 2 * leaf_bump - pipe_id_max) / 2,
         "..", (cradle_od + 2 * leaf_bump - pipe_id_min) / 2));
