// Sky-Watcher 300P secondary dust cage. mm.
// Mirror geometry from owner measurements 2026-12-17. Tube frame: z = tube axis (up = spider), +x = focuser.
// Install/remove only with the primary covered.
// CLAMP (two halves, print flat on the flange underside; only the screw tab and hinge knuckles need supports):
//  - bore = post + electrical tape allowance (no TPU liner; tape on the bore gives grip and preload)
//  - hinge pin at the flange perimeter; nothing outboard of the pin except the round knuckles, so it can pivot.
//    Lid is one full thickness (63..72, old collar top) so nothing hangs on a thin post; two knuckles (P below with
//    an M3 insert from the bed, N above; M3 from the top through N into P). Knuckle split = the only joint, no gaps elsewhere.
//  - split joint is a 45 deg scarf: P laps over N along the whole split, through the hinge zone too (no vertical faces
//    except the round knuckles); on the hinge side the gap opens by RELAX toward the pin, so the halves bear on the post
//    and never first on each other near the hinge
//  - screw tab on P (0.4 chamfer round its underside, eases it over N when closing) lies in a recess in N's top (0.3 slop at the sides), top flush: plain 2.7 mm hole the M3 self-taps through; threads filed off the top of the screw so it
//    spins free = captive. M3 heat-set insert in N. Knurled knob (chamfered) with the M3 socket head heat-pressed in.
// CAGE (one piece, printed upright): flat base, uniform 2.5 mm diamond-lattice wall, 45 deg flares into the base and
//  the top ring (no circumferential overhangs), bayonet runs (no detent: the lug's fit in the run holds it), chamfered lugs.
part = "cage";
OPEN = 0;
// ---- mirror ----
R = 15.5; GT = 12; GMAJ = 98.6; GMIN = 70; HB = 75; GOFF = 5.5;
s = sqrt(0.5);
FCZ = HB - 16 - (GMAJ/2 - GOFF) * s;
BC = [-GOFF*s, 0, FCZ - GOFF*s];
POST_TOP = HB - 2.7; HUBD = 34.5; HUBH = 20;
module L() rotate([0,135,0]) children();
module xz(pts, hy=300) rotate([90,0,0]) linear_extrude(height=2*hy, center=true) polygon(pts);
module above(off) xz([[-400,-400+off],[400,400+off],[400,600],[-400,600]]);
module glass() translate(BC) L() scale([GMAJ/GMIN,1,1]) cylinder(d=GMIN,h=GT,$fn=96);
module face() translate(BC) L() translate([0,0,GT]) scale([GMAJ/GMIN,1,1]) cylinder(d=GMIN-3,h=0.6,$fn=96);
module stalk() intersection(){ cylinder(r=R,h=POST_TOP,$fn=64); above(FCZ); }
module hub() translate([0,0,HB]) cylinder(d=HUBD,h=HUBH,$fn=64);
module vanes() for (a=[0,90,180,270]) rotate([0,0,a]) translate([HUBD/2-1,-0.4,HB+0.5]) cube([160,0.8,HUBH-1]);
module ring(r1,r2,z0,z1,fn=96) translate([0,0,z0]) difference(){ cylinder(r=r2,h=z1-z0,$fn=fn); translate([0,0,-1]) cylinder(r=r1,h=z1-z0+2,$fn=fn); }
module arc_block(a,w,r1,r2,z0,z1) intersection(){ ring(r1,r2,z0,z1); rotate([0,0,a-w/2]) rotate_extrude(angle=w,$fn=96) translate([r1-1,z0-1]) square([r2-r1+2,z1-z0+2]); }
// ---- clamp ----
// Hardware (placeholders until the owner picks parts): M3 socket head cap screws (ISO 4762: head 5.5 x 3),
// M3 heat-set inserts INS_D x INS_L (hole dia x depth).
INS_D = 4.0; INS_L = 4;
TAPE = 0.5;                            // allowance per side over the post (bore 32.0); 0.4 (31.8) test-fitted 0.1..0.2 tight
BR = R + TAPE;                         // bore radius
Z0 = 63; ZT = 72; FL_R = 47.5;          // lid 63..72 full thickness (4 mm over the glass top; post top 72.3, hub 75)
TAB_Z = 68;                             // screw tab 68..72 in a recess in N; N keeps 5 mm under it for the insert
SPLIT = 45;                            // local frame turned by this: hinge at 135, screw at 315 (between the vanes)
SC = (ZT-Z0)/2; G = 0.3; EF = 0.6; RELAX = 0.3;      // scarf half-offset (45 deg across the 9 mm lid), split gap, elephant-foot relief at the bed
PIN_R = 43; KN_R = 4.5;                 // hinge at the perimeter; knuckle 9 dia leaves 2.5 mm wall round a 4.0 insert hole
RELAX_Y0 = PIN_R-16;                    // extra split gap RELAX at the pin, ramping in from y = RELAX_Y0
HM = (Z0+ZT)/2;                         // knuckle split
KN = [[Z0, HM, 1], [HM+G, ZT, -1]];     // P below (M3 insert from the bed), N above (M3 x 8 from the top)
LUG_A = [0, 120, 240]; LUG_Z = [Z0, 66]; LUG_R = 50.5; LUG_W = 10; LUG_CH = 0.8;   // lugs: full bearing face, 0.8 chamfers on the ends
SCR = [-5, -36]; TAB_X0 = -11; TAB_W = 12; TT = ZT;    // screw axis (local), tab spans over N to x = -11, top flush with the lid
SELF_TAP = 2.7; TAB_CH = 0.4;
module clamp_body_profile() rotate_extrude($fn=128) polygon([[BR,Z0+0.4],[BR+0.4,Z0],[FL_R-0.4,Z0],[FL_R,Z0+0.4],[FL_R,ZT-1],
  [FL_R-1,ZT],[BR+0.6,ZT],[BR,ZT-0.6]]);
