// Mock-up of the whole rig for review and for the measurement drawing. Not a render target.
// Reference geometry is simplified; the saddle is a plain arc, the lens a plain cylinder.
use <mount.scad>
use <../eaf_sled.scad>

module plate() {
    color("goldenrod") difference() {
        translate([-PW() / 2, -PT(), 0]) cube([PW(), PT(), PL()]);
        // placeholder slots across the plate
        for (z = [30, 60, 90, 120, 150]) translate([0, -PT() - 1, z]) hull() for (dx = [-1, 1])
            translate([dx * 25, 0, 0]) cylinder(d = 8, h = 1) ;
    }
}

module lens() {
    color("dimgray") translate([0, AH(), 0]) {
        translate([0, 0, 10]) cylinder(r = HOOD_R(), h = RZ() - 10);           // hood
        translate([0, 0, RZ() + RW()]) cylinder(r = LENS_R(), h = 60);         // body behind the ring
    }
    color("silver") translate([0, AH(), RZ()]) cylinder(r = RR(), h = RW());   // focus ring
}

module saddle_stub() {
    // arc on the +x side, apex toward the EAF
    color("steelblue") translate([0, AH(), BZ() - 10.5]) rotate([0, 0, -70])
        rotate_extrude(angle = 140, $fn = 120) translate([RR(), 0]) square([5.7, 21]);
}

module cube_body() {
    color("royalblue") translate([cube_cx() - CUBE_X() / 2, cube_cy() - CUBE_Y() / 2, z_face() - CUBE_D()])
        cube([CUBE_X(), CUBE_Y(), CUBE_D()]);
    // shaft, coupler and pulley, behind the riser
    translate([cube_cx() + SX(), cube_cy() + SY(), z_face()]) {
        color("silver") cylinder(d = SHAFT_D(), h = MT() + GAP() + CPL() + 2);
        color("silver") translate([0, 0, MT() + GAP()]) cylinder(d = CPD(), h = CPL());
        color("limegreen") translate([0, 0, MT() + GAP() + CPL()]) cylinder(d = PUL_D(), h = PUL_H());
    }
}

module belt_marker() {
    // belt plane at BZ and the straight run between the saddle apex and the pulley
    color("green", 0.6) translate([0, 0, BZ() - 3]) linear_extrude(6) hull() {
        translate([0, AH()]) circle(r = RR() + 5);
        translate([cube_cx() + SX(), cube_cy() + SY()]) circle(r = 7);
    }
}

module guide_shoe() {
    color("orange") translate([SHX() - SHW() / 2, 0, 45]) {
        cube([SHW(), SHY(), 8]);                              // riser (placeholder)
        translate([0, SHY(), 0]) cube([SHW(), SHH(), SHL()]); // shoe block (placeholder)
    }
}

module rig() {
    plate();
    lens();
    saddle_stub();
    color("tomato") part_eaf_sled();
    cube_body();
    guide_shoe();
}

// the model frame has y up; rotate so the default view is upright (z up)
rotate([90, 0, 0]) { belt_marker(); rig(); }
