/**
 * ============================================================================
 * DIY Underwater Camera Housing - Camera Retention Cradle
 * Target Camera: Dahua IPC-HDW5842TM-ASE-S3 (Intact Turret Assembly)
 * Target Pipe: Metric PVC-U da=140 mm, PN10 (di=129.2 mm)
 * ============================================================================
 *
 * MATERIAL & PRINT RECOMMENDATIONS:
 * ---------------------------------
 * Recommended Filaments:
 *   1. PETG (Polyethylene Terephthalate Glycol) - Excellent chlorine resistance,
 *      hydrophobic, zero water absorption, ductile under impact.
 *   2. ASA (Acrylonitrile Styrene Acrylate) - High UV & chemical stability.
 *   3. PA12 (SLS Nylon) - High-end online print service option (Craftcloud/Treatstock).
 *
 * Slicer Settings for FDM (PETG/ASA):
 *   - Layer Height: 0.20 mm
 *   - Perimeters / Wall Loops: 4 (minimum 1.6 mm solid shell for structural rigidity)
 *   - Top / Bottom Solid Layers: 5
 *   - Infill Density: 35% (Gyroid or Cubic pattern for isotropic strength)
 *   - Print Temperature: 240-245 °C (PETG) for maximum inter-layer bonding
 *   - Cooling Fan: 20-30% (keep low to prevent layer delamination)
 * ============================================================================
 */

$fn = 120; // High circular resolution for smooth sliding fits

/* [Pipe & Housing Parameters] */
pipe_inner_diameter = 129.2;  // Metric PVC-U 140 mm PN10 inner diameter (mm)
sliding_clearance   = 1.0;    // Radial clearance for smooth insertion/removal (mm)

/* [Camera Envelope Parameters] */
camera_diameter     = 122.0;  // Dahua turret outer diameter (measured envelope ~121.9 mm)
camera_body_depth   = 99.0;   // Axial depth of camera turret body (mm)
lens_setback_from_window = 2.5; // Clearance between front window and lens (mm)

/* [Cradle Geometry] */
cradle_length       = 145.0;  // Total longitudinal length of cradle sleeve (mm)
wall_thickness      = 2.8;    // Nominal structural wall thickness (mm)
front_retaining_lip = 2.5;    // Radial lip preventing camera from moving forward (mm)

/* [Accessory Compartments] */
ballast_pocket_width   = 48.0;   // Width of lower adhesive ballast pocket under eyeball (mm)
ballast_pocket_depth   = 50.0;   // Length of ballast pocket (Z = 12 to 62 mm) (mm)
ballast_pocket_height  = 12.0;   // Depth of pocket accommodating stacked adhesive strips (mm)

desiccant_tray_width   = 44.0;   // Width of rear silica gel tray behind camera (mm)
desiccant_tray_depth   = 40.0;   // Length of rear desiccant tray (mm)
desiccant_tray_height  = 20.0;   // Height of rear desiccant tray (mm)

cable_slot_width    = 28.0;   // Width of rear cable guide slot for RJ45 coupling (mm)

/* [Anti-Rotation Keying] */
indexing_tab_width  = 6.0;    // Circumferential width of 12 o'clock anti-rotation tab (mm)
indexing_tab_height = 2.5;    // Radial protrusion into Bundbuchse collar notch (mm)
indexing_tab_length = 6.0;    // Axial length of tab along front rim (mm)

/* ============================================================================
   MAIN ASSEMBLY MODULE
   ============================================================================ */

module camera_retention_cradle() {
    cradle_od = pipe_inner_diameter - sliding_clearance; // ~128.2 mm

    difference() {
        // ----------------------------------------------------
        // 1. OUTER SOLID CYLINDRICAL SLEEVE
        // ----------------------------------------------------
        cylinder(d = cradle_od, h = cradle_length, center = false);

        // ----------------------------------------------------
        // 2. MAIN CAMERA TURRET CAVITY
        // ----------------------------------------------------
        // Leaves a front stop lip of (front_retaining_lip) mm
        translate([0, 0, lens_setback_from_window])
            cylinder(d = camera_diameter, h = cradle_length + 10, center = false);

        // Front optical clear aperture through retaining lip
        translate([0, 0, -1])
            cylinder(d = camera_diameter - (front_retaining_lip * 2), h = lens_setback_from_window + 2, center = false);

        // ----------------------------------------------------
        // 3. LOWER COMPARTMENT: ADHESIVE BALLAST WEIGHT POCKET
        // ----------------------------------------------------
        // Located directly under the front eyeball (Z = 12 to 62 mm), capitalizing
        // on the generous 17 mm radial clearance below the Φ 95 mm sphere.
        // Accommodates 200–240g of standard stacked 5g adhesive balance strips.
        translate([-ballast_pocket_width/2, -(cradle_od/2 - 1.5), 12])
            cube([ballast_pocket_width, ballast_pocket_height, ballast_pocket_depth]);

        // ----------------------------------------------------
        // 4. REAR SERVICE TRAY: SILICA GEL DESICCANT POUCH (20g)
        // ----------------------------------------------------
        // Located in the lower rear service cavity behind the camera base (Z = 103 to 143 mm),
        // completely physically separated from the camera envelope and optical path.
        translate([-desiccant_tray_width/2, -(cradle_od/2 - 6), camera_body_depth + 4])
            cube([desiccant_tray_width, desiccant_tray_height, desiccant_tray_depth]);

        // ----------------------------------------------------
        // 5. REAR CABLE & PIGTAIL PASS-THROUGH CHANNELS
        // ----------------------------------------------------
        // Axial slot for RJ45 coupling and pigtail loop
        translate([-cable_slot_width/2, 0, camera_body_depth])
            cube([cable_slot_width, (cradle_od/2) + 2, cradle_length - camera_body_depth + 1]);

        // ----------------------------------------------------
        // 6. THERMAL CONVECTION & WEIGHT-SAVING CUTOUTS
        // ----------------------------------------------------
        // Side ventilation windows allowing heat dissipation to PVC pipe wall
        for (a = [25, 150, 210, 330]) {
            rotate([0, 0, a])
                translate([camera_diameter/2 - 2, -15, 35])
                    cube([15, 30, 60]);
        }

        // Finger extraction notches at front (3 o'clock and 9 o'clock / left and right)
        // Rotated from top/bottom to left/right to ensure 12 o'clock anti-rotation tab is rigidly supported
        translate([camera_diameter/2 - 8, -12, -1])
            cube([16, 24, 25]);
        translate([-(camera_diameter/2 + 8), -12, -1])
            cube([16, 24, 25]);
    }

    // ----------------------------------------------------
    // INTERNAL ALIGNMENT RIBS (Gentle friction guide)
    // ----------------------------------------------------
    for (ang = [60, 120, 240, 300]) {
        rotate([0, 0, ang])
            translate([(camera_diameter/2) - 0.8, -2.5, lens_setback_from_window + 10])
                cube([1.2, 5.0, 70.0]);
    }

    // ----------------------------------------------------
    // 7. ANTI-ROTATION INDEXING TAB (12 o'clock / Top Dead Center)
    // ----------------------------------------------------
    // Protrudes radially into the matching notch filed in the front Bundbuchse collar.
    // Anchored 1.5 mm into the solid outer sleeve wall for monolithic structural integrity.
    translate([-indexing_tab_width/2, (cradle_od/2) - 1.5, 0])
        cube([indexing_tab_width, indexing_tab_height + 1.5, indexing_tab_length]);
}

// Render the cradle
camera_retention_cradle();
