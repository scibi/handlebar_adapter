# Handlebar adapter in OpenSCAD

This project contains a simple, parametric model of a handlebar adapter / clamp for non-standard
handlebar sizes, created in OpenSCAD.

The model is a ring (clamp) with a longitudinal slit that can be adjusted to different handlebar
diameters and clamp widths. The slit includes simple interlocking guiding features.

## Main file

- `adapter.scad` – contains the module:

```scad
handlebar_adapter(
    external_diameter = 31.8,
    internal_diameter = 25.4,
    width = 10,
    cut_width = 3,
    cut_both_sides = false,
    guide_diameter = 5,
    guide_part = 0.5
);
```

At the end of the file the module is called with default values, so you can see the model
immediately after opening it in OpenSCAD.

## Module parameters

All dimensions are in millimeters (mm).

- **`external_diameter`** - outer diameter of the clamp (default `31.8`).
- **`internal_diameter`** - handlebar / inner diameter (default `25.4`).
- **`width`** - clamp width along the handlebar axis, i.e. cylinder height (default `10`).
- **`cut_width`** - slit width (default `3` in the example above).
- **`cut_both_sides`** - whether to cut slits on both sides of the clamp (`false` – single slit,
  `true` - two slits on opposite sides; default `false`).
- **`guide_diameter`** - diameter of cylindrical guiding features in the slit (default `5`).
- **`guide_part`** - fraction of the guide kept for the male part (0–1), controls how much of the
  cylindrical guide protrudes (default `0.5`).
- **`segments`** - (optional) internal parameter controlling cylinder smoothness (number of
  segments, default `64`).

Recommendation: `internal_diameter` should be smaller than `external_diameter`, otherwise the ring
will not have a meaningful wall thickness.

## Usage examples

Default adapter:

```scad
handlebar_adapter();
```

Adapter for a thicker handlebar, wider clamp, slits on both sides:

```scad
handlebar_adapter(
    external_diameter = 35,
    internal_diameter = 31.8,
    width = 15,
    cut_width = 3,
    cut_both_sides = true,
    guide_diameter = 5,
    guide_part = 0.7
);
```

## Exporting to STL

1. Open `adapter.scad` in OpenSCAD.
2. Adjust `handlebar_adapter` parameters as needed.
3. Use **Design → Render (F6)** to render the model.
4. Then go to **File → Export → Export as STL...** to save an STL file for 3D printing.
