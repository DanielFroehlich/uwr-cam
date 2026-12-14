/**
 * ============================================================================
 * DIY Underwater Camera Housing (Hikvision) - Camera Retention Cradle
 * Target Camera: Hikvision DS-2CD2086G2-IU/C (intact bullet barrel)
 * Target Pipe  : PVC-U d110 x 4.2 (PVC-Welt AR0110.P10, bore 100.2 ... 101.6 with tolerances)
 * ============================================================================
 * Local coordinates: Z = 0 is the cage FRONT face (towards the window);
 * -Z points towards the rear. Y+ = 12 o'clock. No rotation needed: the
 * assembly translates this module so that local Z=0 sits at z_cage_front.
 *
 * Function (spider cage, NOT a full sleeve - "best part is no part"):
 *   - Front collar with clear aperture (Ø78): the camera face shows through
 *     to the window; finger notches at 3 & 9 o'clock for extraction.
 *   - AXIAL DATUM = hard printed shoulder ring (Ø78 / Ø69.2 x 4) on 3 struts,
 *     bearing on the camera's own Ø68 -> Ø70 step 22 mm behind the face.
 *     It sits behind the opaque front cap, so it cannot reach the light cone
 *     (zero vignetting). There is NO foam or ring in front of the camera face.
 *   - 3 INTEGRAL printed retention pins on the rear plate engage the camera's
 *     3x Ø6.5 mm rear holes (anti-rotation, radial location only - ZERO
 *     axial load; the holes give access to the camera chassis screws, so
 *     pin engagement is limited to pin_engage mm and never bottoms out).
 *   - Camera slides in from the FRONT; chamfered pin tips allow a
 *     rotate-then-press seating (see build_guide.md). Removal = slide forward.
 *   - Axial sandwich (external loads never reach the pins):
 *     shoulder stop -> camera -> plate foam disc -> rear plate -> rails/legs
 *     -> cap bottom. The plate foam preloads the camera onto the shoulder
 *     (30-80 N) and absorbs the housing length tolerance.
 *   - Short Ø70.4 centering ring rides the Ø70.0 mid-band of the stepped
 *     barrel (largest diameter); Ø68 zones stay clear.
 *   - 3 flexible leaves (bore band 100.2...102.0) centre the cage; each is a
 *     plain band cantilevered from the front collar, free end rearward.
 *     Leaves flex only, rails stay rigid.
 *   - 3 thin legs reach the cap bottom: the cage is captured between
 *     window and cap. Two Ø3 tie holes in the rear plate carry the 10 g
 *     desiccant pouch.
 *
 * Print: PETG (or ASA / PA12 SLS). PETG: 0.2 mm layers, 4 perimeters,
 * 30 % gyroid, pins & bosses 100 % infill. Part is 214 mm long: print it
 * lying on a rail side with supports (FDM) or order SLS (no supports).
 * Keep pin layers perpendicular to the pin axis if possible (shear loads).
 * ============================================================================
 */

include <housing_params.scad>

$fn = 120;

/* [Cage geometry] */
cage_od          = pipe_id_min - 0.6;     // 99.6: clears the smallest possible bore
front_ring_od    = cage_od;
front_ring_id    = 78.0;    // collar aperture: camera Ø 70 passes with 4 mm
front_ring_h     = 6.0;
rail_angles      = [30, 150, 270];   // 270 = 6 o'clock leg (cable side clear of 12)
rail_arc_deg     = 20.0;
rail_wall        = 2.5;
leg_width        = 8.0;
leg_wall         = 3.5;
tie_ring_z_frac  = 0.65;   // stiffening ring at 65 % of the leg length (handling / print)
tie_ring_width   = 3.0;
tie_ring_wall    = 2.5;

/* [Axial stop: hard shoulder on the camera's own Ø68 -> Ø70 step]
   The stop ring sits BEHIND the camera front face by cam_step_z, outside the
   opaque Ø 68 front cap, so it cannot enter the optical path. It also gives
   the axial datum; the plate foam pushes the camera forward onto it. */
