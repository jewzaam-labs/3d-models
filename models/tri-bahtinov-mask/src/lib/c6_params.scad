// C6 mount and pattern parameters, shared by c6.scad, fittest_c6.scad and clearance_view.scad.
// Measured on the telescope: secondary housing OD 57.0 (sleeve bore 57.5), housing face 15 mm above the corrector,
// dew ring 4 mm tall with cables/clips 19 mm above the ring (plate underside must be >= 23 mm above the corrector),
// face hardware (Bob's knobs) inside a 46 mm circle.
// Plate underside = 15 + sleeve_h = 25 mm above the corrector, so there are no ribs under the plate (rib_h 0).
// The 2 mm wide shelf (r 26.75 to 28.75) rests on the housing face. Barrel below the plate = sleeve_h + skirt_d = 16 mm.
F = 1500; aperture = 150; obstr = 57.5; seat_in_r = 26.75; skirt_wall = 2.4; skirt_d = 6; sleeve_h = 10; rib_h = 0; round_slits = false;   // square slit ends pass more light
out_w = 3; in_w = 3;   // narrow solid rings: slits run from r 31.75 (just outside the sleeve) to r 72; the 1, 2, 3 sector pits sit in the 6 mm outer band
outer_shift = 7; pit_r = 1.5;   // outer slit grid shifted so no narrow slit sits beside the sector stems; smaller pits
