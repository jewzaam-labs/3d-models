// Mock-up of the whole rig for review and for the measurement drawing. Not a render target.
// Reference geometry is simplified; the saddle is a plain arc, the lens a plain cylinder.
use <mount.scad>
use <../eaf_sled.scad>

show_lens = true;
sled_alpha = 1;
module plate() {
    color("goldenrod") difference() {
        translate([-PW() / 2, -PT(), 0]) cube([PW(), PT(), PL()]);
        for (x = PH_X(), z = PH_Z()) translate([x, -PT() - 1, z]) rotate([-90, 0, 0]) cylinder(d = PH_D(), h = PT() + 2, $fn = 40);
        for (p = PS_XZ()) translate([p[0], -PT() - 1, p[1]]) rotate([-90, 0, 0])
            hull() for (dz = [-1, 1]) translate([0, dz * (PS_L() - PS_W()) / 2, 0]) cylinder(d = PS_W(), h = PT() + 2, $fn = 40);
    }
}

module _ring(r, z, h = 2, t = 1.5) {
    translate([0, AH(), z]) difference() { cylinder(r = r, h = h); translate([0, 0, -1]) cylinder(r = r - t, h = h + 2); }
}

// the lens as a skeleton (rings and four rods) so nothing hides the saddle, belt and cube
module lens() {
    color("dimgray") {
        _ring(HOOD_R(), 10);
        _ring(LENS_R(), RZ() - 2);
        _ring(LENS_R(), RZ() + RW());
        _ring(LENS_R(), RZ() + RW() + 58);
        for (a = [0, 90, 180, 270]) translate([0, AH(), 10]) rotate([0, 0, a]) translate([LENS_R() - 1, -0.75, 0]) cube([1.5, 1.5, RZ() + RW() + 60 - 10]);
    }
    color("silver") { _ring(RR(), RZ(), RW(), 2); }   // focus ring as an open band
}

module saddle_stub() {
    // arc on the side OPPOSITE the cube (-x); the belt lock is at the far point, away from the pulley
    color("steelblue") translate([0, AH(), BZ() - 10.5]) rotate([0, 0, 180 - 70])
        rotate_extrude(angle = 140, $fn = 120) translate([RR(), 0]) square([5.7, 21]);
}

module cube_body() {
    // cube on its side: 56 mm tall, 63 mm across the plate, shaft end 14 mm from the lens-side end
    color("royalblue") translate([cube_x0(), FT() + CUBE_LIFT(), z_face() - CUBE_D()]) cube([CUBE_Y(), CUBE_X(), CUBE_D()]);
    // shaft and printed pulley straight on the shaft, behind the riser
    translate([shaft_x(), shaft_y(), z_face()]) {
        color("silver") cylinder(d = SHAFT_D(), h = SL());
        color("limegreen") translate([0, 0, PUL_OFF()]) cylinder(d = PUL_D(), h = PUL_H() + HUB_EXT());
    }
}
module belt_marker() {
    // belt plane at BZ: straight runs from the saddle to the pulley, drawn thin
    color("green", 0.6) translate([0, 0, BZ() - 3]) linear_extrude(6) hull() {
        translate([0, AH()]) circle(r = RR() + 5);
        translate([shaft_x(), shaft_y()]) circle(r = 7);
    }
}

module rig() {
    plate();
    if (show_lens) { lens(); saddle_stub(); }
    color("tomato", sled_alpha) part_eaf_sled();
    cube_body();
}

// the model frame has y up; rotate so the default view is upright (z up)
rotate([90, 0, 0]) { if (show_lens) belt_marker(); rig(); }
