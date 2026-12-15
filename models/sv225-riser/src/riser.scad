// SV225 riser: raises a Svbony SV225 alt-az mount head above its SV225T tripod.
// One solid cylinder. A rod-sized hole runs from the mount face down to a hex pocket that holds the
// coupler nut on the tripod stud. The 3/8-16 threaded rod clamps mount to tripod through both.
// Oriented for printing: the mount face is on the bed (z = 0); the pocket opens at the top, so it
// needs no supports (the wall steps outward as the print rises).
//
// Parameters (mm):
//   od      outer diameter; matches the measured mount base (77.85). Prints ~0.05 under.
//   h       overall height
//   rod     rod hole diameter; the rod's thread cuts it
//   af      hex pocket across flats; the coupler nut is 14.1 across flats
//   pocket  pocket depth; about twice the coupler nut length (29.6) so nothing can collide
od = 77.9;
h = 240;
rod = 10;
af = 14.5;
pocket = 60;

difference() {
    cylinder(d = od, h = h, $fn = 240);
    translate([0, 0, -1]) cylinder(d = rod, h = h + 2, $fn = 96);
    // $fn = 6 puts a vertex on +x; circumscribed diameter = af / cos(30)
    translate([0, 0, h - pocket]) cylinder(d = af / cos(30), h = pocket + 1, $fn = 6);
}
