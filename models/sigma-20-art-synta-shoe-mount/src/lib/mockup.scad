// Mock-up for screenshots: the plate with its rear slots and the shoe mount. Not a render target.
use <../synta_shoe_mount.scad>
PW = 105; PT = 18; PL = 260;
module plate() {
    color("goldenrod") difference() {
        translate([-PW / 2, -PT, 0]) cube([PW, PT, PL]);
        for (x = [-44.5, -21.5]) translate([x, -PT - 1, 135]) rotate([-90, 0, 0]) hull() for (dz = [-1, 1]) translate([0, dz * 6.5, 0]) cylinder(d = 5.5, h = PT + 2, $fn = 32);
    }
}
rotate([90, 0, 0]) { plate(); color("tomato") part_synta_shoe_mount(); }
