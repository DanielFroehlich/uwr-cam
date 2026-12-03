/**
 * ============================================================================
 * DIY Underwater Camera Housing - Shared Parameters (single source of truth)
 * ============================================================================
 * Included by full_assembly.scad and camera_cradle.scad.
 * All dimensions in mm. Coordinate datum: Z = 0 is the FRONT (water-side) face
 * of the PMMA window; negative Z points towards the rear of the housing.
 *
 * Values marked  // ⚠ MEASURE  are not published by the EU supplier
 * (mcm-systeme.de) and are taken from the Cepex manufacturer datasheet or
 * estimated. Measure the real part on delivery and update the value here;
 * every derived dimension and the asserts below follow automatically.
 * ============================================================================
 */

/* [PVC-U pipe: MCM 03092361, d140 PN10, s = 5.4 (SDR 26)] */
pipe_od          = 140.0;
pipe_wall        = 5.4;    // NOT the EN 1452 PN10/SDR 21 pipe (s = 6.7): cradle would not fit
pipe_id          = pipe_od - 2 * pipe_wall;   // 129.2 nominal (min. wall) - used for geometry & air volume
// Pressure-pipe tolerances (EN ISO 1452 / ISO 11922-1 grade V): mean OD 0/+0.4,
// wall e = 5.4 is a MINIMUM with +0.8 tolerance -> real bore 127.6 ... 129.6.
pipe_od_tol      = 0.4;
pipe_wall_tol    = 0.8;
pipe_id_min      = pipe_od - 2 * (pipe_wall + pipe_wall_tol);   // 127.6  ⚠ MEASURE: replace by measured bore
pipe_id_max      = pipe_od + pipe_od_tol - 2 * pipe_wall;       // 129.6
pipe_length      = 250.0;  // cut length; final value from buoyancy formula in mechanical_design.md

/* [Festflansch mit Klebemuffe d140 / DN125: MCM 02230 (Cepex 05 25 140)] */
ff_od            = 250.0;  // Cepex A
ff_thick         = 28.0;   // Cepex H1 (flange plate)
ff_overall       = 81.0;   // Cepex H  (face to end of hub)
ff_z             = 5.0;    // Cepex Z  (face to pipe stop = web thickness)
ff_socket_depth  = ff_overall - ff_z;   // 76 = DIN 8063 0.5*d + 6
ff_hub_od        = 165.0;  // ⚠ MEASURE (Cepex flange-adaptor value used)
ff_web_bore      = 129.2;  // ⚠ MEASURE: bore of the 5 mm web in front of the pipe stop (must be >= cradle_od + 0.5)
pcd              = 210.0;  // DN125 PN10/16
num_bolts        = 8;
bolt_hole_dia    = 18.0;

/* [Full-face EPDM/SBR gasket EN 1514-1 Form FF, DN125 PN10 (diconfa.de)] */
gasket_od        = 250.0;
gasket_id        = 146.0;  // diconfa.de EPDM/SBR DN125 PN10, 250 x 146 x 3, 8x18 on PCD 210
gasket_thick     = 3.0;
gasket_compressed= 2.5;    // ~17 % compression at 8 N·m

/* [PMMA window (cast, Plexiglas GS)] */
pmma_od          = 250.0;
pmma_thick       = 8.0;

/* [Fasteners: M10 A4-70] */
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
bolt_torque_nm   = 8;      // 6-10 N·m, crosswise, 3 passes

/* [Rear cap: PVC-U Klebekappe d140, MCM 040712] */
cap_socket_depth = 76.0;   // ⚠ MEASURE (DIN 8063 value assumed)
cap_od           = 160.0;  // ⚠ MEASURE
cap_gap          = 3.0;    // ⚠ MEASURE: pipe end to inner bottom face
cap_base         = 10.0;   // ⚠ MEASURE: must be >= 8 mm for the tapped M16x1.5 gland hole

/* [Camera: Dahua IPC-HDW5842TM-ASE-S3] */
camera_od        = 121.9;  // ⚠ MEASURE on arrival
camera_len       = 99.0;   // ⚠ MEASURE on arrival
camera_eyeball   = 95.0;   // ⚠ MEASURE on arrival

/* [Camera cradle interface (shared with camera_cradle.scad)] */
cradle_od        = pipe_id_min - 1.0;   // 126.6: clears the smallest possible bore; flex ribs centre it
foam_thick       = 3.0;    // closed-cell EPDM sponge ring on the cradle lip
foam_compressed  = 2.0;    // compressed by 1 mm -> axial preload, absorbs +/-1 mm cavity tolerance

/* [Pipe clamp position] */
clamp_width      = 30.0;

/* ============================================================================
   DERIVED AXIAL POSITIONS (Z, negative = rearwards)
   ============================================================================ */
z_pmma_rear      = -pmma_thick;                       //  -8.0
z_ff_face        = z_pmma_rear - gasket_compressed;   // -10.5
z_ff_rear        = z_ff_face - ff_thick;              // -38.5
z_ff_hub_end     = z_ff_face - ff_overall;            // -91.5
z_pipe_front     = z_ff_face - ff_z;                  // -15.5
z_pipe_rear      = z_pipe_front - pipe_length;        // -265.5
z_cap_socket_end = z_pipe_rear + cap_socket_depth;    // -189.5 (front edge of cap)
z_cap_inner      = z_pipe_rear - cap_gap;             // -268.5
z_cap_rear       = z_cap_inner - cap_base;            // -278.5

exposed_pipe     = z_ff_hub_end - z_cap_socket_end;   // 98
// Clamp as far REAR as possible on the exposed pipe: the housing is nose-heavy
// (CoG -74, CoB -109 mm) and the zero-moment point lies behind the cap, so
// every mm rearwards reduces the pitch moment on the ball joint.
z_clamp          = z_cap_socket_end + clamp_width / 2 + 5;   // -169.5
cavity_length    = z_pmma_rear - z_cap_inner;         // 260.5 (window inner face -> cap inner bottom)
overall_length   = -z_cap_rear;                       // 278.5 (excl. bolt heads & gland)

bolt_stack = pad_thick + washer_thick + pmma_thick + gasket_thick
           + ff_thick + washer_thick + nut_h;         // uncompressed gasket = worst case

/* ============================================================================
   DESIGN RULE CHECKS
   ============================================================================ */
assert(bolt_len >= bolt_stack + 2 * thread_pitch,
       str("Bolt too short: stack ", bolt_stack, " + 2 threads > ", bolt_len));
assert(exposed_pipe >= clamp_width + 20,
       str("Exposed pipe ", exposed_pipe, " mm too short for clamp"));
assert(pcd / 2 + washer_od / 2 <= pmma_od / 2 - 2, "Washer overhangs window edge");
assert(gasket_id / 2 > ff_web_bore / 2, "Gasket ID must clear web bore");
