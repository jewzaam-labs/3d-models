// Shared geometry for the custom-pitch belt drive. Include with `use <lib/drive.scad>`.
// All dimensions in mm. Tooth pitch is measured along the pulley tooth-tip circle.

function pitch()       = 2.5;   // tooth pitch
function tooth_h()     = 1.2;   // tooth height
function belt_w()      = 8;     // belt width (axial)
function belt_t()      = 1.2;   // belt body thickness (beyond tooth roots)
function clr()         = 0.15;  // belt tooth clearance in pulley gap
function flange_t()    = 1.5;   // pulley flange thickness
function flange_over() = 1.5;   // flange radial overhang past tooth tips

function lens_ring_d() = 80;    // focus ring outer diameter (measured over ribs)
function lens_fit()    = 0.3;   // bore clearance added to ring diameter
function lens_teeth()  = 112;
function eaf_teeth()   = 20;
function eaf_shaft_d() = 6;     // EAF coupler bore, set to the real shaft

function tip_d(n) = n * pitch() / PI;
function root_d(n) = tip_d(n) - 2 * tooth_h();

// Nominal centre distance the design is laid out for; the EAF carrier slot absorbs the rest.
function centre_target() = 95;

function path_len(c, d1, d2) =
    2 * c + PI / 2 * (d1 + d2) + pow(d1 - d2, 2) / (4 * c);

// floor: belt is slightly short of the path so it sits taut (TPU stretches).
function belt_teeth() =
    floor(path_len(centre_target(), tip_d(lens_teeth()), tip_d(eaf_teeth())) / pitch());

// Exact centre distance for the chosen belt length (solves path_len(c) = belt length).
function centre_exact() =
    let(L = belt_teeth() * pitch(),
        a = PI / 2 * (tip_d(lens_teeth()) + tip_d(eaf_teeth())),
        b = pow(tip_d(lens_teeth()) - tip_d(eaf_teeth()), 2))
    ((L - a) + sqrt(pow(L - a, 2) - 2 * b)) / 4;

// One pulley tooth (outward from the root circle), centred on +X.
module pulley_tooth(n) {
    r0 = root_d(n) / 2 - 0.3;   // sunk into the root disc so no gap shows
    r1 = tip_d(n) / 2;
    w0 = pitch() * 0.55;
    w1 = pitch() * 0.35;
    polygon([[r0, -w0 / 2], [r1, -w1 / 2], [r1, w1 / 2], [r0, w0 / 2]]);
}

// Belt tooth (inward from the belt base), centred on +X in a frame where the base is at x=0,
// the tooth grows toward -x. It fills the pulley gap minus clearance.
module belt_tooth() {
    g0 = pitch() * 0.65 - clr();   // gap width at tooth tips (belt base)
    g1 = pitch() * 0.45 - clr();   // gap width at tooth roots (belt tip)
    h  = tooth_h() - clr();
    polygon([[0.01, -g0 / 2], [-h, -g1 / 2], [-h, g1 / 2], [0.01, g0 / 2]]);
}

// 2D toothed pulley profile (teeth only plus root disc).
module pulley_profile_2d(n) {
    circle(d = root_d(n), $fn = 4 * n);
    for (i = [0 : n - 1])
        rotate(360 / n * i) pulley_tooth(n);
}
