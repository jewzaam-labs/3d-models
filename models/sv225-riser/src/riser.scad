// SV225 riser: raises a Svbony SV225 alt-az mount head above its SV225T tripod.
// One solid cylinder. A rod-sized hole runs from the mount face to a long taper that opens into a hex
// pocket for the coupler nut on the tripod stud. The 3/8-16 threaded rod clamps mount to tripod
// through all of it.
// Oriented for printing: the mount face is on the bed (z = 0); the pocket opens at the top, so the
// wall steps outward as the print rises and nothing needs supports.
//
// Parameters (mm):
//   od      outer diameter; matches the measured mount base (77.85). Prints ~0.05 under.
//   h       overall height
//   rod     rod hole diameter; the rod's thread cuts it
//   af      hex pocket across flats; the coupler nut is 14.1 across flats
//   pocket  full-width hex depth; about twice the coupler nut length (29.6) so nothing can collide
//   angle   taper angle from the axis, degrees; a gradual taper spreads load better than a step.
//           The loft length is derived: (hex corner radius - rod radius) / tan(angle)
od = 77.9;
h = 228.6; // 9 in; the spacer adds 3 in for 12 in (X1C build height is 256 mm)
rod = 10;
af = 14.5;
pocket = 60;
angle = 10;

hex_d = af / cos(30); // $fn = 6 puts a vertex on +x; circumscribed diameter = af / cos(30)
taper = (hex_d - rod) / 2 / tan(angle);

difference() {
    cylinder(d = od, h = h, $fn = 240);
    translate([0, 0, -1]) cylinder(d = rod, h = h + 2, $fn = 96);
    translate([0, 0, h - pocket]) cylinder(d = hex_d, h = pocket + 1, $fn = 6);
    // circle-to-hex loft; hull of two thin convex slices
    translate([0, 0, h - pocket - taper]) hull() {
        cylinder(d = rod, h = 0.01, $fn = 96);
        translate([0, 0, taper]) cylinder(d = hex_d, h = 0.02, $fn = 6);
    }
}