module lug(a) let(d = LUG_CH/LUG_R*180/PI) hull(){ arc_block(a, LUG_W, FL_R-1, LUG_R, LUG_Z[0], LUG_Z[1]-LUG_CH);
  arc_block(a, LUG_W-2*d, FL_R-1, LUG_R, LUG_Z[0], LUG_Z[1]); }
module rrect(x0,x1,y0,y1,z0,z1,r=2) hull() for (x=[x0+r,x1-r], y=[y0+r,y1-r]) translate([x,y,z0]) cylinder(r=r,h=z1-z0,$fn=24);
// split region of each half: 45 deg scarf (P laps over N), small relief at the bed against elephant foot
module side_xz(sx) if (sx>0) xz([[SC+G/2+0.4,-100],[SC+G/2+0.4,Z0],[SC+G/2-0.3,Z0+0.3],[-SC+G/2,ZT],[-SC+G/2,200],[400,200],[400,-100]]);
                   else      xz([[SC-G/2-EF,-100],[SC-G/2-EF,Z0+EF],[-SC-G/2,ZT],[-SC-G/2,200],[-400,200],[-400,-100]]);
// up to y = RELAX_Y0: plain scarf. Beyond (toward the hinge): each face sheared back by RELAX/2 * (y-RELAX_Y0)/(PIN_R-RELAX_Y0) (0 at RELAX_Y0, so no step)
module side(sx) {
  intersection(){ side_xz(sx); translate([-500,-500,-500]) cube([1000,500+RELAX_Y0,1000]); }
  let(k = sx*RELAX/2/(PIN_R-RELAX_Y0)) intersection(){ multmatrix([[1, k, 0, -k*RELAX_Y0],[0,1,0,0],[0,0,1,0]]) side_xz(sx); translate([-500,RELAX_Y0,-500]) cube([1000,500,1000]); } }
module knuckle_seg(k, g=0) translate([0,0,k[0]]) hull(){ translate([0,PIN_R,0]) cylinder(r=KN_R+g,h=k[1]-k[0],$fn=32);
  post_shape(k[2], k[1]-k[0], g); }                                               // knuckle blended into its own side
