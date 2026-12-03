/**
 * ============================================================================
 * DIY Underwater Camera Housing - Full System Assembly
 * ============================================================================
 * Source of Truth: mechanical_design.md
 * Target Camera  : Dahua IPC-HDW5842TM-ASE-S3
 * Target Pipe    : Metric DIN EN ISO 1452 PVC-U da=140 mm, PN10 (Cut Length = 160 mm)
 * Flange Standard: Losflansch DN 125, PN10 (8x M16 on PCD 210 mm)
 *
 * This master visualization script brings together:
 *   1. PVC Pressure Pipe & Solvent Fittings (Bundbuchse & Klebekappe)
 *   2. DN 125 Flange Clamping Stack (Losflansch, PMMA disc, Spacer Ring, Gasket)
 *   3. 3D-Printed Camera Retention Cradle & Trim Ballast / Desiccant
 *   4. Dahua Turret Camera Envelope Mockup
 *   5. Full Fastener & Sealing Array (8x M16 bolts, EPDM buffer washers, nuts)
 *   6. Rear IP68 M16 Cable Gland Penetration
 *
 * Features:
 *   - Parametric Exploded View: set `explode_distance` > 0 to separate components.
 *   - Longitudinal Cutaway View: toggle `show_cutaway` to inspect internal fit.
 *   - Modular Layer Visibility: toggle individual subsystems on/off.
 * ============================================================================
 */

$fn = 120;

// Import 3D printed components from their standalone design files
use <camera_cradle.scad>
use <flange_spacer_ring.scad>

/* [Visualization & Inspection Controls] */
// Distance multiplier for exploding the parts along the Z-axis (mm)
explode_distance         = 0;     // [0:5:80]

// Cut away half of the assembly to inspect interior clearances and internal parts
show_cutaway             = true;

// Subsystem visibility toggles
show_fasteners           = true;
show_flange_stack        = true;
show_pvc_hull            = true;
show_cradle_and_ballast  = true;
show_camera              = true;
show_cable_gland         = true;

/* [Material Color Palette] */
color_pmma       = [0.82, 0.94, 1.00, 0.38]; // Optical PMMA Cast Acrylic (transparent)
color_pvcu       = [0.28, 0.30, 0.33, 0.95]; // Industrial Metric PVC-U (dark slate grey)
color_losflansch = [0.35, 0.38, 0.42, 0.95]; // Losflansch backing ring (medium grey)
color_petg_crad  = [0.12, 0.65, 0.88, 0.90]; // 3D Printed PETG Cradle (cyan blue)
color_petg_ring  = [0.95, 0.48, 0.12, 0.90]; // 3D Printed PETG Spacer Ring (safety orange)
color_epdm       = [0.10, 0.10, 0.11, 0.98]; // Shore A 60/65 EPDM Rubber (matte black)
color_v4a        = [0.80, 0.82, 0.85, 1.00]; // V4A / 316 Stainless Steel (metallic)
color_camera     = [0.96, 0.96, 0.96, 0.95]; // Dahua White Cast Housing
color_lens       = [0.08, 0.08, 0.09, 1.00]; // Camera Optical Lens Core
color_ballast    = [0.45, 0.45, 0.50, 1.00]; // Lead trim weight
color_desiccant  = [0.90, 0.88, 0.75, 0.95]; // Silica gel packet

/* [Core Engineering Dimensions (from mechanical_design.md)] */
pipe_od          = 140.0;
pipe_id          = 129.2;
pipe_cut_length  = 160.0;

bundbuchse_od    = 188.0;
bundbuchse_id    = 140.0;
collar_height    = 18.0;
socket_depth     = 76.0;
socket_od        = 154.0;

losflansch_od    = 250.0;
losflansch_id    = 146.0;
losflansch_thick = 24.0;
pcd              = 210.0;
num_bolts        = 8;
bolt_dia         = 16.0;
bolt_hole_dia    = 18.0;

pmma_od          = 250.0;
pmma_thick       = 8.0;

gasket_id        = 140.0;
gasket_od        = 192.0;
gasket_thick     = 3.0;

washer_od        = 30.0;
buffer_washer_th = 3.0;

cap_socket_od    = 154.0;
cap_socket_depth = 76.0;
cap_bottom_wall  = 10.0;
cap_axial_ext    = 16.0;

camera_od        = 121.9;
camera_len       = 99.0;

/* ============================================================================
   DETAILED COMPONENT MODULES
   ============================================================================ */

