/**
 * ============================================================================
 * DIY Underwater Camera Housing (Hikvision DS-2CD2086G2-IU/C) - Shared Parameters
 * ============================================================================
 * Single source of truth. Included by full_assembly.scad and camera_cradle.scad.
 * All dimensions in mm. Coordinate datum: Z = 0 is the FRONT (water-side) face
 * of the PMMA window; negative Z points towards the rear of the housing.
 *
 * Architecture: single-opening front access (window = service opening),
 * PVC-U d110 x 4.2 pipe, Festflansch d110/DN100 glued socket flange,
 * full-face EPDM gasket EN 1514-1 FF DN100, solvent-welded rear cap with one
 * brass M16x1.5 cable gland (sole penetration).
 *
 * Values marked  // ⚠ MEASURE  are NOT published by the EU supplier
 * (mcm-systeme.de) or the camera maker and are taken from manufacturer
 * datasheets, standards, or estimated. Measure the real part on delivery and
 * update the value here; every derived dimension and assert below follows
 * automatically. See build_guide.md step 1 (measure-on-delivery list).
 * ============================================================================
 */

/* [PVC-U pipe: MCM 030111, d110 PN10, s = 4.2 (SDR 26)] */
pipe_od          = 110.0;
pipe_wall        = 4.2;    // minimum wall, SDR 26 (110/26); NOT EN 1452 SDR 21 (s = 5.3)
pipe_id          = pipe_od - 2 * pipe_wall;   // 101.6 nominal (min. wall) - geometry & air volume
// Pressure-pipe tolerances (ISO 11922-1 class B): wall is a MINIMUM
// with +0.7 tolerance -> real bore 100.2 ... 102.0.  ⚠ MEASURE: replace by measured bore
pipe_od_tol      = 0.4;
pipe_wall_tol    = 0.7;
pipe_id_min      = pipe_od - 2 * (pipe_wall + pipe_wall_tol);   // 100.2
pipe_id_max      = pipe_od + pipe_od_tol - 2 * pipe_wall;       // 102.0
pipe_length      = 204.0;  // cut length, FIXED by packing (see mechanical_design.md §5):
                           // 50 mm camera-spec service space behind the stub with margin
                           // (114 mm actual), clamp seat on the exposed pipe.
                           // Buoyancy is NEGATIVE by design: complete system -1054 g.

/* [Festflansch mit Klebemuffe d110 / DN100: MCM 02228 (Cepex 05 25 110)] */
ff_od            = 220.0;  // Cepex A (EN 1092-1 PN10 DN100 flange plate)
ff_thick         = 23.0;   // Cepex H1 (flange plate)  ⚠ MEASURE
ff_overall       = 66.0;   // Cepex H  (sealing face to end of hub)
ff_z             = 5.0;    // Cepex Z  (face to pipe stop = web thickness)
ff_socket_depth  = ff_overall - ff_z;   // 61 = DIN 8063 0.5*d + 6
ff_hub_od        = 131.0;  // ⚠ MEASURE (Cepex flange-adaptor table value)
ff_web_bore      = 101.6;  // ⚠ MEASURE: bore of the 5 mm web in front of the pipe stop
                           // gating value: must be >= cage_od + 0.5, the cradle passes through it
pcd              = 180.0;  // DN100 PN10/16
num_bolts        = 8;
bolt_hole_dia    = 18.0;

/* [Full-face EPDM/SBR gasket EN 1514-1 Form FF, DN100 PN10 (diconfa.de)] */
gasket_od        = 220.0;
gasket_id        = 120.0;  // diconfa EPDM/SBR DN100 PN10, 220 x 120 x 3, 8x18 on PCD 180 ⚠ MEASURE holes
gasket_thick     = 3.0;
gasket_compressed= 2.5;    // ~17 % compression at 8 N·m

/* [PMMA window (cast, Plexiglas GS)] */
pmma_od          = 220.0;
pmma_thick       = 8.0;    // stress at 0.55 bar is marginal-free (2.8 MPa on Ø101.6 span);
                           // 8 mm kept for swimmer/ball impact baseline

