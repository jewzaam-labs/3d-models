// Fit-test plate for the SV225 riser: same outer diameter, hex bore and rod hole, 3 mm thick.
// The rod hole sits off-centre so every gap to another edge is at least 10 mm.
//
// Parameters (mm):
//   od      outer diameter (see riser.scad)
//   t       plate thickness
//   af      hex hole across flats (coupler nut is 14.1)
//   rod     rod hole diameter
//   offset  rod hole distance from the plate centre; angle 30 puts it facing a hex flat
od = 77.9;
t = 3;
af = 14.5;
rod = 10;
offset = 23.7;
angle = 30;

difference() {
    cylinder(d = od, h = t, $fn = 240);
    translate([0, 0, -1]) cylinder(d = af / cos(30), h = t + 2, $fn = 6);
    translate([offset * cos(angle), offset * sin(angle), -1]) cylinder(d = rod, h = t + 2, $fn = 96);
}
