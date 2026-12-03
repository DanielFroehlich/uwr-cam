/**
 * ============================================================================
 * DIY Underwater Camera Housing - Flange Backing Spacer Ring
 * Flange Standard: DN 125 (DIN EN ISO 1452 / DIN EN 1092-1, PN10)
 * Target Pipe: Metric PVC-U da = 140 mm
 * Function: Rigid axial support ring backing the front PMMA disc over the
 *           Losflansch DN 125 collar step, providing uniform solid clamping
 *           compression without bending moments.
 * ============================================================================
 */

$fn = 180; // High circular resolution for clean arcs and bolt holes

/* [Spacer Ring Geometry] */
outer_diameter      = 250.0;  // Matches Losflansch DN 125 & PMMA disc OD (mm)
inner_diameter      = 194.0;  // Clears Bundbuchse collar (188 mm) and gasket (192 mm) (mm)
ring_thickness      = 17.0;   // Axial height matching collar step minus buffer gasket (mm)

/* [Fastener Pattern] */
pcd_diameter        = 210.0;  // Pitch Circle Diameter matching Losflansch DN 125 PN10 (mm)
bolt_hole_diameter  = 18.0;   // Clearance hole for M16 bolts (ISO 273 medium) (mm)
num_bolts           = 8;      // Standard 8-bolt flange pattern

/* ============================================================================
   MAIN ASSEMBLY MODULE
   ============================================================================ */

module flange_backing_spacer_ring() {
    difference() {
        // 1. SOLID ANNULAR RING
        cylinder(d = outer_diameter, h = ring_thickness, center = false);

        // 2. INNER BORE (Clears Bundbuchse collar and primary gasket)
        translate([0, 0, -1])
            cylinder(d = inner_diameter, h = ring_thickness + 2, center = false);

        // 3. 8× M16 CLEARANCE BOLT HOLES ON PCD 210 mm
        for (i = [0 : num_bolts - 1]) {
            rotate([0, 0, i * (360 / num_bolts)])
                translate([pcd_diameter / 2, 0, -1])
                    cylinder(d = bolt_hole_diameter, h = ring_thickness + 2, center = false);
        }
    }
}

// Render the spacer ring
flange_backing_spacer_ring();