module post_shape(sx, h, g=0) hull() for (y=[PIN_R-5, PIN_R-1.5]) translate([sx*(KN_R+G+2), y, 0]) cylinder(r=2+g, h=h, $fn=24);
// beyond the pin only the round knuckles: anything else there sweeps into the other half while it opens
module hinge_clear() translate([-KN_R-G, PIN_R, Z0-1]) cube([2*(KN_R+G), 50, 50]);
// keep each half clear of the other half's knuckle by G; across the 0.3 knuckle gap the clearance closes at 45 deg onto
// this half's own knuckle (no ledge)
// the whole knuckle (round end and its blend to the post) is cleared, not just the round end, so nothing of this half
// is left under or over the straight part of the other knuckle
module other_knuckle_clear(sx) for (k=KN) if (k[2]!=sx) {
  knuckle_seg(k, G);
  if (k[1]<ZT) hull(){ knuckle_seg([k[1]-0.01, k[1], k[2]], G); knuckle_seg([k[1]+G, k[1]+G+0.01, k[2]], 0); }
  else knuckle_seg([k[1]-0.01, k[1]+2, k[2]], G);
  if (k[0]>Z0) hull(){ knuckle_seg([k[0]-G-0.01, k[0]-G, k[2]], 0); knuckle_seg([k[0], k[0]+0.01, k[2]], G); }
  else knuckle_seg([k[0]-2, k[0]+0.01, k[2]], G); }
// screw tab with TAB_CH chamfer round the underside
module tab_shape(x0,x1,y0,y1,z0,z1) hull(){ rrect(x0+TAB_CH, x1-TAB_CH, y0+TAB_CH, y1-TAB_CH, z0, z0+TAB_CH, 2-TAB_CH); rrect(x0, x1, y0, y1, z0+TAB_CH, z1); }
module clamp_half_local(sx) difference(){
  union(){
    difference(){ intersection(){ union(){ clamp_body_profile(); for (a=LUG_A) lug(a-SPLIT); } side(sx); } hinge_clear(); other_knuckle_clear(sx); }
    for (k=KN) if (k[2]==sx) knuckle_seg(k);
    if (sx>0) intersection(){ tab_shape(TAB_X0, 8, SCR[1]-TAB_W/2-20, SCR[1]+TAB_W/2, TAB_Z, TT); clamp_body_profile(); }  // tab runs out to the rim (fills the open recess)
  }
  if (sx<0) rrect(TAB_X0-G, 8+G, SCR[1]-TAB_W/2-20, SCR[1]+TAB_W/2+G, TAB_Z, ZT+1, 2+G);  // recess for P's tab, open to the rim: the tab swings out toward the rim, a wall there would catch it
  translate([0,PIN_R,Z0-1]) cylinder(d=3.4,h=50,$fn=20);                                                       // M3 clearance through the knuckles
  if (sx>0) translate([0,PIN_R,Z0-0.01]) cylinder(d=INS_D,h=INS_L,$fn=20);                                     // hinge insert, from the bed
  if (sx>0) translate([SCR[0],SCR[1],TAB_Z]) cylinder(d=SELF_TAP,h=10,$fn=20);
  if (sx<0) translate([SCR[0],SCR[1],Z0-0.01]) cylinder(d=INS_D,h=INS_L,$fn=20);                               // knob-screw insert, from the bed
  if (sx<0) translate([SCR[0],SCR[1],Z0-1]) cylinder(d=3.4,h=20,$fn=20);
}
module clamp_half(sx) rotate([0,0,SPLIT]) clamp_half_local(sx);
module clamp_open() { clamp_half(-1); rotate([0,0,SPLIT]) translate([0,PIN_R,0]) rotate([0,0,75]) translate([0,-PIN_R,0]) clamp_half_local(1); }
// knob: knurled, chamfered both ends, wider than the tab (18 > 12) so fingers grip past it; sits on the tab (washer optional)
KNOB = [18, 8]; HEAD = [5.3, 3];
module knob() difference(){
  intersection(){
    difference(){ cylinder(d=KNOB[0],h=KNOB[1],$fn=60); for (i=[0:21]) rotate([0,0,i*360/22]) translate([KNOB[0]/2,0,-1]) cylinder(d=2,h=KNOB[1]+2,$fn=8); }
    cylinder(d1=KNOB[0]-1.6,d2=KNOB[0]+20,h=10.8,$fn=60);
    translate([0,0,KNOB[1]-10.8]) cylinder(d1=KNOB[0]+20,d2=KNOB[0]-1.6,h=10.8,$fn=60); }
  translate([0,0,KNOB[1]-HEAD[1]]) cylinder(d=HEAD[0],h=HEAD[1]+1,$fn=30);                                    // head pocket (tight, heat-press)
  translate([0,0,-1]) cylinder(d=3.2,h=30,$fn=20);
}
module knob_placed() rotate([0,0,SPLIT]) translate([SCR[0],SCR[1],TT]) knob();
module bolts() rotate([0,0,SPLIT]) {
  translate([SCR[0],SCR[1],Z0+0.5]) cylinder(d=3,h=TT+KNOB[1]-HEAD[1]-Z0-0.5,$fn=16);                      // knob screw (top threads filed off)
  translate([SCR[0],SCR[1],TT+KNOB[1]-HEAD[1]]) cylinder(d=5.5,h=HEAD[1],$fn=24);
  translate([0,PIN_R,ZT-8]) cylinder(d=3,h=8,$fn=16);                                                     // hinge screw M3 x 8
  translate([0,PIN_R,ZT]) cylinder(d=5.5,h=3,$fn=24);
}
// ---- cage ----
CI = 48; CW = 2.5; CRo = CI + CW; CO = 53;          // glass outline max radius 39.5 -> 8.5 clear
BASE_TOP = -29.3;                                   // 10 mm under the lowest glass point
Z_TOPR = [58, 72]; Z_MID = [15.5, 19.5]; Z_BAND = -23;
module cage_solid() rotate_extrude($fn=160) polygon([[0,BASE_TOP-2],[CO-0.4,BASE_TOP-2],[CO,BASE_TOP-1.6],[CO,BASE_TOP],
  [CRo,BASE_TOP+CO-CRo],[CRo,Z_TOPR[0]-(CO-CRo)],[CO,Z_TOPR[0]],[CO,Z_TOPR[1]-0.6],[CO-0.6,Z_TOPR[1]],[CI+0.6,Z_TOPR[1]],
  [CI,Z_TOPR[1]-0.6],[CI,BASE_TOP],[0,BASE_TOP]]);