cam_step_z        = 22.0;   // ⚠ MEASURE: Ø68 front cap length before the Ø70 band starts
shoulder_id       = cam_od_mid - 0.8;    // 69.2: front cap Ø68 passes, Ø70 tube stops
shoulder_od       = 78.0;
shoulder_h        = 4.0;
shoulder_strut_w  = 5.0;    // 3 struts collar -> stop ring, outside the Ø70 envelope

/* [Centering ring (stepped barrel: Ø70.0 mid band)] */
center_ring_id   = cam_od_mid + 0.4;       // 70.4
center_ring_wall = 3.0;
center_ring_len  = 16.0;
spoke_width      = 6.0;

/* [Rear plate + integral pins] */
plate_thick      = 5.0;
plate_od         = 80.0;   // backs the Ø80 plate foam disc (camera rear face annulus)
plate_id         = 22.0;   // clears the Ø17.5 stub and the RJ45 plug (diagonal ~14.5) in service
pin_boss_dia     = 10.0;
pin_boss_h       = 1.0;    // reinforcement where the pin meets the plate
                           // (1 mm: top sits 1.2 mm clear of the camera rear face)
desiccant_hole_d = 3.0;
desiccant_angles = [60, 300];  // between the pin bosses; ~62 mm spacing for the pouch

/* [Flexible front leaves (bore band centring)]
   Each leaf is a plain band cantilevered directly off the front collar's
   rear face; no slots or root web are needed. The free (rear) end carries
   the radial bump that preloads the pipe bore.
   Spring rate is set by the wall thickness (scales with t^3), not by the
   arc curvature (a 14 deg arc is only ~1 % stiffer than a flat strip in
   radial bending). 2.5 mm wall -> ~4 N per leaf / ~11 N total at the
   smallest bore (1.25 mm bump deflection), ~9 MPa root stress. */
leaf_angles   = [90, 210, 330];   // clear of rails (30/150/270) and finger notches (0/180)
leaf_width    = 12.0;             // tangential leaf width
leaf_free_z   = -40.0;            // free (rear) end, local Z
leaf_bump     = 1.55;             // radial protrusion: tip OD = cage_od + 2*leaf_bump = 102.7
leaf_bump_len = 8.0;
leaf_id       = 94.6;             // leaf inner face: 2.5 mm wall = soft spring
leaf_arc_deg  = 2 * asin(leaf_width / 2 / ((leaf_id + cage_od) / 4));  // ~14.2 deg at mid-radius

/* ---- local axial positions (negative = rearwards, Z=0 = cage front face) ---- */
cam_face_local    = cradle_front_clr - cam_face_gap;            // -1.7
shoulder_z        = cam_face_local - cam_step_z;                // rear face of the stop ring
cam_rear_local    = cam_face_local - cam_core_len;              // -91.26
plate_front_local = cam_rear_local - plate_foam_c;              // -93.46
plate_rear_local  = plate_front_local - plate_thick;            // -98.46
cage_total_local  = z_cage_front - z_cap_inner;                 // 212.0
leg_len           = cage_total_local + plate_rear_local;        // leg starts at plate rear
rail_z_from       = -front_ring_h;
rail_z_to         = plate_rear_local;
center_ring_ctr   = cam_face_local - cam_mid_band_ctr;          // mid-band centre, local Z (negative)

/* ---- design rule checks ---- */
assert(cage_od <= pipe_id_min - 0.5, "Cage does not clear the smallest pipe bore");
assert(cage_od <= ff_web_bore - 0.5, "Cage does not pass the Festflansch web bore");
assert(cage_od + 2 * leaf_bump >= pipe_id_max + 0.5, "Centering leaves do not touch the largest bore");
assert((cage_od + 2 * leaf_bump - pipe_id_min) / 2 <= 1.6, "Leaf deflection too large for PETG");
assert(center_ring_id >= cam_od_mid + 0.3, "Camera cannot slide through the centering ring");
assert(front_ring_id >= cam_od_mid + 1, "Camera cannot pass the front collar aperture");
assert(shoulder_id > cam_od_front, "Front cap Ø68 cannot pass the axial stop ring");
assert(shoulder_id < cam_od_mid, "Ø70 tube does not stop on the axial shoulder");
assert(cam_step_z > 5 && cam_step_z < cam_core_len / 2, "Camera step position out of range");
assert(leg_len > 0, "Cavity shorter than cage");
assert((cage_od / 2 - rail_wall) - (center_ring_id / 2 + center_ring_wall) >= 1, "Spoke span error");

