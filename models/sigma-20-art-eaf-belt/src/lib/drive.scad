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
function pad_w()       = 20;      // axial width of the saddle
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

// linear ramp 1 -> 0 between (half - ramp) and half
function ramp_f(t) = let(a = abs(t), s = half_deg() - ramp_deg())
    a <= s ? 1 : a >= half_deg() ? 0 : (half_deg() - a) / ramp_deg();
function body_r(t)     = end_r() + (root_r() - end_r()) * ramp_f(t);
function shoulder_r(t) = end_r() + (flange_r() - end_r()) * ramp_f(t);

// ---- belt lock at the apex: a separate plate that bolts onto the saddle
// The plate covers the channel and has one slot in the middle. Both belt ends run under the plate
// from either side, turn 90 degrees outward into the slot (teeth to teeth, so they interlock) and
// the tails stick out of the top. One set screw pins the tails. Pull the tails to tension, then
// tighten the screw. Two M3 screws hold the plate to the saddle (heat-set inserts in the saddle).
function lock_slot_w() = 2.4;     // two belt ends meshed teeth to teeth, plus clearance
function lock_lip_r()  = 2;       // rounding of the plate edges the belt bends around
function lock_t()      = 18;      // plate length along the tangent
function lock_floor_r()= belt_back_r() + 0.25;   // underside of the plate rib over the belt
function seat_r()      = flange_r() + 1.8;       // saddle seat the plate body rests on
function lock_top_r()  = seat_r() + 8;
function lock_screw_z()= channel_w() / 2 + shoulder_w() / 2;   // plate screw offset from the centre
function set_screw_r() = seat_r() + 4;           // radius of the set screw axis
function m3_nut_d()    = 6.4;     // across corners
function m3_nut_h()    = 2.6;
function m3_clear()    = 3.2;
function m3_head_d()   = 6.2;
function m3_head_h()   = 3.2;
function insert_d()    = 4.2;     // M3 heat-set insert pocket
function insert_h()    = 5;