/**
 * 1. PMMA Front Optical Disc
 * Diameter: 250 mm, Thickness: 8 mm, 8x 18 mm holes on PCD 210 mm
 */
module part_pmma_window() {
    color(color_pmma)
    difference() {
        cylinder(d = pmma_od, h = pmma_thick, center = false);
        for (i = [0 : num_bolts - 1]) {
            rotate([0, 0, i * (360 / num_bolts)])
                translate([pcd / 2, 0, -1])
                    cylinder(d = bolt_hole_dia, h = pmma_thick + 2, center = false);
        }
    }
}

/**
 * 2. Primary EPDM Face Gasket (DIN EN 1514-1 Form IBC)
 * 140 mm ID x 192 mm OD x 3 mm thick (sits inside bolt circle)
 */
module part_primary_gasket() {
    color(color_epdm)
    difference() {
        cylinder(d = gasket_od, h = gasket_thick, center = false);
        translate([0, 0, -1])
            cylinder(d = gasket_id, h = gasket_thick + 2, center = false);
    }
}

/**
 * 3. Outer Support D-Profile EPDM Buffer Washers (Rear of PMMA)
 * 8x washers under bolt clamping zone
 */
module part_rear_buffer_washers() {
    color(color_epdm)
    for (i = [0 : num_bolts - 1]) {
        rotate([0, 0, i * (360 / num_bolts)])
            translate([pcd / 2, 0, 0])
                difference() {
                    cylinder(d = washer_od, h = buffer_washer_th, center = false);
                    translate([0, 0, -1])
                        cylinder(d = bolt_hole_dia, h = buffer_washer_th + 2, center = false);
                    // D-profile chord trim facing center
                    translate([-washer_od, -washer_od/2, -1])
                        cube([washer_od/2 - (pcd/2 - gasket_od/2 - 0.5), washer_od, buffer_washer_th + 2]);
                }
    }
}

/**
 * 4. Front Protective EPDM Buffer Washers & V4A Steel Washers
 */
module part_front_washers() {
    for (i = [0 : num_bolts - 1]) {
        rotate([0, 0, i * (360 / num_bolts)])
            translate([pcd / 2, 0, 0]) {
                // EPDM cushion washer (1.5 mm)
                color(color_epdm)
                difference() {
                    cylinder(d = washer_od, h = 1.5, center = false);
                    translate([0, 0, -1])
                        cylinder(d = bolt_hole_dia, h = 3.5, center = false);
                }
                // DIN 125A V4A washer (3.0 mm)
                color(color_v4a)
                translate([0, 0, 1.5])
                difference() {
                    cylinder(d = washer_od, h = 3.0, center = false);
                    translate([0, 0, -1])
                        cylinder(d = bolt_hole_dia, h = 5.0, center = false);
                }
            }
    }
}

/**
 * 5. M16 x 80 mm Hex Head Bolts (DIN 933, V4A)
 */
module part_hex_bolts() {
    color(color_v4a)
    for (i = [0 : num_bolts - 1]) {
        rotate([0, 0, i * (360 / num_bolts)])
            translate([pcd / 2, 0, 0]) {
                // Hex Head (across flats 24 mm, height 10 mm)
                cylinder(r = 24 / sqrt(3), h = 10.0, $fn = 6, center = false);
                // 80 mm Shank extending downwards (-Z)
                translate([0, 0, -80.0])
                    cylinder(d = bolt_dia, h = 80.0, center = false);
            }
    }
}

/**
 * 6. Rear Fasteners: DIN 125A Washers & M16 Nylon Locknuts
 */
module part_rear_nuts_and_washers() {
    color(color_v4a)
    for (i = [0 : num_bolts - 1]) {
        rotate([0, 0, i * (360 / num_bolts)])
            translate([pcd / 2, 0, 0]) {
                // DIN 125A V4A washer (3.0 mm)
                difference() {
                    cylinder(d = washer_od, h = 3.0, center = false);
                    translate([0, 0, -1])
                        cylinder(d = bolt_hole_dia, h = 5.0, center = false);
                }
                // DIN 985 M16 Locknut (height 16 mm)
                translate([0, 0, -16.0])
                    cylinder(r = 24 / sqrt(3), h = 16.0, $fn = 6, center = false);
            }
    }
}

/**
 * 7. PVC-U Bundbuchse 140 mm (MCM 0110908)
 * Collar OD 188 mm, height 18 mm. Socket depth 76 mm, OD 154 mm, ID 140 mm.
 */
