// Screenshot assembly only (not a render target): saddle, bar, ring, EAF pulley reference and belt.
use <drive.scad>
use <../lens_saddle.scad>
use <../lens_clamp_bar.scad>

eaf_c = 92;                       // centre distance saddle axis to EAF axis
re = pitch_d(20) / 2;             // EAF pulley pitch radius

module belt_2d() {
    back = ring_r() + belt_t();
    difference() {
        hull() {
            circle(r = back + 0.01, $fn = 200);
            intersection() { circle(r = belt_back_r() + 0.01, $fn = 200); polygon([[0, 0], for (a = [-half_deg() : 5 : half_deg()]) 60 * [cos(a), sin(a)]]); }
            translate([-eaf_c, 0]) circle(r = re + 0.63, $fn = 60);
        }
        offset(delta = -belt_t()) hull() {
            circle(r = back + 0.01, $fn = 200);
            intersection() { circle(r = belt_back_r() + 0.01, $fn = 200); polygon([[0, 0], for (a = [-half_deg() : 5 : half_deg()]) 60 * [cos(a), sin(a)]]); }
            translate([-eaf_c, 0]) circle(r = re + 0.63, $fn = 60);
        }
        // gap where the belt ends sit inside the clamp window
        polygon([[0, 0], [60, 0.8], [60, -0.8]]);
    }
}

// ring shown as a thin shell so the saddle stays visible
color("gray") translate([0, 0, pad_w() / 2 - 15]) difference() { cylinder(r = ring_r(), h = 30, $fn = 200); translate([0, 0, -1]) cylinder(r = ring_r() - 0.6, h = 32, $fn = 200); }
color("steelblue") part_saddle();
color("orange") part_clamp_bar_in_place();
color("limegreen") translate([0, 0, shoulder_w()]) linear_extrude(height = belt_w() + 0.3) belt_2d();
color("silver") translate([-eaf_c, 0, 0]) cylinder(d = 2 * re, h = pad_w(), $fn = 60);