/* [Fasteners: M10 A4-70 (DN100 catalog size 8x M16 rejected as ~15x oversized)] */
bolt_dia         = 10.0;
bolt_len         = 60.0;   // DIN 933 M10 x 60
bolt_head_af     = 17.0;
bolt_head_h      = 6.4;
washer_od        = 30.0;   // DIN 9021 10.5 x 30 x 2.5
washer_id        = 10.5;
washer_thick     = 2.5;
pad_thick        = 1.5;    // EPDM pad under front washer (protects PMMA)
nut_h            = 10.0;   // DIN 985 M10
thread_pitch     = 1.5;
bolt_torque_nm   = 8;      // 6-10 N·m, crosswise, 3 passes; gasket stress ~1.3 MPa

/* [Rear cap: PVC-U Klebekappe d110, MCM 040710 (Cepex)] */
cap_socket_depth = 61.0;   // ⚠ MEASURE (DIN 8063 0.5*d + 6 assumed)
cap_od           = 128.0;  // ⚠ MEASURE
cap_gap          = 3.0;    // ⚠ MEASURE: pipe end to inner bottom face (dome!)
cap_base         = 10.0;   // ⚠ MEASURE: must be >= 8 mm for the tapped M16x1.5 gland hole

/* [Cable gland: nickel-plated BRASS M16x1.5, IP68 (NOT nylon: no cold-flow)] */
gland_torque_nm  = 5;      // hand-tight + 1/4 turn; 4-6 N·m, never > 8 N·m into PVC
gland_clamp_min  = 4.0;    // clamping range 4-8 mm: Ø6.2 cable sits mid-range
gland_clamp_max  = 8.0;
cable_od         = 6.2;    // 6.2 mm S/FTP PIMF (PoE), sole external penetration

/* ============================================================================
   CAMERA: Hikvision DS-2CD2086G2-IU/C - MEASURED (camera_spec_...iu.md §Mechanical MEASURED)
   Stepped barrel: Ø68.0 front/rear ends, Ø70.0 at mid-length.
   ============================================================================ */
cam_od_front     = 68.0;   // measured, front end
cam_od_mid       = 70.0;   // measured, largest diameter at mid-length
cam_od_rear      = 68.0;   // measured, rear end
cam_core_len     = 89.56;  // front face to rear face
cam_stub_len     = 8.0;    // rear cable stub
cam_stub_od      = 17.5;
cam_total_len    = 98.3;   // front face to stub end
cam_mass         = 365.0;  // g, main barrel without pigtail
cam_glass_od     = 60.0;   // ⚠ MEASURE: front glass / lens ring diameter (foam ring ID follows)
cam_mid_band_len = 25.0;   // ⚠ MEASURE: Z-extent of the Ø70.0 mid band
                           // ⚠ MEASURE: axial position of the band assumed centered:
cam_mid_band_ctr = cam_core_len / 2;   // 44.78 ⚠
// Rear face: 3x Ø6.5 blind holes, depth > 8 mm - NOT threaded; they give
// ACCESS to the chassis screws that hold the camera body together.
// Consequence: retention pins carry anti-rotation load ONLY, engage a
// limited depth, and must NEVER bottom out on the chassis screws.
cam_rear_hole_dia    = 6.5;
cam_rear_hole_count  = 3;
cam_rear_hole_pcd    = 40.0;             // ⚠ MEASURE: placeholder value!
cam_rear_hole_angles = [0, 120, 240];    // ⚠ MEASURE: assumed evenly spaced
cam_hole_depth       = 8.5;              // ⚠ MEASURE: "> 8 mm" per spec; probe softly
cam_screw_depth      = 12.0;             // ⚠ MEASURE: depth of the chassis screws below the rear face
                                        // (hole bottom to screw head; pin clearance follows)

/* [Camera retention cradle interface (shared with camera_cradle.scad)] */
cam_face_gap     = 2.2;    // camera front face 2.2 mm behind window inner face (spec: 2-3 mm)
plate_foam_thick = 3.0;    // closed-cell EPDM foam disc between camera rear face and rear plate
plate_foam_c     = 2.2;    // compressed: preload ~30-80 N, absorbs +/-1 mm tolerance
plate_foam_od    = 80.0;   // disc OD: backs the camera rear face annulus
plate_foam_id    = 22.0;   // clears the Ø17.5 cable stub and the RJ45 plug (diagonal ~14.5)
cradle_front_clr = 0.5;    // cage front face to window inner face (cage not in the load path)
pin_dia          = 6.2;    // INTEGRAL printed pins, 0.3 mm clearance in the Ø6.5 holes
pin_engage       = 4.0;    // nominal engagement when the camera is seated
pin_engage_max   = 5.0;    // hard ceiling (never deeper, chassis screws!)
front_aperture   = 78.0;   // cradle front collar aperture: camera Ø70 passes with 4 mm
                           // (there is NO foam ring on the camera front face: it could
                           //  intrude into the 111° light cone just outside the camera.
                           //  The axial datum is the printed shoulder on the Ø68->Ø70 step.)

