// SV225 riser spacer: a plain 3 in extension that stacks on top of the riser (between riser and mount).
// Same outer diameter and rod hole as the riser, flat on both ends, no pocket.
// Glue to the riser if wanted. For another height, stretch it in Z in the slicer; the hole and diameter stay put.
//
// Parameters (mm):
//   od   outer diameter; matches the measured mount base (77.85). Prints ~0.05 under.
//   h    height (3 in)
//   rod  rod hole diameter; the rod's thread cuts it
od = 77.9;
h = 76.2;
rod = 10;

difference() {
    cylinder(d = od, h = h, $fn = 240);
    translate([0, 0, -1]) cylinder(d = rod, h = h + 2, $fn = 96);
}
