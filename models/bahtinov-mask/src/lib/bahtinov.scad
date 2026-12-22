// Plain (3-slit-group) Bahtinov mask generator, floating "top hat" design for Celestron SCTs. Defaults are the C6.
// Not rendered by itself: top-level files in src/ include this file and override the parameters below.
// Pattern: grating period p = F / BF (BF 150, the same convention as Takagi's tri-Bahtinov calculator,
//   https://satakagi.github.io/tribahtinovWebApps/Tri-Bahtinov_symmetric.html), slit = stem = p / 2.
//   Upper half: slits vertical. Lower half split by a vertical stem: slits tilted +-angle from vertical, fanning outward toward the rim (/ on the left,  on the right), as on the reference masks.
// Mount: sleeve seats on the secondary housing, plate floats above the corrector (same scheme as ../tri-bahtinov-mask).
//
// PRINT ORIENTATION: as modelled. Sky face on the bed (z = 0), sleeve points up. No supports.
//
// Parameters (override in the top-level file):
//   F, BF, aperture, obstr      optics, mm (obstr = secondary housing OD)
//   angle                       tilt of the two lower groups from the upper group, degrees
//   out_w, in_w, rim, t         solid ring widths inside the aperture edge / outside the secondary, extra rim, plate thickness, mm
//   Slit ends are square (no rounding): rounding costs light, and the plate is stiff enough without extra support rings.
//   sleeve_h, skirt_d, skirt_cl, skirt_wall, seat_in_r   mount geometry, mm
//   rib_h, rib_w                support ribs under solid stems only

$fn = 120;
test_part = false;   // true: sleeve + one plain strip of plate, to check the seat and clearances

F = 1500; BF = 150; aperture = 150; obstr = 57.5; angle = 20;
out_w = 0; in_w = 3; rim = 3; t = 2.4;   // slits run to the aperture edge and to just outside the sleeve (sleeve outer radius 31.25)
sleeve_h = 12; rib_h = 3; rib_w = 2;
seat_in_r = 26.25; skirt_cl = 0; skirt_wall = 2.5; skirt_d = 2;

housing_r = obstr/2;
sleeve_wall_out = housing_r + skirt_cl + skirt_wall;
p = F/BF; w = p/2; stem = p - w;
out_br = aperture/2; in_br = obstr/2;
out_r = out_br - out_w; in_r = in_br + in_w;
r_ext = out_br + rim;
R_big = 400;

module ring(r0, r1) difference() { circle(r1); circle(r0); }
// slits along a line rotated by phi, centres at k*p
module slits(phi, c = 0) rotate(phi) for (k = [-ceil(R_big/p) : ceil(R_big/p)])
    translate([-R_big, c + k*p - w/2]) square([2*R_big, w]);
module box(x0, y0, x1, y1) translate([x0, y0]) square([x1 - x0, y1 - y0]);

// three groups separated by solid stems: a horizontal stem and a vertical stem under it
module group(phi, x0, y0, x1, y1, c = 0) intersection() { ring(in_r, out_r); box(x0, y0, x1, y1); slits(phi, c); }
module slots2d() {
    group(90,         -R_big,  stem/2, R_big, R_big);
    group(90 - angle, -R_big, -R_big, -stem/2, -stem/2);
    group(90 + angle,  stem/2, -R_big,  R_big, -stem/2);
}

module plate() linear_extrude(t) difference() { circle(r_ext); circle(seat_in_r); slots2d(); }

// ribs hang under the solid stems and rings only, never under a slit
module ribs2d() {
    ring(out_r + 1, out_r + 1 + rib_w);
    for (a = [0, 180, 270]) rotate(a) translate([sleeve_wall_out - 0.5, -rib_w/2]) square([out_r + 1 - sleeve_wall_out + 0.5, rib_w]);
}
module ribs() translate([0, 0, t - 0.01]) linear_extrude(rib_h + 0.01) ribs2d();

module sleeve() rotate_extrude() polygon([
    [seat_in_r, t - 0.01], [sleeve_wall_out, t - 0.01],
    [sleeve_wall_out, t + sleeve_h + skirt_d], [housing_r + skirt_cl, t + sleeve_h + skirt_d],
    [housing_r + skirt_cl, t + sleeve_h], [seat_in_r, t + sleeve_h]
]);

module test_strip() translate([0, -stem/2, -1]) cube([r_ext + 1, stem, t + 2]);

mirror([1, 0, 0]) union() {
    if (test_part) { sleeve(); linear_extrude(t) ring(seat_in_r, sleeve_wall_out); intersection() { linear_extrude(t) ring(seat_in_r, r_ext); test_strip(); } }
    else { plate(); sleeve(); ribs(); }
}