// Internal termination service clearance: the keystone + plug float behind the plate
assert(plate_id >= rj45_plug_diag + 2,
       str("Cradle plate hole Ø", plate_id, " cannot pass the RJ45 plug diagonal ",
           rj45_plug_diag));
assert(plate_id >= rj45_boot_d + 2,
       str("Cradle plate hole Ø", plate_id, " cannot pass the plug boot Ø", rj45_boot_d));
assert(ks_outer_r + 5 <= cage_od / 2 - leg_wall,
       str("Keystone envelope ", ks_outer_r, " mm collides with the cradle legs"));
echo(str("KEYSTONE: cross diagonal=", ks_cross_diag, " mm > plate_id=", plate_id,
         " -> stays behind the plate (by design)"));

/* ============================================================================
   HELPERS
   ============================================================================ */
module ring(od, id, h) {
    difference() { cylinder(d = od, h = h); translate([0, 0, -1]) cylinder(d = id, h = h + 2); }
}

// partial annulus band between r_in and r_out, z0 (top/near front) .. z1 (rear)
module arc_band(a, arc, r_in, r_out, z0, z1) {
    rotate([0, 0, a])
        intersection() {
            translate([0, 0, z1]) ring(r_out * 2, r_in * 2, z0 - z1);
            R = r_out + 1;
            translate([0, 0, z1 - 1])
                linear_extrude(height = z0 - z1 + 2)
                    polygon([[0, 0],
                             [R * cos(-arc / 2), R * sin(-arc / 2)],
                             [R, 0],
                             [R * cos(arc / 2), R * sin(arc / 2)]]);
        }
}

/* ============================================================================
   FEATURES
   ============================================================================ */
module leaf_band(a) {
    // plain cantilever: front collar (z = 0 .. -front_ring_h) -> free rear end
    arc_band(a, leaf_arc_deg, leaf_id / 2, cage_od / 2, 0, leaf_free_z);
}

module leaf_bump_geom(a) {   // ramped on both sides for smooth insertion/extraction
    rotate([0, 0, a])
        hull() {
            translate([cage_od / 2 - 0.5, -leaf_width / 2 + 1, leaf_free_z + 2])
                cube([0.5, leaf_width - 2, leaf_bump_len]);
            translate([cage_od / 2 - 0.5, -leaf_width / 2 + 1, leaf_free_z + 4.5])
                cube([leaf_bump + 0.5, leaf_width - 2, leaf_bump_len - 5]);
        }
}

module rail(a) {
    // deepened carrier walls double as rails? No: rails at their own angles, full wall to the plate
    arc_band(a, rail_arc_deg, cage_od / 2 - rail_wall, cage_od / 2, rail_z_from, rail_z_to);
}

module leg(a) {
    rotate([0, 0, a])
        translate([cage_od / 2 - leg_wall, -leg_width / 2, plate_rear_local - leg_len])
            cube([leg_wall, leg_width, leg_len + 0.5]);  // ends flush at the cap inner bottom
}

module tie_ring() {
    translate([0, 0, plate_rear_local - tie_ring_z_frac * leg_len - tie_ring_width])
        ring(cage_od - 0.4, cage_od - 0.4 - 2 * tie_ring_wall, tie_ring_width);
}

module rear_plate() {
    translate([0, 0, plate_rear_local])
        difference() {
            union() {
                ring(plate_od, plate_id, plate_thick);
                // 3 tabs from the plate rim to the rails
                for (a = rail_angles) rotate([0, 0, a])
                    translate([plate_od / 2 - 1, -spoke_width / 2, 0])
                        cube([cage_od / 2 - rail_wall - plate_od / 2 + 2, spoke_width, plate_thick]);
            }
            // desiccant tie holes (through the plate, between the pin bosses)
            for (a = desiccant_angles) rotate([0, 0, a])
                translate([plate_id / 2 + 10, 0, -1]) cylinder(d = desiccant_hole_d, h = plate_thick + 2);
        }
}