/* [Pipe clamp position] */
clamp_width      = 30.0;

/* [Wall mount mockup: dual-pad suction lifter (2x Ø118, lever, aluminium)]
   The wall is BEHIND the housing and PERPENDICULAR to the optical axis: the
   camera looks away from the wall into the pool, with its rear (cap) facing
   the wall. The arm runs rearward along the axis, beside the housing. */
pad_dia          = 118.0;
pad_spacing      = 140.0;  // pads side by side on the wall, at x = ball_x ± 70
lever_len        = 90.0;   // ⚠ MEASURE
tile_size        = 200.0;  // ⚠ MEASURE: actual pool tile module; one pad over a grout line
grout_width      = 8.0;    // ⚠ MEASURE
ball_dia         = 25.4;   // 1" scuba ball system (double-ball clamp arm)
arm_len          = 150.0;  // stock 1" double-ball arm: wall ball -> housing ball
                           // 150 mm keeps the wall 210 mm behind the ball, so the housing
                           // rear (174 mm radius) clears it through the full +/-45 deg sweep
lifter_depth     = 60.0;   // wall face -> base-ball centre (body + boss)
ball_x           = pipe_od / 2 + 2 + 14 + 12;   // 83: clamp ear + ball radial offset
// wall_clearance is derived below (cap rear face -> wall face)

/* ============================================================================
   BUOYANCY (recorded result, not a design driver)
   ============================================================================
   The +200...+400 g net-lift requirement is WAIVED by decision (design_decisions.md
   D9). The hull length is fixed by packing. The housing SINKS: a recovery lanyard
   is mandatory.
   Per 1 mm of pipe:  enclosed air  = 8.107 cm3   (bore 81.07 cm2 x 0.1 cm)
                      wall material = 1.396 cm3  -> mass 1.982 g (PVC-U 1.42)
                      net lift      = +7.52 g/mm
   Net lift of the complete system = 7.52 * L - 2588 = -1054 g at L = 204.
   Internal air is reduced by the EXTERNAL volume of the objects inside the
   housing (camera envelope, cradle material, cable, desiccant).
   ============================================================================ */

/* ============================================================================
   DERIVED AXIAL POSITIONS (Z, negative = rearwards)
   ============================================================================ */
z_pmma_rear      = -pmma_thick;                       //   -8.0
z_ff_face        = z_pmma_rear - gasket_compressed;   //  -10.5
z_ff_rear        = z_ff_face - ff_thick;              //  -33.5
z_ff_hub_end     = z_ff_face - ff_overall;            //  -76.5
z_pipe_front     = z_ff_face - ff_z;                  //  -15.5
z_pipe_rear      = z_pipe_front - pipe_length;        // -219.5
z_cap_socket_end = z_pipe_rear + cap_socket_depth;    // -158.5 (front edge of cap)
z_cap_inner      = z_pipe_rear - cap_gap;             // -222.5
z_cap_rear       = z_cap_inner - cap_base;            // -232.5

exposed_pipe     = z_ff_hub_end - z_cap_socket_end;   // 82 mm
// Clamp as far REAR as possible on the exposed pipe: the housing is nose-heavy
// and the zero-moment point lies behind the cap, so every mm rearwards
// reduces the pitch moment on the ball joint.
z_clamp          = z_cap_socket_end + clamp_width / 2 + 5;   // -138.5
// Wall behind the housing: perpendicular to the optical axis (camera looks +Z)
wall_z           = z_clamp - arm_len - lifter_depth;  // -348.5
base_ball_z      = wall_z + lifter_depth;             // -288.5 (arm to z_clamp = 150 mm)
wall_clearance   = z_cap_rear - wall_z;               // 116: cap rear -> wall

