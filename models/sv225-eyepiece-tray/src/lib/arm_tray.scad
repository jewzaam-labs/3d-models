// SV225 arm eyepiece tray: parameters and modules. Rendered by ../tray.scad and ../back_plate.scad (use <lib/arm_tray.scad>).
// Hangs a 2 x 2" + 3 x 1.25" tray from the Svbony SV225 fork arm: the slab runs through the middle of a clamp plate on the arm front face,
// the slab rear face bears on the arm face; a short back plate clamps from behind, M5x40 bolts pass through the two slots (heads front, nuts trapped in the back plate).
// Arm measurements (user): width 78.12, strips 8.3, slots 26.5 x 112, plate 22.5 thick, leaning 45 deg. Screws and rear hardware: from a photo (+-10%).
// Parameters (mm): a arm angle from vertical; pt arm thickness; arm_w/strip/gap/slot_l arm slots; cl,cw,wt clamp plate length/width/front thickness; bp back plate;
// rows bolt rows along the slots (u from the slot centre, + toward the arm top); bolt/nut_af/nut_h/head_d/head_h M5 hole, nut, socket head;
// t,rim,d2,d1,p2,p1 slab thickness, rim, 2" and 1.25" hole diameters and positions; ys0 slab rear face (flush with the arm face); y2,y1 hole rows.
a = 45; pt = 22.5; arm_w = 78.12; strip = 8.3; gap = 26.5; slot_l = 112;
cw = arm_w; cl = 112; wt = 6; bp = 8;           // plates: full arm width and slot length; front plate y -6..0
rows = [38,52];                                 // bolt rows along the slots (u from the slot centre, +u = toward the arm top). Chosen so every head is >= 12 mm above the slab and the rear plate stays clear of the hardware behind the arm
bolt = 5.7; nut_af = 8.4; nut_h = 5.1; head_d = 8.5; head_h = 5;   // M5 socket head 8.5 x 5
t = 15; rim = 6; d2 = 54; d1 = 34; p2 = 55; p1 = 48;
ys0 = -6;                                       // slab rear face flush with the arm front face
y2 = ys0 + rim + d2/2 + 12; y1 = y2 + 58;        // +12: eyepiece shoulders stay clear of the bolt heads
bw = strip/2 + gap/2;
Zs = t/2;                                       // slab centred on the plate centre
$fn = 64;

module A() { multmatrix([[-sin(a),cos(a),0,0],[0,0,1,-6],[cos(a),sin(a),0,0],[0,0,0,1]]) children(); }   // x=u along arm, y=w across, z=n out of front face
module tdrop(d,h) { rotate([90,0,0]) linear_extrude(h) union() { circle(d=d); rotate(45) square(d/2*0.999); } }   // horizontal hole, point up (rulebook 2.2)
module hull2d(ys) { hull() { for (x=[-p2,p2]) translate([x,y2]) circle(d=d2); for (x=[-p1,0,p1]) translate([x,y1]) circle(d=d1); translate([-p2-27,ys]) square([2*(p2+27),10]); } }
module slab() { translate([0,0,Zs-t]) linear_extrude(t) difference() {
  offset(r=rim) hull2d(ys0+rim);   // rim all round the holes; rear edge lands exactly on ys0 (flush with the arm face)
  for (x=[-p2,p2]) translate([x,y2]) circle(d=d2); for (x=[-p1,0,p1]) translate([x,y1]) circle(d=d1); } }
module plate() { A() translate([-cl/2,-cw/2,0]) cube([cl,cw,wt]); }
function bx(s,u) = -sin(a)*u + cos(a)*s*bw;
function bz(s,u) = cos(a)*u + sin(a)*s*bw;
module bolt_holes() { for (s=[-1,1], k=rows) translate([bx(s,k), -6+wt+1, bz(s,k)]) tdrop(bolt, wt+2); }
module upper() { intersection() { plate(); translate([-300,-20,Zs-t]) cube([600,40,600]); } }     // plate above the slab bottom plane
module partA() { difference() { union() { slab(); upper(); } bolt_holes(); } }
module partC() { difference() { A() translate([rows[0]-12,-cw/2,-pt-bp]) cube([rows[1]-rows[0]+20,cw,bp]);   // rear plate only over the free upper part of the slots
  for (s=[-1,1], k=rows) A() { translate([k,s*bw,-pt-bp-1]) cylinder(d=bolt,h=bp+2); translate([k,s*bw,-pt-bp-1]) cylinder(d=nut_af/cos(30),h=nut_h+1,$fn=6); } } }
module arm() { A() translate([0,0,-pt+0.02]) linear_extrude(pt-0.04) difference() {
  hull() { translate([-105+arm_w/2,0]) circle(d=arm_w); translate([135-arm_w/2,0]) circle(d=arm_w); }   // outline from the photo: ends about -105 and +135 from the slot centre (lower end is cut off in the photo)
  for (s=[-1,1]) hull() for (e=[-1,1]) translate([e*(slot_l/2-gap/2),s*bw]) circle(d=gap); } }
module heads() { for (s=[-1,1], k=rows) translate([bx(s,k), -6+wt, bz(s,k)]) rotate([-90,0,0]) cylinder(d=head_d,h=head_h); }
module bolts(l=80) { for (s=[-1,1], k=rows) A() translate([k,s*bw,-l/2]) cylinder(d=5,h=l); }
module obst_screws() { for (p=[[70,0],[106,-20],[106,20],[-87,0]]) A() translate([p[0],p[1],0]) cylinder(d=11,h=4); }   // arm-face screws measured from the photo
module obst_rear() { A() translate([-130,-arm_w/2,-pt-40]) cube([130-22,arm_w,40]); }   // hardware behind the lower arm (visible through the slot ends): assumed 40 mm deep, starts 22 mm below the slot centre
module eyepieces() { for (x=[-p2,p2]) translate([x,y2,Zs]) { cylinder(d=62,h=110); translate([0,0,-45]) cylinder(d=50.8,h=46); }
  for (x=[-p1,0,p1]) translate([x,y1,Zs]) { cylinder(d=46,h=90); translate([0,0,-35]) cylinder(d=31.75,h=36); } }

// ---- render targets (called from the top-level files) ----
cl_c = rows[1]-rows[0]+20;
module print_tray() { translate([0,0,-(Zs-t)]) partA(); }                // slab flat on the bed, plate rising from it
module print_back() { difference() { cube([cl_c,cw,bp]); for (s=[-1,1], k=rows) { translate([k-(rows[0]-12),cw/2+s*bw,-1]) cylinder(d=bolt,h=bp+2); translate([k-(rows[0]-12),cw/2+s*bw,bp-nut_h]) cylinder(d=nut_af/cos(30),h=nut_h+1,$fn=6); } } }   // nut pockets up
module scene() { color("khaki") partA(); color("orange") partC(); %arm(); color("steelblue",0.3) eyepieces(); color("gray") heads(); %bolts(); color("black") obst_screws(); color("red",0.25) obst_rear(); }
