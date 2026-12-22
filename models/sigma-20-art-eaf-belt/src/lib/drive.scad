// Shared geometry for the Sigma 20mm Art focus-ring belt saddle. Use with `use <lib/drive.scad>`.
// Units mm, angles degrees. Natural frame: lens axis = z, saddle apex (clamp) on +x, EAF on -x.
// theta is measured from the apex, positive counter-clockwise.

// ---- GT2 belt and pulley (2 mm pitch, 6 mm belt)
function pitch()       = 2;
function tooth_h()     = 0.75;
function belt_w()      = 6;
function belt_t()      = 1.38;
function channel_w()   = 6.6;     // belt channel width (belt + 0.6)
function tip_clr()     = 0.76;    // GT2 pulley OD = pitch diameter - 0.76
function lens_teeth()  = 140;     // tooth angle spacing = 360 / 140
function pitch_d(n)    = n * pitch() / PI;
function tip_d(n)      = pitch_d(n) - tip_clr();
function root_d(n)     = tip_d(n) - 2 * tooth_h();

// ---- lens focus ring
function ring_r()      = 40;      // focus ring radius over the ribs (80 mm OD)
function ring_fit()    = 0.15;    // radial clearance at the ridge base
function ridge_pitch() = 0.75;    // circumferential pitch of the ridges; match the ring's ribs
function ridge_h()     = 0.3;     // ridge height, tips sit ring_fit below the ring surface peaks

// ---- saddle
function pad_w()       = 22;      // axial width of the saddle
function shoulder_w()  = (pad_w() - channel_w()) / 2;
function half_deg()    = 70;      // saddle half angle from the apex
function ramp_deg()    = 20;      // end ramp, belt rides down to the ring over this angle
function window_deg()  = 18;      // clamp window half angle (belt ends are pinned in here)
function squeeze()     = 0.15;    // clamp bar compression of the belt

// radii
function tip_r()       = tip_d(lens_teeth()) / 2;
function root_r()      = root_d(lens_teeth()) / 2;
function belt_back_r() = tip_r() + belt_t() - tooth_h();
function flange_r()    = belt_back_r() + 0.9;
function bore_r()      = ring_r() + ring_fit();
function end_r()       = bore_r() + 1.0;           // saddle thickness at the ramp tips
function clamp_r()     = belt_back_r() - squeeze();   // bar underside and shoulder height in the window

// linear ramp 1 -> 0 between (half - ramp) and half
function ramp_f(t) = let(a = abs(t), s = half_deg() - ramp_deg())
    a <= s ? 1 : a >= half_deg() ? 0 : (half_deg() - a) / ramp_deg();
function body_r(t)     = let(f = ramp_f(t)) end_r() + (root_r() - end_r()) * f;
function shoulder_r(t) = let(f = ramp_f(t))
    end_r() + ((abs(t) <= window_deg() ? clamp_r() : flange_r()) - end_r()) * f;

// ---- clamp bar
function bar_t()       = 4.5;
function bar_deg()     = window_deg() - 0.5;
function screw_deg()   = 9;                         // screw angle either side of the apex
function screw_dz()    = 6.8;                       // screw offset either side of the belt centre
function m3_clear()    = 3.2;
function m3_head_d()   = 6.2;
function m3_head_h()   = 2.5;
function m3_nut_d()    = 6.4;                       // across corners
function m3_nut_h()    = 2.6;

// 2D point helpers
function arc_pts(r, a0, a1, n) = [for (i = [0 : n]) let(a = a0 + (a1 - a0) * i / n) [r * cos(a), r * sin(a)]];
