// Clearance view of the C6 tri-Bahtinov mask on the telescope, for images/clearance.png. Helper, not a print target.
// Render: openscad --render -o images/clearance.png --imgsize=1600,1000 --camera=0,0,14,62,0,0,330 --projection=p src/lib/clearance_view.scad
// (the legend and clearance numbers on the published image are added afterwards)
// Z = 0 is the corrector surface, sky is up, the front half (y < 0) is cut away. Dimensions in mm, measured on a C6:
//   secondary housing OD 57.0, face 15 above the corrector; hardware on the face inside a 46 mm circle (height not measured, 2 drawn);
//   dew ring 4 tall with wiring and clips up to 19 above the ring (23 above the corrector); tube front rim 19 above the corrector (dew ring 4 + 15).
// Radial positions of the dew ring and tube are schematic. The red zone is the keep-out volume that the plate must stay above.
include <tribahtinov.scad>
include <c6_params.scad>
$fn = 120;
plate_top = 27.4;   // 15 secondary face + 10 sleeve + 2.4 plate

module ring3(r0, r1, z0, z1) translate([0, 0, z0]) difference() { cylinder(r = r1, h = z1 - z0); translate([0, 0, -1]) cylinder(r = r0, h = z1 - z0 + 2); }

module cutaway() translate([-200, -400, -50]) cube([400, 400, 200]);   // removes the front half (y < 0)
module cut(c, a = 1) color(c, a) difference() { children(); cutaway(); }   // cut faces take the part's colour

cut("lightskyblue", 0.35) translate([0, 0, -3]) cylinder(r = 82, h = 2.99);                // corrector plate
cut("slategray") translate([0, 0, -0.01]) cylinder(r = 28.5, h = 15.01);                   // secondary housing
cut("black") translate([0, 0, 15]) cylinder(r = 23, h = 2);                                // face hardware inside the 46 mm circle
cut("darkorange") ring3(72, 80, 0, 4);                                                     // dew ring
cut("red", 0.35) ring3(72, 80, 4, 23);                                                     // wiring and clips keep-out, ring top to 23
cut("silver", 0.4) ring3(82, 87, -10, 19);                                                 // telescope tube, front rim at 19
cut("gold") translate([0, 0, plate_top]) rotate([180, 0, 0]) part_mask();                  // mask, flipped to its in-use orientation
