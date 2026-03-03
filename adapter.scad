// Handlebar adapter / clamp
// All dimensions in millimeters (mm).
//
// Parameters:
// - external_diameter: outer diameter of the clamp
// - internal_diameter: handlebar (inner) diameter
// - width: clamp width along the handlebar axis
// - cut_width: slit width
// - cut_both_sides: whether to cut slits on both sides (true/false)

module handlebar_adapter(
    external_diameter = 31.8,
    internal_diameter = 25.4,
    width = 10,
    cut_width = 3,
    cut_both_sides = true,
    segments = 64  // number of segments to smooth the cylinder
) {
    // Basic conceptual check: internal_diameter should be smaller than external_diameter.
    // This is not enforced in code, but worth keeping in mind.

    difference() {
        // Base ring – outer cylinder minus inner cylinder
        // Z axis is the handlebar axis; model is centered at (0,0,0).
        difference() {
            cylinder(d = external_diameter, h = width, center = true, $fn = segments);
            // Slightly larger height to avoid difference artifacts
            cylinder(d = internal_diameter, h = width + 0.2, center = true, $fn = segments);
        }

        // Slits
        // Longitudinal slit made by subtracting a rectangular prism (cube),
        // where cut_width controls the slit width and the length is long
        // enough to cut through the whole ring.

        // Single slit – on one side
        if (!cut_both_sides) {
            translate([0, external_diameter / 2, 0])
                cube([cut_width, external_diameter, width + 1], center = true);
        }

        // Two slits – on opposite sides of the ring
        if (cut_both_sides) {
            for (side = [-1, 1]) {
                translate([0, side * external_diameter / 2, 0])
                    cube([cut_width, external_diameter, width + 1], center = true);
                
            }
        }
    }
}

// Preview of default adapter:
handlebar_adapter();

