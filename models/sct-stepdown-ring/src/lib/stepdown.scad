// Step-down ring on the OUTSIDE of the telescope front: a carrier ring rests on the plastic rim (the cap seat, 3.6 mm wide),
// a skirt hugs the rim OD, and a separate clean step-down ring drops into a rebate on the carrier's inner ledge.
// Units mm. z = 0 is the plane of the rim top. ASSUMED/uncertain values are marked in build2.py's drawing.
rim_od = 268;        // rim outer diameter (tape-measured, uncertain)
rim_w = 3.6;         // rim radial width (measured)
skirt_cl = 0.5;      // radial clearance skirt to rim OD (generous: tape-measured OD)
skirt_wall = 2.0; skirt_h = 5;
flange_t = 1.6;      // ledge thickness under the step-down ring
wall_t = 3.0;        // height of the retaining wall around the ring
ledge_in = 122;      // carrier inner radius (the ledge the ring rests on)
stop_d = 210; ring_od = 252; ring_t = 1.2; chamf = 0.4; ring_cl = 0.4;
notch_w = 16; notch_depth = 18; notch_ang = 0;   // wire notch: width, radial depth in from the rim ID, angle
rim_id = rim_od - 2 * rim_w; r_ri = rim_id / 2; r_ro = rim_od / 2;
r_si = r_ro + skirt_cl; r_so = r_si + skirt_wall; r_ring = ring_od / 2; r_wi = r_ring + ring_cl; r_stop = stop_d / 2;
$fn = 360; labels = true;
module carrier_profile() { polygon([[ledge_in, 0], [ledge_in, flange_t], [r_wi, flange_t], [r_wi, wall_t], [r_so, wall_t], [r_so, -skirt_h], [r_si, -skirt_h], [r_si, 0]]); }
module ring_profile() { z0 = flange_t; polygon([[r_stop + chamf, z0 + ring_t], [r_ring, z0 + ring_t], [r_ring, z0], [r_stop + chamf, z0], [r_stop, z0 + chamf], [r_stop, z0 + ring_t - chamf]]); }
module notch(r0, r1) { rotate([0, 0, notch_ang]) translate([r0, -notch_w / 2, -20]) cube([r1 - r0, notch_w, 60]); }
// open slot, through the skirt too: lower the carrier over the connected wires
module carrier() { difference() { rotate_extrude() carrier_profile(); notch(ledge_in - 1, r_so + 1); } }
module stepring() { difference() { rotate_extrude() ring_profile(); notch(r_ri - notch_depth, r_ring + 1); } }
module rim_ref() { color("gray", 0.45) translate([0, 0, -8]) difference() { cylinder(r = r_ro, h = 8); translate([0, 0, -1]) cylinder(r = r_ri, h = 10); } }
// Throw-away fit gauges: a thin arc of the carrier's flange + skirt at inner diameter id, with the diameter engraved
// (recessed 0.4 mm = 2 layers) along the flange, one character at a time so the text follows the curve.
g_wall = 1.0; g_flange = 1.0; g_arc = 50; g_fw = 6;   // flange width 6 mm, same as the carrier's overlap on the rim
rec = 0.4; txt_size = 2.4; txt_pitch = 1.9;           // recess depth, character height, arc length per character (mm)
module gauge(id) {   // service orientation: flange z = 0..g_flange, skirt hangs below z = 0
  rg = id / 2;
  rotate([0, 0, -g_arc / 2]) rotate_extrude(angle = g_arc, $fn = 120) polygon([[rg - g_fw, 0], [rg - g_fw, g_flange], [rg + g_wall, g_flange], [rg + g_wall, -skirt_h], [rg, -skirt_h], [rg, 0]]);
}
module arc_text(s, r) {   // each character at angle a_i on radius r, baseline tangent, tops toward the arc centre
  n = len(s);
  for (i = [0 : n - 1]) if (s[i] != " ")
    rotate([0, 0, (i - (n - 1) / 2) * txt_pitch / r * 180 / PI]) translate([r, 0, 0]) rotate([0, 0, 90])
      linear_extrude(rec + 0.01) text(s[i], size = txt_size, font = "Liberation Sans:style=Bold", halign = "center", valign = "center", $fn = 8);
}
module gauges() {   // print orientation: flange on the bed, skirt up, text recessed into the skirt-side face
  ids = [266, 267, 268, 269, 270];
  for (i = [0 : len(ids) - 1]) translate([-ids[i] / 2 + i * 26 - 50, 0, g_flange]) difference() {
    rotate([180, 0, 0]) gauge(ids[i]);
    if (labels) translate([0, 0, -rec]) arc_text(str("D = ", ids[i], "mm"), ids[i] / 2 - g_fw / 2);
  }
}
module assembly() { rim_ref(); color("seagreen") carrier(); color("#bfe3c8") stepring(); }