N = 28; P = 2*PI*(CI+CW/2)/N; STRUT = 2; HD = (P - STRUT*sqrt(2))/2;
module diamond(a, z) rotate([0,0,a]) translate([CI+CW/2,0,z]) rotate([0,90,0]) cylinder(r=HD,h=CW+4,center=true,$fn=4);
LAT_TOP = Z_TOPR[0] - (CO-CRo) - 1;
module lattice_holes() for (j=[0:40]) let(z = Z_BAND + 1 + HD + j*P/2)
  if (z + HD < LAT_TOP && (z + HD < Z_MID[0] - 1 || z - HD > Z_MID[1] + 1)) for (i=[0:N-1]) diamond((i + (j%2)/2) * 360/N, z);
RUN = [LUG_Z[0]-0.15, LUG_Z[1]+0.15];
module bayonet_slots() for (a=LUG_A) {
  arc_block(a-60, LUG_W+2, CI-1, LUG_R+1, RUN[0], Z_TOPR[1]+1);          // vertical entry, open at the top edge
  arc_block(a-30, 60+LUG_W+2, CI-1, LUG_R+1, RUN[0], RUN[1]);           // 60 deg run
}
// base: radiating staggered diamond lattice, 2 mm struts like the wall. NB diamonds per ring; ring spacing = half the
// tangential pitch, so the diamonds grow outward. Solid hub (r < ~16) and solid rim under the flare.
NB = 20; BASE_R0 = 12; BASE_RMAX = 45;
function base_r(k) = k == 0 ? BASE_R0 : base_r(k-1) * (1+PI/NB);   // repeated multiply, not pow(): pow() can round differently on Windows and Linux, and CI compares STL bytes
BASE_RS = [for (k=[0:20]) let(r = base_r(k), hd = (2*PI*r/NB - STRUT*sqrt(2))/2) if (hd >= 1.4 && r + hd <= BASE_RMAX) [k, r, hd]];
module base_holes() for (e=BASE_RS) let(k=e[0], r=e[1], hd=e[2])
  for (i=[0:NB-1]) rotate([0,0,(i + (k%2)/2)*360/NB]) translate([r,0,BASE_TOP-3]) linear_extrude(height=4) polygon([[-hd,0],[0,hd],[hd,0],[0,-hd]]);