module part_pvc_bundbuchse() {
    color(color_pvcu)
    difference() {
        union() {
            // Flanged Collar Ring (OD 188 mm, 18 mm axial height)
            cylinder(d = bundbuchse_od, h = collar_height, center = false);

            // Solvent Socket (OD 154 mm, extending 76 mm behind collar)
            translate([0, 0, -socket_depth])
                cylinder(d = socket_od, h = socket_depth, center = false);
        }

        // Inner clear bore through front collar (140 mm)
        translate([0, 0, -1])
            cylinder(d = bundbuchse_id, h = collar_height + 2, center = false);

        // Pipe socket internal bore (140 mm ID receiving the pipe)
        translate([0, 0, -socket_depth - 1])
            cylinder(d = pipe_od, h = socket_depth + 1, center = false);

        // Anti-rotation notch filed at 12 o'clock into internal shoulder
        translate([-3.25, pipe_od/2 - 3.0, -1])
            cube([6.5, 5.0, 7.0]);
    }
}

/**
 * 8. PVC-U Losflansch DN 125 (Backing Ring, PN10)
 * OD 250 mm, ID 146 mm, thickness 24 mm, 8x 18 mm holes on PCD 210 mm
 */
module part_pvc_losflansch() {
    color(color_losflansch)
    difference() {
        cylinder(d = losflansch_od, h = losflansch_thick, center = false);

        // Inner bore slipping over Bundbuchse socket/pipe
        translate([0, 0, -1])
            cylinder(d = losflansch_id, h = losflansch_thick + 2, center = false);

        // 8x M16 Bolt Clearance Holes on PCD 210 mm
        for (i = [0 : num_bolts - 1]) {
            rotate([0, 0, i * (360 / num_bolts)])
                translate([pcd / 2, 0, -1])
                    cylinder(d = bolt_hole_dia, h = losflansch_thick + 2, center = false);
        }
    }
}

/**
 * 9. Main PVC-U Pressure Pipe Body
 * da = 140 mm, di = 129.2 mm, Cut Length = 160 mm
 */
module part_pvc_pipe() {
    color(color_pvcu)
    difference() {
        cylinder(d = pipe_od, h = pipe_cut_length, center = false);
        translate([0, 0, -1])
            cylinder(d = pipe_id, h = pipe_cut_length + 2, center = false);
    }
}

/**
 * 10. PVC-U Klebekappe 140 mm (MCM 0110923)
 * Heavy-duty rear closure cap with M16 penetration hole
 */
module part_pvc_klebekappe() {
    color(color_pvcu)
    difference() {
        union() {
            // Main cylindrical socket sleeve (OD 154 mm, depth 76 mm)
            cylinder(d = cap_socket_od, h = cap_socket_depth, center = false);

            // Heavy-duty rear domed base wall (10 mm solid end)
            translate([0, 0, cap_socket_depth])
                cylinder(d = cap_socket_od, h = cap_axial_ext, center = false);
        }

        // Internal socket receiving the rear 76 mm of the PVC pipe
        translate([0, 0, -1])
            cylinder(d = pipe_od, h = cap_socket_depth + 1, center = false);

        // Centered M16 penetration hole (dia 16.5 mm) for cable gland
        translate([0, 0, cap_socket_depth - 1])
            cylinder(d = 16.5, h = cap_axial_ext + 2, center = false);
    }
}

/**
 * 11. Dahua Turret Camera Mockup (IPC-HDW5842TM-ASE-S3)
 * Realistic two-stage geometry:
 *   - Front Eyeball Sphere: Φ 95 mm core with flat optical face (Z = 0 to 65 mm)
 *   - Rear Mounting Collar: Φ 121.9 mm base ring (Z = 65 to 99 mm)
 */
module part_camera_mockup() {
    rotate([0, 180, 0]) { // Orient lens facing forward (+Z)
        // White turret housing
        color(color_camera) {
            difference() {
                union() {
                    // 1. Spherical eyeball core (Φ 95 mm, leaves 17 mm clearance underneath)
                    translate([0, 0, 47.5])
                        sphere(d = 95.0);

                    // 2. Rear mounting base collar (Φ 121.9 mm, seated in back half)
                    translate([0, 0, 64.0])
                        cylinder(d = camera_od, h = 35.0, center = false);
                }

                // Front flat optical face chamfer (at Z = 0)
                translate([0, 0, -10])
                    cylinder(d = 68, h = 12, center = false);

                // Cut off excess rear beyond camera_len
                translate([0, 0, camera_len])
                    cylinder(d = camera_od + 10, h = 40, center = false);
            }
        }

        // Dark optical lens port & IR ring (front face)
        color(color_lens) {
            translate([0, 0, 2])
                cylinder(d = 62, h = 3, center = false);
            // 2.8 mm objective lens core
            translate([0, 0, 3.5])
                cylinder(d = 20, h = 2, center = false);
            translate([0, 0, 4.5])
                sphere(d = 14);
        }

        // Factory pigtail cable stub exiting rear base
        color([0.2, 0.2, 0.2, 1.0]) {
            translate([0, 10, camera_len])
                cylinder(d = 6.0, h = 25, center = false);
        }
    }
}