cavity_length    = z_pmma_rear - z_cap_inner;         // 214.5 (window inner face -> cap inner bottom)
overall_length   = -z_cap_rear;                       // 232.5 (excl. bolt heads & gland)

bolt_stack = pad_thick + washer_thick + pmma_thick + gasket_thick
           + ff_thick + washer_thick + nut_h;         // uncompressed gasket = worst case (50.5)

/* Camera positions (camera face held cam_face_gap behind the window inner face) */
z_cam_face       = z_pmma_rear - cam_face_gap;        // -10.2
z_cam_rear       = z_cam_face - cam_core_len;         // -99.76
z_stub_end       = z_cam_face - cam_total_len;        // -108.5
z_cage_front     = z_pmma_rear - cradle_front_clr;    //  -8.5 (cage front face datum
                                                      //        for camera_cradle.scad)
z_plate_front    = z_cam_rear - plate_foam_c;         // -101.96 (cradle rear plate,
                                                      //        foam disc between plate & camera)
rear_free        = z_stub_end - z_cap_inner;          // 114 mm free bore behind the
                                                      // camera stub, to the cap INNER
                                                      // BOTTOM (the real back wall; the
                                                      // pipe bore is open through the cap)
pin_protr        = pin_engage + plate_foam_c;         // 6.2 mm forward of plate front face
z_pin_tip        = z_cam_rear + pin_engage;           // -95.76

/* ============================================================================
   INTERNAL TERMINATION: DIGITUS Cat.6A shielded tool-free keystone + RJ45 plug
   External S/FTP cable -> keystone (punch-down) -> RJ45 plug -> camera cable.
   The keystone + plug float inline behind the camera stub (no holder, no ties).
   Ordering: the external cable passes the gland FIRST; the keystone is punched
   down afterwards at the front opening (it cannot pass the gland or plate hole).
   ============================================================================ */
ks_w             = 14.5;   // ⚠ MEASURE: keystone body width
ks_h             = 19.5;   // ⚠ MEASURE: keystone body height
ks_len           = 30.0;   // ⚠ MEASURE: jack face -> rear (punch-down) end
ks_jack_depth    = 12.0;   // ⚠ MEASURE: RJ45 jack opening depth
rj45_plug_w      = 11.7;   // ⚠ MEASURE: plug body width (without latch)
rj45_plug_h      =  8.6;   // ⚠ MEASURE: plug body height (without latch)
rj45_plug_len    = 23.0;   // ⚠ MEASURE: cable entry -> contact tip
rj45_plug_insert = 12.0;   // ⚠ MEASURE: engaged length inside the jack
rj45_boot_d      = 12.0;   // ⚠ MEASURE: boot/heat-shrink OD at the cable entry
cam_cable_run    = 20.0;   // ⚠ SET ON BUILD: stub end -> plug cable entry (15...25)
term_slack       = 30.0;   // minimum bend/slack allowance behind the keystone

/* Desiccant pouch envelope (off-axis; the floating stack must not sag onto it) */
desiccant_w       = 36.0;  // X
desiccant_h       = 12.0;  // Y
desiccant_d       = 50.0;  // Z
desiccant_y       = -28.0; // pouch centre (⚠ keep clear of the termination sag path)
desiccant_inner_y = abs(desiccant_y) - desiccant_h / 2;   // 22.0

/* Derived termination positions */
term_stack       = cam_cable_run + (rj45_plug_len - rj45_plug_insert) + ks_len; // 61
z_plug_boot      = z_stub_end - cam_cable_run;            // -128.5
z_plug_tip       = z_plug_boot - rj45_plug_len;           // -151.5
z_ks_face        = z_plug_tip + rj45_plug_insert;         // -139.5
z_ks_rear        = z_ks_face - ks_len;                    // -169.5
ext_cable_run    = z_ks_rear - z_cap_inner;               // 53.0
rj45_plug_diag   = sqrt(rj45_plug_w^2 + rj45_plug_h^2);   // 14.52
ks_outer_r       = sqrt((ks_w / 2)^2 + (ks_h / 2)^2);     // 12.15
ks_cross_diag    = sqrt(ks_w^2 + ks_h^2);                 // 24.30

/* ============================================================================
   DESIGN RULE CHECKS (asserts)
   ============================================================================ */
assert(bolt_len >= bolt_stack + 2 * thread_pitch,
       str("Bolt too short: stack ", bolt_stack, " + 2 threads > ", bolt_len));
