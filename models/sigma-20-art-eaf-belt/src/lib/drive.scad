// Shared geometry for the GT2 open-belt drive. Include with `use <lib/drive.scad>`.
// All dimensions in mm. GT2: 2 mm pitch, 6 mm belt.

function pitch()       = 2;
function tooth_h()     = 0.75;   // GT2 tooth depth
function belt_w()      = 6;
function belt_t()      = 1.38;   // GT2 6 mm belt total thickness
function belt_slot_w() = 6.6;    // channel width between flanges (belt + 0.6)
function flange_t()    = 1.5;
function flange_over() = 1.5;    // flange radial overhang past tooth tips
function tip_clr()     = 0.76;   // GT2 pulley OD = pitch diameter - 0.76

function lens_ring_d() = 80;     // focus ring OD over the ribs
function lens_fit()    = 0.3;    // bore clearance added to ring diameter
function lens_teeth()  = 140;
function eaf_teeth()   = 20;
function eaf_shaft_d() = 6;      // EAF coupler bore, set to the real shaft

function centre_target() = 92;   // axis to axis; the EAF carrier slot adjusts around this

function pitch_d(n) = n * pitch() / PI;
function tip_d(n)   = pitch_d(n) - tip_clr();
function root_d(n)  = tip_d(n) - 2 * tooth_h();

// Closed-loop equivalent path length, plus the cut length for an open belt.
function path_len(c, d1, d2) = 2 * c + PI / 2 * (d1 + d2) + pow(d1 - d2, 2) / (4 * c);
function loop_len() = path_len(centre_target(), pitch_d(lens_teeth()), pitch_d(eaf_teeth()));

// One pulley tooth, outward from the root circle, centred on +X.
module pulley_tooth(n) {
    r0 = root_d(n) / 2 - 0.3;   // sunk into the root disc so no gap shows
    r1 = tip_d(n) / 2;
    w0 = 1.3;
    w1 = 0.9;
    polygon([[r0, -w0 / 2], [r1, -w1 / 2], [r1, w1 / 2], [r0, w0 / 2]]);
}

// 2D toothed pulley profile (root disc plus teeth).
module pulley_profile_2d(n) {
    circle(d = root_d(n), $fn = 4 * n);
    for (i = [0 : n - 1])
        rotate(360 / n * i) pulley_tooth(n);
}
