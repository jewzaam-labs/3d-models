// Screenshot assembly only (not a render target): saddle, ring, EAF pulley reference and belt.
$fn = 120;
use <drive.scad>
use <../lens_saddle.scad>
use <../lens_belt_lock.scad>

eaf_c = 92;                       // centre distance saddle axis to EAF axis
re = pitch_d(20) / 2;             // EAF pulley pitch radius
zc = pad_w() / 2;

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
        // the two belt ends sit in the slot
        polygon([[0, 0], [60, 3], [60, -3]]);
    }
}

// belt ends in the lock: each runs under the bridge, turns up the slot, tails out of the top
module belt_lock_ends() {
    for (m = [-1, 1]) color(m < 0 ? "limegreen" : "gold")
        translate([0, 0, zc - belt_w() / 2]) linear_extrude(height = belt_w()) union() {
            // along the channel under the bridge, tooth side down
            translate([belt_back_r() - belt_t(), m < 0 ? -12 : 0.05]) square([belt_t(), 11.95]);
            // up the slot, tail out of the top
            translate([belt_back_r() - belt_t(), m < 0 ? -1.15 : 0.05]) square([flange_r() + lock_thick() + 12 - belt_back_r() + belt_t(), 1.1]);
        }
}

explode = 0;        // -D explode=30 lifts the belt lock plate off the saddle
section = false;   // -D section=true cuts the view at the belt centre line

module assembly() {
    // ring shown as a thin shell so the saddle stays visible
    color("gray") translate([0, 0, zc - 15]) difference() { cylinder(r = ring_r(), h = 30, $fn = 200); translate([0, 0, -1]) cylinder(r = ring_r() - 0.6, h = 32, $fn = 200); }
    color("steelblue") part_saddle();
    color("limegreen") translate([0, 0, shoulder_w()]) linear_extrude(height = belt_w() + 0.3) belt_2d();
    belt_lock_ends();
    color("orange") translate([explode, 0, 0]) part_belt_lock();
    color("silver") translate([-eaf_c, 0, 0]) cylinder(d = 2 * re, h = pad_w(), $fn = 60);
}

if (section) difference() { assembly(); translate([-200, -200, zc]) cube(400); }
else assembly();
