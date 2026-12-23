// Tri-Bahtinov mask generator for Celestron SCTs, floating "top hat" design. Defaults are the C9.25 EdgeHD (f/10, 235 mm, F = 2350 mm).
// Not rendered by itself: the top-level files in src/ include this file and override the parameters below.
// Pattern math: Satoru Takagi's Tri-Bahtinov generator (port of C.Y. Tan's generate.py), GPL-3:
//   https://satakagi.github.io/tribahtinovWebApps/Tri-Bahtinov_symmetric.html
// Reference mask dimensions: https://www.printables.com/model/731680 (91 mm secondary obstruction, 235 mm aperture).
//
// PRINT ORIENTATION: as modelled. The sky face of the plate is on the bed (z=0), the sleeve points up.
// No supports needed. The sleeve end (top, when printing) is what sits on the secondary housing.
//
// HEIGHTS (measured by the owner / Celestron manual): secondary housing face is 17 mm above the corrector;
// dew-ring cable clips are 8.75 mm tall (sit on the ring, ring ~ few mm) -> clip tops are roughly 12-13 mm above the corrector.
// Plate underside = 17 + sleeve_h above the corrector; ribs hang rib_h below the plate. Keep plate_clear well above the clips and wires.

$fn = 120;
pit_r = 2;           // radius of the 1, 2, 3 sector pits on the sky face, mm
outer_shift = 0;     // shifts the outer-ring slit grid along the slit normal (mm), mirrored about each radial stem; changes which slit sits beside the stem
round_slits = true;  // false: square slit ends (more light)
test_part = false;   // true: sleeve + one plain full-radius strip of plate (no ribs, no markers, rim arc) to swing around the telescope and check clearances

// ---- optics ----
F        = 2350;      // focal length, mm
BF       = 150;       // Bahtinov factor (calculator default, "150")
aperture = 235;       // clear aperture, mm
obstr    = 91;        // secondary obstruction / housing OD, mm (from the reference design)
angle    = 10;        // tilt of the side slot groups, degrees

// ---- mask layout (calculator defaults for supports) ----
out_w = 8;            // solid outer support ring width inside the aperture, mm
in_w  = 6;            // solid inner support ring width outside the obstruction, mm
rim   = 3;            // extra plate beyond the aperture edge, mm
t     = 2.4;          // plate thickness (floating plate: thicker than the 1.8 of the reference)

// ---- mount ----
sleeve_h   = 5;       // distance plate underside -> secondary face seat (plate underside = 17 + this above the corrector)
rib_h      = 3;       // support ribs hang this far below the plate underside
rib_w      = 2;       // rib thickness (must stay well inside the 7.8 mm stems so no slit is blocked)
seat_in_r  = 43;      // opening radius; seat ring spans seat_in_r .. housing_r (rests on the housing face)
housing_r  = obstr/2; // 45.5
skirt_cl   = 0;       // radial clearance around the housing: 0 = same 45.5 mm radius as the reference model, which fit when printed
skirt_wall = 2.5;     // skirt wall thickness
skirt_d    = 10;      // skirt depth below the seat; housing stands 17 mm proud of the corrector, so 10 leaves 7 mm
sleeve_wall_out = housing_r + skirt_cl + skirt_wall;   // outer radius of the sleeve tube

// ---- derived pattern values ----
p      = F/BF;        // slit + stem period
w      = p/2;         // slit width (stem:slit = 1:1, calculator default)
stem   = p - w;
out_br = aperture/2;  // outer boundary radius
in_br  = obstr/2;     // inner boundary radius
out_r  = out_br - out_w;
in_r   = in_br + in_w;
mid_r  = (out_r + in_r)/2;
R_big  = 400;
r_ext  = out_br + rim;

// half-plane y' >= h in a frame rotated by a
module half(a, h) rotate(a) translate([-R_big, h]) square([2*R_big, R_big]);
// wedge from angle a0 to a1 (span < 180), boundaries widened into stems of width `stem`
module wedge(a0, a1) intersection() { half(a0, stem/2); half(a1 + 180, stem/2); }
module ring(r0, r1) difference() { circle(r1); circle(r0); }
// parallel slits tilted by phi, centres at c + k*p
module slits(phi, c) rotate(phi) for (k = [-ceil(R_big/p) : ceil(R_big/p)])
    translate([-R_big, c + k*p - w/2]) square([2*R_big, w]);