/**
 * 12. M16 Cable Gland & Internal Locknut Mockup
 */
module part_cable_gland() {
    color([0.15, 0.15, 0.16, 1.0]) {
        // Hex body
        cylinder(r = 22 / sqrt(3), h = 14, $fn = 6, center = false);
        // Compression dome nut
        translate([0, 0, 14])
            cylinder(d1 = 20, d2 = 14, h = 12, center = false);
        // Exiting Ethernet Cable (dia 6.2 mm)
        cylinder(d = 6.2, h = 50, center = false);
        // Thread passing through end wall
        translate([0, 0, -12])
            cylinder(d = 16, h = 12, center = false);
        // Internal nylon locknut
        translate([0, 0, -16])
            cylinder(r = 22 / sqrt(3), h = 5, $fn = 6, center = false);
    }
}

/**
 * 13. Internal Trim Ballast (Adhesive Coated Strips) & Silica Gel Desiccant
 */
module part_internal_accessories() {
    // ----------------------------------------------------
    // ADHESIVE BALANCE WEIGHT STRIPS (200–240g in 5g segments)
    // Sits directly under the front eyeball (Z = 12 to 62 mm)
    // ----------------------------------------------------
    color(color_ballast) {
        // Two side-by-side rows of 19 mm wide segmented strips, stacked 2-3 layers high
        for (row = [-11, 11]) {
            translate([row - 9.5, -(pipe_id/2 - 2.5), 14]) {
                difference() {
                    cube([19.0, 9.5, 46.0]);
                    // Individual 5g segment grooves
                    for (sz = [11.5, 23.0, 34.5]) {
                        translate([-1, 8.0, sz - 0.5])
                            cube([21.0, 2.0, 1.0]);
                    }
                }
            }
        }
    }

    // ----------------------------------------------------
    // 20g SILICA GEL DESICCANT POUCH
    // Sits in lower rear service cavity tray behind camera (Z = 104 to 144 mm)
    // ----------------------------------------------------
    color(color_desiccant) {
        translate([-21, -(pipe_id/2 - 8.0), 105])
            cube([42, 16, 38]);
    }
}

/* ============================================================================
   MASTER ASSEMBLY & EXPLODED VIEW COORDINATION
   ============================================================================ */

module full_housing_assembly() {
    // Coordinate Datum Reference:
    // Z = 0 is the front planar face of the PMMA Optical Disc.
    // Negative Z travels toward the rear of the housing.

    // ------------------------------------------------------------------------
    // Group 1: Fastener Heads, Steel Washers, & Front EPDM Buffers
    // ------------------------------------------------------------------------
    if (show_fasteners) {
        translate([0, 0, explode_distance * 6]) {
            // Front protective washers (EPDM + V4A) resting on PMMA front face
            translate([0, 0, 0])
                part_front_washers();

            // M16 Hex Bolt Heads
            translate([0, 0, 4.5])
                part_hex_bolts();
        }
    }

    // ------------------------------------------------------------------------
    // Group 2: PMMA Optical Disc Window (Z = 0 to -8 mm)
    // ------------------------------------------------------------------------
    if (show_flange_stack) {
        translate([0, 0, explode_distance * 5]) {
            translate([0, 0, -pmma_thick])
                part_pmma_window();
        }
    }

    // ------------------------------------------------------------------------
    // Group 3: Primary Gasket & Outer Rear Buffer Washers (Z = -8 to -11 mm)
    // ------------------------------------------------------------------------
    if (show_flange_stack) {
        translate([0, 0, explode_distance * 4]) {
            // Primary IBC Gasket sealing against Bundbuchse face
            translate([0, 0, -pmma_thick - gasket_thick])
                part_primary_gasket();

            // Outer D-profile buffer washers backing the spacer ring
            translate([0, 0, -pmma_thick - buffer_washer_th])
                part_rear_buffer_washers();
        }
    }

