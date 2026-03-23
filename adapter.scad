// Handlebar adapter / clamp
// All dimensions in millimeters (mm).
//
// Parameters (main module):
// - external_diameter: outer diameter of the clamp
// - internal_diameter: handlebar (inner) diameter
// - width: clamp width along the handlebar axis
// - cut_width: slit width
// - cut_both_sides: whether to cut slits on both sides (true/false)
// - guide_diameter: diameter of cylindrical guiding features in the slit
// - guide_part: fraction of the guide kept for the male part (0–1)
// - segments: number of segments used to smooth cylinders

// Helper module: cylindrical guide profile (used for both male and female parts of the slit)
module guide_tool(
    guide_diameter,
    guide_length,
    guide_part = 0.5,
    segments
) {
    rotate([90, 0, 0])
        translate([(1 - guide_part) * guide_diameter / 2, 0, 0])
            difference() {
                cylinder(
                    d = guide_diameter,
                    h = guide_length,
                    center = true,
                    $fn = segments
                );

                translate([(guide_part + 0.1) * guide_diameter / 2, 0, 0])
                    cube(
                        [guide_diameter, guide_diameter + 1, guide_length + 1],
                        center = true
                    );
            }
}

// Tool module: geometry used to cut a slit and its matching guiding features
// (male and female parts encoded in the removed volume).
module slit_tool(
    external_diameter,
    width,
    cut_width,
    guide_diameter,
    guide_part = 0.7,
    segments
) {
    half_slit = cut_width / 2;

    
        // Rectangular slit with a subtracted male part of the guide
        difference() {
            union() {
            cube([cut_width, external_diameter, width + 1], center = true);
        // Female groove: guide volume on the -X side
        translate([-half_slit, 0, 0])
            guide_tool(
                guide_diameter = guide_diameter,
                guide_length = external_diameter,
                guide_part = guide_part,
                segments = segments
            );
    }
            translate([half_slit, 0, 0])
                guide_tool(
                    guide_diameter = guide_diameter,
                    guide_length = external_diameter + 1,
                    guide_part = guide_part,
                    segments = segments
                );
        }


}

module handlebar_adapter(
    external_diameter = 31.5,
    internal_diameter = 22.4,
    width = 15,
    cut_width = 2,
    cut_both_sides = false,
    guide_diameter = 8,
    guide_part = 0.5,
    segments = 128  // number of segments to smooth the cylinder
) {
    // Basic conceptual check: internal_diameter should be smaller than external_diameter.
    // This is not enforced in code, but worth keeping in mind.

    // Final shape:
    // Base ring with one or two rectangular slits (depending on `cut_both_sides`)
    // and integrated guiding features subtracted.
    // If both sides are enabled, we keep the tool centered (offset 0) and let
    // `slit_tool` cover both. If only one side is needed, we shift the tool
    // outwards so that it cuts only the top part of the ring.

    slit_offset = cut_both_sides ? 0 : external_diameter / 2;

    union() {
        // Base ring with subtracted slits and guiding grooves
        difference() {
            // Base ring – outer cylinder minus inner cylinder
            // Z axis is the handlebar axis; model is centered at (0,0,0).
            difference() {
                cylinder(
                    d = external_diameter,
                    h = width,
                    center = true,
                    $fn = segments
                );
                // Slightly larger height to avoid difference artifacts
                cylinder(
                    d = internal_diameter,
                    h = width + 0.2,
                    center = true,
                    $fn = segments
                );
            }

            // Slit tool – either centered (two sides) or shifted (one side)
            translate([0, slit_offset, 0])
                slit_tool(
                    external_diameter = external_diameter,
                    width = width,
                    cut_width = cut_width,
                    guide_diameter = guide_diameter,
                    guide_part = guide_part,
                    segments = segments
                );
        }
    }
}

// Preview of default adapter:
handlebar_adapter();

