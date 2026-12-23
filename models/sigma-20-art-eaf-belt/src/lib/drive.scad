// Shared geometry for the Sigma 20mm Art focus-ring belt saddle. Use with `use <lib/drive.scad>`.
// Units mm, angles degrees. Natural frame: lens axis = z, saddle apex (belt lock) on +x, EAF on -x.
// theta is measured from the apex, positive counter-clockwise.

// ---- GT2 belt and pulley (2 mm pitch, 6 mm belt)
function pitch()       = 2;
function tooth_h()     = 0.75;
function belt_w()      = 6;
function belt_t()      = 1.38;
function channel_w()   = 6.6;     // belt channel width (belt + 0.6)
function tip_clr()     = 0.76;    // GT2 pulley OD = pitch diameter - 0.76
function lens_teeth()  = 140;     // channel tooth spacing = 360 / 140 degrees
function pitch_d(n)    = n * pitch() / PI;
function tip_d(n)      = pitch_d(n) - tip_clr();
function root_d(n)     = tip_d(n) - 2 * tooth_h();

// ---- lens focus ring
function ring_r()      = 40;      // focus ring radius over the ribs (80 mm OD)
function ring_fit()    = 0.3;     // radial clearance at the ridge base
function ridge_pitch() = 1.5;     // coarse enough to print (the ring's own ribs are finer)
function ridge_h()     = 0.5;     // ridge tips sit 0.2 inside the ring peaks and bite in

// ---- saddle
function pad_w()       = 21;      // axial width of the saddle
function shoulder_w()  = (pad_w() - channel_w()) / 2;
function half_deg()    = 70;      // saddle half angle from the apex
function ramp_deg()    = 20;      // end ramp, belt rides down to the ring over this angle

// radii
function tip_r()       = tip_d(lens_teeth()) / 2;
function root_r()      = root_d(lens_teeth()) / 2;
function belt_back_r() = tip_r() + belt_t() - tooth_h();
function flange_r()    = belt_back_r() + 0.9;
function bore_r()      = ring_r() + ring_fit();
function end_r()       = bore_r() + 1.0;           // saddle thickness at the ramp tips

// Every outer surface (channel floor, tooth tips, shoulder top) follows ONE ramp factor, so at the
// saddle ends the teeth get shallower, the shoulders lower and the flare smaller together. The
// flare stays 45 degrees because its width is the same radial difference (shoulder top - tooth tip).
// ramp factor: 1 on the full part, linearly down to ramp_min at the saddle end
function ramp_min()    = 0.1;
function ramp_f(t) = let(a = abs(t), s = half_deg() - ramp_deg())
    a <= s ? 1 : ramp_min() + (1 - ramp_min()) * (half_deg() - min(a, half_deg())) / ramp_deg();
function body_r(t)     = end_r() + (root_r() - end_r()) * ramp_f(t);      // channel floor
function tip_at(t)     = end_r() + (tip_r() - end_r()) * ramp_f(t);       // tooth tips, flare start
function shoulder_r(t) = end_r() + (flange_r() - end_r()) * ramp_f(t);    // shoulder top
function tooth_min_h() = 0.3;     // teeth stop where they would be shallower than this

// ---- belt lock plate at the apex
// A separate plate over the channel with one slot in the middle. Both belt ends run under the plate
// from either side, turn 90 degrees outward into the slot (teeth to teeth, so they interlock) and
// the tails stick out of the top. No clamp screw: the slot is a tight fit for the interlocked ends.
// Pull the tails to tension, trim them. Two M3 screws with washers hold the plate to the saddle
// (heat-set inserts in the shoulders).
function lock_slot_w() = 2.4;     // two GT2 ends meshed teeth to teeth measure 2.2 mm (locked), the slot prints about 0.15 mm under size
function lock_lip_r()  = 2;       // rounding of the plate underside edges the belt bends around
function lock_t()      = 18;      // plate length along the tangent
function lock_thick()  = 6;       // plate thickness: 6 + 0.5 washer + 3.5 thread = M3x10
function lock_squeeze()= 0.15;    // the clamp rib presses this far into the belt back
function lock_rib_r()  = belt_back_r() - lock_squeeze();   // radius of the rib underside, concentric with the saddle
function lock_chamfer()= 0.8;     // outside edges of the plate
// plate screw offset from the centre: the insert pocket is centred on the flat top of the shoulder,
// between the outside chamfer and where the 45 degree flare starts
function lock_screw_z()= pad_w() / 2 - (edge_chamfer() + shoulder_w() - (flange_r() - tip_r())) / 2;
function m3_clear()    = 3.2;
function insert_d()    = 4.0;     // M3 heat-set insert pocket, exact: the insert melts in, no clearance
function insert_h()    = 4.0;     // 4 mm long insert
function edge_chamfer()= 0.6;     // saddle shoulder outside edges