module pin(a) {
    rotate([0, 0, a])
        translate([cam_rear_hole_pcd / 2, 0, plate_front_local]) {
            cylinder(d = pin_boss_dia, h = pin_boss_h);
            translate([0, 0, pin_boss_h]) cylinder(d = pin_dia, h = pin_protr - pin_boss_h - 1.5);
            translate([0, 0, pin_protr - 1.5]) cylinder(d1 = pin_dia, d2 = pin_dia/2, h = 1.5);  // chamfer tip
        }
}

module finger_notches() {
    for (s = [-1, 1])
        translate([s > 0 ? front_ring_id / 2 - 8 : -(front_ring_id / 2 + 8), -12, -(front_ring_h + 1)])
            cube([16, 24, front_ring_h + 2]);
}

module axial_stop() {
    // Hard shoulder on the camera's Ø68 -> Ø70 step. Fully behind the opaque front
    // cap, so no part of it can enter the light cone (zero vignetting).
    translate([0, 0, shoulder_z]) ring(shoulder_od, shoulder_id, shoulder_h);
    for (a = rail_angles) rotate([0, 0, a])
        translate([shoulder_od / 2 - 1.5, -shoulder_strut_w / 2, shoulder_z])
            cube([cage_od / 2 - rail_wall - shoulder_od / 2 + 2.5, shoulder_strut_w,
                  -front_ring_h - shoulder_z]);   // collar -> stop ring
}

/* ============================================================================
   ASSEMBLY
   ============================================================================ */
module camera_retention_cradle() {
    difference() {
        union() {
            // front collar (camera passes; finger notches for extraction)
            translate([0, 0, -front_ring_h]) ring(front_ring_od, front_ring_id, front_ring_h);
            // flexible bore-centring leaves, cantilevered off the front collar
            for (a = leaf_angles) leaf_band(a);
            // hard axial stop on the camera's Ø68 -> Ø70 step
            axial_stop();
            // rails ring->plate, thin legs plate->cap bottom
            for (a = rail_angles) { rail(a); leg(a); }
            tie_ring();
            // centering ring on the Ø70 mid band + spokes to the rails
            translate([0, 0, center_ring_ctr - center_ring_len / 2])
                ring(center_ring_id + 2 * center_ring_wall, center_ring_id, center_ring_len);
            for (a = rail_angles) rotate([0, 0, a])
                translate([center_ring_id / 2 + center_ring_wall - 1, -spoke_width / 2,
                           center_ring_ctr - center_ring_len / 2])
                    cube([cage_od / 2 - rail_wall - center_ring_id / 2 - center_ring_wall + 2,
                          spoke_width, center_ring_len - 2]);
            // rear plate + integral pins (members of the union; foam holes match)
            rear_plate();
        }
        // cuts
        finger_notches();
    }
    // flex-leaf bumps (outside the cut body)
    for (a = leaf_angles) leaf_bump_geom(a);
    // integral retention pins, forward of the plate face, through the plate-foam holes
    for (a = cam_rear_hole_angles) pin(a);
}

// Centred on the origin for preview/renders (top-level only; `use` imports
// modules only, so full_assembly.scad is unaffected by this transform).
translate([0, 0, +cage_total_local / 2]) camera_retention_cradle();

echo(str("CRADLE: cage_od=", cage_od, " total=", cage_total_local, " legs=", leg_len,
         " plate=", plate_front_local, " pin_tip=", plate_front_local + pin_protr,
         " center_ring_id=", center_ring_id, " leaf_tip_od=", cage_od + 2 * leaf_bump,
         " leaf_defl=", (cage_od + 2 * leaf_bump - pipe_id_max) / 2, "..",
         (cage_od + 2 * leaf_bump - pipe_id_min) / 2));
