// Celestron C6 plain Bahtinov mask. Aperture 150 mm, F 1500 mm.
// Measured on the telescope: secondary housing OD 57.0 (sleeve ID 57.5), housing face 15 mm above the corrector,
// dew ring 4 mm tall with cables/obstructions 19 mm above the ring (plate underside must be >= 23 mm above the corrector),
// face hardware (Bob's knobs) inside a 46 mm circle.
// Plate underside = 15 + sleeve_h = 25 mm above the corrector. Shelf on the housing face is 2 mm wide (r 26.75 to 28.75).
// Barrel below the plate = sleeve_h + skirt_d = 16 mm, so the sleeve ends 9 mm above the corrector.
include <lib/bahtinov.scad>
part_mask();