assert(exposed_pipe >= clamp_width + 20,
       str("Exposed pipe ", exposed_pipe, " mm too short for clamp"));
assert(pcd / 2 + washer_od / 2 <= pmma_od / 2 - 2, "Washer overhangs window edge");
assert(gasket_id / 2 > ff_web_bore / 2, "Gasket ID must clear web bore");
assert(ff_web_bore >= pipe_id_min, "Web bore smaller than smallest pipe bore (camera/cradle cannot enter)");

// Retention pins: chassis screws live at the bottom of the rear holes.
assert(pin_engage <= pin_engage_max, "Pin engagement deeper than hard ceiling");
assert(pin_engage <= cam_hole_depth - 3,
       str("Pin engagement ", pin_engage, " mm leaves < 3 mm clearance to the hole bottom"));
assert(pin_engage <= cam_screw_depth - 3,
       str("Pin engagement ", pin_engage, " mm leaves < 3 mm clearance to the chassis screws"));
assert(pin_dia <= cam_rear_hole_dia - 0.15, "Pin has no running clearance in the Ø6.5 hole");
assert(cam_rear_hole_pcd / 2 + cam_rear_hole_dia / 2 < cam_od_rear / 2,
       "Rear holes do not fit on the rear face - check PCD");
assert(cam_rear_hole_pcd / 2 - cam_rear_hole_dia / 2 > cam_stub_od / 2 + 2,
       "Pin bosses collide with the central stub hole in the rear plate");

// Camera position and optics
assert(1.5 <= cam_face_gap && cam_face_gap <= 3.5, "Camera face gap outside 2-3 mm spec window");
assert(front_aperture >= cam_od_mid + 1, "Camera cannot pass front aperture");
assert(rear_free >= 50, str("Rear clearance ", rear_free, " mm below 50 mm minimum"));

// Internal termination envelope: keystone + RJ45 plug float inline in the free bore
assert(term_stack + term_slack <= rear_free,
       str("Termination stack ", term_stack, " + slack ", term_slack,
           " mm exceeds rear_free ", rear_free));
assert(cam_cable_run >= 10, "Camera cable run too short for plug strain relief");
assert(rj45_plug_len > rj45_plug_insert, "Plug insertion depth exceeds plug length");
assert(ks_len > ks_jack_depth, "Keystone body shorter than the jack opening");
assert(ext_cable_run >= 30,
       str("External cable run only ", ext_cable_run, " mm: bend radius too tight"));
assert(z_ks_rear > z_cap_inner + 20, "Keystone too close to the cap/gland");
assert(ks_outer_r + 5 <= desiccant_inner_y,
       "Keystone nominal envelope too close to the desiccant pouch");

// Cradle vs. pipe bore band (final geometry asserts live in camera_cradle.scad)
assert(pipe_id_max - pipe_id_min <= 4, "Bore tolerance band too wide for leaf design");

// Wall mount: the arm must exactly bridge the base ball and the housing ball
assert(abs((z_clamp - base_ball_z) - arm_len) < 0.5,
       str("Arm ", arm_len, " mm does not match wall-to-clamp distance ", z_clamp - base_ball_z));
assert(wall_clearance >= 60,
       str("Cap rear face only ", wall_clearance, " mm from the wall: articulation and cable space"));

echo(str("REAR_CLEARANCE=", rear_free, " mm behind camera stub to the cap inner bottom",
         rear_free >= 100 ? " - OK" : " - check the termination stack"));
echo(str("TERMINATION: stack=", term_stack, " mm (cam_run=", cam_cable_run,
         ", plug=", rj45_plug_len, ", insert=", rj45_plug_insert, ", ks=", ks_len,
         "); keystone rear Z=", z_ks_rear, "; external run=", ext_cable_run,
         " mm; axial spare=", rear_free - term_stack, " mm"));
echo(str("BUOYANCY (recorded, negative by design): net = 7.52 * ", pipe_length, " - 2588 = ",
         7.52 * pipe_length - 2588, " g; recovery lanyard mandatory"));

echo(str("ASSEMBLY: pipe=", pipe_length, " exposed=", exposed_pipe, " z_clamp=", z_clamp,
         " cavity=", cavity_length, " overall=", overall_length, " bolt_stack=", bolt_stack));