function md(a, m) = a - m*floor(a/m);   // positive modulo

module rounded(r) offset(r = r) offset(delta = -r) children();   // round every convex corner

module sector_slots(g) rotate(g) {
    // inner ring: one 120 deg wedge, horizontal slits
    intersection() { ring(in_r, mid_r - stem/2); wedge(120, 240); slits(0, 0); }
    // outer ring: two 60 deg wedges, slits tilted +-angle
    intersection() { ring(mid_r + stem/2, out_r); wedge(0, 60);   slits(angle,  md(out_r + stem + w/2 + outer_shift, p)); }
    intersection() { ring(mid_r + stem/2, out_r); wedge(-60, 0);  slits(-angle, md(w/2 - out_r - outer_shift, p)); }
}

module slots2d() if (round_slits) rounded(w/2 - 0.01) for (g = [0, 120, 240]) sector_slots(g); else for (g = [0, 120, 240]) sector_slots(g);

// screw markers: 1, 2, 3 dots through the outer support, at the three sector angles (sky view, 1 = 120 deg)
module markers2d() {   // blind pits on the sky face (not through holes: no extra light), 1 mm deep
    mr = (out_r + r_ext)/2;
    for (m = [[120, 1], [0, 2], [240, 3]])
        rotate(m[0]) for (i = [0 : m[1]-1])
            rotate((i - (m[1]-1)/2) * 360 * 8 / (2*PI*mr)) translate([mr, 0]) circle(pit_r, $fn = 24);
}
PI = 3.14159265;

module plate() difference() {
    linear_extrude(t) difference() { circle(r_ext); circle(seat_in_r); slots2d(); }
    translate([0, 0, -0.01]) linear_extrude(1.01) markers2d();   // pits open on the bed (sky) face
}

// Ribs under the solid stems only (hang below the plate, rise from it in the print): they never sit under a slit.
// ring stem at mid_r, radial stems at 0/120/240 (inner + outer ring) and 60/180/300 (outer ring only), outer support ring.
module ribs2d() {
    ring(mid_r - rib_w/2, mid_r + rib_w/2);
    ring(out_r + 1, out_r + 1 + rib_w);
    for (a = [0, 120, 240]) rotate(a) translate([sleeve_wall_out - 0.5, -rib_w/2]) square([out_r + 1 - sleeve_wall_out + 0.5, rib_w]);
    for (a = [60, 180, 300]) rotate(a) translate([mid_r, -rib_w/2]) square([out_r + 1 - mid_r, rib_w]);
}
module ribs() if (rib_h > 0) translate([0, 0, t - 0.01]) linear_extrude(rib_h + 0.01) ribs2d();   // rib_h = 0: no ribs

// sleeve: tube from the plate up, with a recess (skirt) at its end that centres it on the housing
module sleeve() rotate_extrude() polygon([
    [seat_in_r, t - 0.01], [sleeve_wall_out, t - 0.01],
    [sleeve_wall_out, t + sleeve_h + skirt_d], [housing_r + skirt_cl, t + sleeve_h + skirt_d],
    [housing_r + skirt_cl, t + sleeve_h], [seat_in_r, t + sleeve_h]   // shoulder at t+sleeve_h rests on the housing face
]);

// mirror: modelled in sky view; the sky face is on the bed so the part is viewed from below once mounted
// strip as wide as the stems (7.8 mm), centred on the 0 deg radial stem: no slit crosses it, so it stays one piece
module test_strip() translate([0, -stem/2, -1]) cube([r_ext + 1, stem, t + 2]);

module part_mask() mirror([1, 0, 0]) union() {
    if (test_part) { sleeve(); linear_extrude(t) ring(seat_in_r, sleeve_wall_out); intersection() { linear_extrude(t) ring(seat_in_r, r_ext); test_strip(); } }
    else { plate(); sleeve(); ribs(); }
}