    // ------------------------------------------------------------------------
    // Group 4: 3D-Printed Spacer Ring (Z = -11 to -28 mm)
    // ------------------------------------------------------------------------
    if (show_flange_stack) {
        translate([0, 0, explode_distance * 3]) {
            color(color_petg_ring)
            translate([0, 0, -pmma_thick - buffer_washer_th - 17.0])
                flange_backing_spacer_ring();
        }
    }

    // ------------------------------------------------------------------------
    // Group 5: PVC Bundbuchse (Collar at Z = -11 to -29 mm, Socket to -105 mm)
    // ------------------------------------------------------------------------
    if (show_pvc_hull) {
        translate([0, 0, explode_distance * 2]) {
            translate([0, 0, -pmma_thick - gasket_thick - collar_height])
                part_pvc_bundbuchse();
        }
    }

    // ------------------------------------------------------------------------
    // Group 6: PVC Losflansch DN 125 Backing Ring (Z = -29 to -53 mm)
    // ------------------------------------------------------------------------
    if (show_flange_stack) {
        translate([0, 0, explode_distance * 1]) {
            translate([0, 0, -pmma_thick - gasket_thick - collar_height - losflansch_thick])
                part_pvc_losflansch();
        }
    }

    // ------------------------------------------------------------------------
    // Group 7: Rear Fasteners (V4A Washers & M16 Locknuts at Z = -53 mm)
    // ------------------------------------------------------------------------
    if (show_fasteners) {
        translate([0, 0, -explode_distance * 0.5]) {
            translate([0, 0, -pmma_thick - gasket_thick - collar_height - losflansch_thick])
                part_rear_nuts_and_washers();
        }
    }

    // ------------------------------------------------------------------------
    // Group 8: Main PVC Pressure Pipe (Z = -29 to -189 mm)
    // ------------------------------------------------------------------------
    if (show_pvc_hull) {
        translate([0, 0, 0]) { // Pipe stays at datum 0
            translate([0, 0, -pmma_thick - gasket_thick - collar_height - pipe_cut_length])
                part_pvc_pipe();
        }
    }

    // ------------------------------------------------------------------------
    // Group 9: Internal Camera Retention Cradle & Trim Ballast
    // ------------------------------------------------------------------------
    if (show_cradle_and_ballast) {
        translate([0, 0, explode_distance * 0.8]) {
            // Position cradle inside pipe, 2.5 mm behind the PMMA disc
            color(color_petg_crad)
            translate([0, 0, -pmma_thick - 2.5])
                rotate([0, 180, 0])
                    camera_retention_cradle();

            // Adhesive balance strips and rear desiccant pouch
            translate([0, 0, -pmma_thick - 2.5])
                rotate([0, 180, 0])
                    part_internal_accessories();
        }
    }

    // ------------------------------------------------------------------------
    // Group 10: Dahua Turret Camera Envelope
    // ------------------------------------------------------------------------
    if (show_camera) {
        translate([0, 0, explode_distance * 1.5]) {
            // Lens front face is set back 2.5 mm behind PMMA inner face
            translate([0, 0, -pmma_thick - 2.5])
                part_camera_mockup();
        }
    }

    // ------------------------------------------------------------------------
    // Group 11: Rear PVC Klebekappe (Socket from -113 to -189, Cap to -205 mm)
    // ------------------------------------------------------------------------
    if (show_pvc_hull) {
        translate([0, 0, -explode_distance * 2]) {
            // Sits over the rear 76 mm of the pipe (pipe ends at Z = -189 mm)
            translate([0, 0, -pmma_thick - gasket_thick - collar_height - pipe_cut_length + cap_socket_depth])
                rotate([180, 0, 0])
                    part_pvc_klebekappe();
        }
    }

    // ------------------------------------------------------------------------
    // Group 12: Rear M16 Cable Gland & Nut
    // ------------------------------------------------------------------------
    if (show_cable_gland) {
        translate([0, 0, -explode_distance * 4]) {
            // Mounted through rear cap penetration at Z = -205 mm
            translate([0, 0, -pmma_thick - gasket_thick - collar_height - pipe_cut_length - cap_axial_ext])
                rotate([180, 0, 0])
                    part_cable_gland();
        }
    }
}

/* ============================================================================
   TOP-LEVEL RENDER WITH CUTAWAY OPTION
   ============================================================================ */

if (show_cutaway) {
    difference() {
        full_housing_assembly();
        // Cut away the front-right quadrant (+X, +Y) to display the cross-section
        translate([0, 0, -300])
            cube([300, 300, 600]);
    }
} else {
    full_housing_assembly();
}