module cage() difference(){ cage_solid(); lattice_holes(); bayonet_slots(); base_holes(); }
module cslab() translate([-400,-1.5,-400]) cube([800,3,800]);
module half() translate([-400,0,-400]) cube([800,400,800]);
echo(radial_clear = CI - 39.5, base_clear = (-19.3) - BASE_TOP, flange_over_glass = Z0 - 59, bore_d = 2*BR);
assert(CI - 39.5 >= 8); assert(Z0 - 59 >= 4); assert(PIN_R + KN_R <= FL_R); assert(INS_L <= HM - Z0); assert(INS_L <= TAB_Z - Z0); assert(FL_R - PIN_R <= KN_R + G);

if (part=="clamp_p") clamp_half(1);
if (part=="clamp_n") clamp_half(-1);
if (part=="clamp_open") clamp_open();
if (part=="bolts") bolts();
if (part=="knob") knob_placed();
if (part=="knob_print") knob();
if (part=="cage") cage();
if (part=="cage_half") intersection(){ cage(); half(); }
if (part=="c_cage") intersection(){ cage(); cslab(); }
if (part=="c_clamp") intersection(){ union(){ clamp_half(1); clamp_half(-1); } cslab(); }
if (part=="s_clamp") intersection(){ union(){ clamp_half(1); clamp_half(-1); } rotate([0,0,SPLIT]) translate([-400,-20-1.5,-400]) cube([800,3,800]); }
// self-check: half P swung ANG deg about the pin must not intersect half N (empty result = clear)
ANG = 0;
if (part=="hinge_check") intersection(){ clamp_half(-1); rotate([0,0,SPLIT]) translate([0,PIN_R,0]) rotate([0,0,ANG]) translate([0,-PIN_R,0]) clamp_half_local(1); }
// ---- print placements (render targets in src/*.scad call these) ----
module clamp_p_print() translate([0,0,-Z0]) clamp_half(1);   // P on its flat underside; supports under the tab and nothing else
module clamp_n_print() translate([0,0,-Z0]) clamp_half(-1);  // N on its flat underside; supports under the upper knuckle
module knob_print() knob();                                  // head pocket up
module cage_print() translate([0,0,-(BASE_TOP-2)]) cage();   // upright, base on the bed
// ---- test coupons ----
module wedge(a0, a1, r0, r1, z0, z1) translate([0,0,z0]) rotate([0,0,a0]) rotate_extrude(angle=a1-a0, $fn=160) translate([r0,0]) square([r1-r0, z1-z0]);
// test_p / test_n: hinge corner (with P's lug at local 75 deg) and screw corner of each half, cut out and joined into one
// piece by closing the y span between them (same x-z section at both cuts, so the scarf runs straight through).
TC_X = [-21, 19];
TC_H = [RELAX_Y0, 60];               // hinge corner, out past the rim (includes the lug)
TC_T = [-60, -24];                // screw corner, from past the rim to the cut
TC_GAP = TC_H[0] - TC_T[1];        // y removed between the corners
module tc_box(y) translate([TC_X[0], y[0], 0]) cube([TC_X[1]-TC_X[0], y[1]-y[0], 200]);
module test_coupon(sx) translate([0,0,-Z0]) union(){
  intersection(){ clamp_half_local(sx); tc_box(TC_H); }
  translate([0, TC_GAP, 0]) intersection(){ clamp_half_local(sx); tc_box(TC_T); } }
// test_bore_half: half of the bore ring, 3 mm tall (sizing only); push it onto the post to judge the fit.
module test_bore_half() translate([0,0,-Z0]) intersection(){ clamp_body_profile(); cylinder(r=BR+5,h=200,$fn=96); translate([-50,0,0]) cube([100,50,Z0+3]); }
// test_run: cage top ring around one bayonet (entry, run), 11 mm tall: z 61..72 leaves 1.85 mm under the run.
TR_Z0 = 61;
module test_run() translate([0,0,-TR_Z0]) intersection(){ cage(); wedge(240-60-14, 240+14, 40, 60, TR_Z0, 200); }
if (part=="test_p") test_coupon(1);
if (part=="test_n") test_coupon(-1);
if (part=="test_bore_half") test_bore_half();
if (part=="test_run") test_run();
