// SV225 riser: raises a Svbony SV225 alt-az mount head above its SV225T tripod.
// One solid cylinder with a straight hex bore. The 3/8-16 threaded rod clamps mount to tripod through it.
// Oriented for printing: the mount face is on the bed (z = 0), the bore opens upward.
//
// Parameters (mm):
//   od     outer diameter; matches the measured mount base (77.85). Prints ~0.05 under.
//   h      overall height
//   af     hex bore across flats; coupler nut is 14.1 across flats, 28.5 long
//   web    thickness of the centring web at the mount face
//   rod    hole in the web; the rod's thread cuts it (or ream it)
od = 77.9;
h = 240;
af = 14.5;
web = 1;
rod = 10;

difference() {
    cylinder(d = od, h = h, $fn = 240);
    // $fn = 6 puts a vertex on +x; circumscribed diameter = af / cos(30)
    translate([0, 0, web]) cylinder(d = af / cos(30), h = h, $fn = 6);
    translate([0, 0, -1]) cylinder(d = rod, h = web + 2, $fn = 96);
}
