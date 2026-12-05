// Torque-arm jig for testing twisted rubber skeins (millimetres). See BENCH_TEST_SKEIN.md.
// Render one part with  -D 'part="block_a"'  (list at the bottom) or run export_skein_jig.sh.
//
// World frame for the assembly: x along the base (shaft axis), y across, z up, base top at z = 0.
// Shaft axis is H_AX above the base. Block A (winding end) is at x = 0, block B (measuring end) at x = L_FREE + 60.
// The winding direction is positive rotation about +x (counter-clockwise looking back from the skein toward block A).
// Parts are modelled in print orientation (flat on the bed); `rot_yz()` places a flat part into the assembly.

part   = "assembly";
$fn    = 48;

H_AX   = 40;          // shaft axis height above the base
L_FREE = 250;         // skein free length (hook pin to hook pin)
ARM_L  = 100;         // torque arm length, shaft axis to contact point
SH_D   = 6;           // steel rod 6 mm
BORE   = SH_D + 0.4;  // printed bearing bore
M3_CL  = 3.4;  M4_CL = 4.4;
TH     = 6;           // plate thickness

// ---- involute gear at module 1 (the counter) ----------------------------------------------------------
GM = 1;  GPA = 20;  GBL = 0.2;
function inv(a) = tan(a) - a*PI/180;
function rot2(p,a) = [p[0]*cos(a)-p[1]*sin(a), p[0]*sin(a)+p[1]*cos(a)];
function fl_th(r,rp,rb,T) = 90/T - (inv(acos(rb/r)) - inv(acos(rb/rp)))*180/PI - GBL*90/(PI*rp);
function tooth(T) = let(rp=GM*T/2, rb=rp*cos(GPA), ra=rp+GM, rr=rp-1.25*GM, r0=max(rb,rr+0.01), n=6,
    th0=fl_th(r0,rp,rb,T),
    Lp=[for(i=[0:n]) let(r=r0+(ra-r0)*i/n, th=fl_th(r,rp,rb,T)) [r*cos(-th), r*sin(-th)]],
    Rp=[for(i=[n:-1:0]) let(r=r0+(ra-r0)*i/n, th=fl_th(r,rp,rb,T)) [r*cos(th), r*sin(th)]])
    concat([[rr*cos(-th0), rr*sin(-th0)]], Lp, Rp, [[rr*cos(th0), rr*sin(th0)]]);
module gear2d(T) {
  rr = GM*T/2 - 1.25*GM;
  circle(r=rr+0.05, $fn=max(24,T));
  polygon([for(i=[0:T-1]) for(p=tooth(T)) rot2(p, i*360/T)]);
}

COUNT_C = (10 + 100) * GM / 2 + 0.7;      // dial axle is 55.7 mm from the shaft (0.7 mm of clearance for printing), straight up


// ---- block A: winding end. Plate with the shaft bearing, the dial axle and the pawl pivot ---------------
// Printed flat on its back. Local x = across the base, y = up, z = along the shaft axis. Plate z 0..TH, bearing boss z TH..TH+20.
BA_W = 64;  BA_TOP = H_AX + COUNT_C + 12;
module block_a() difference() {
  union() {
    translate([-BA_W/2, 0, 0]) cube([BA_W, BA_TOP, TH]);                       // plate, from the base up
    translate([0, H_AX, 0]) cylinder(d=20, h=TH+20);                           // bearing boss on the skein side
    for (s=[-1,1]) translate([s*(BA_W/2-3), 0, 0]) cube([6, 30, TH+20]);       // foot ribs (flange for screws)
    translate([-BA_W/2, 0, 0]) cube([BA_W, 6, TH+36]);                        // base flange (stands on the base, screws down)
  }
  translate([0,H_AX,-1]) cylinder(d=BORE, h=TH+22, $fn=32);                    // shaft A
  translate([0,H_AX+COUNT_C,-1]) cylinder(d=4.4, h=TH+6, $fn=24);              // dial axle (4 mm rod)
  translate([24, H_AX+16, -1]) cylinder(d=M4_CL, h=TH+2, $fn=24);               // pawl pivot (M4 bolt), on the crank side
  for (x=[-BA_W/2+10, BA_W/2-10]) translate([x, -1, TH+18]) rotate([-90,0,0]) cylinder(d=M4_CL, h=8, $fn=20);   // base screws through the flange
}

// ---- block B: measuring end. Plate with a long sliding bore --------------------------------------------
module block_b() difference() {
  union() {
    translate([-BA_W/2, 0, 0]) cube([BA_W, H_AX+22, TH]);
    translate([0, H_AX, 0]) cylinder(d=20, h=TH+40);                           // long boss so the shaft can slide and stay square
    translate([-BA_W/2, 0, 0]) cube([BA_W, 6, TH+36]);                        // base flange
    for (s=[-1,1]) translate([s*(BA_W/2-3), 0, 0]) cube([6, 30, TH+20]);
  }
  translate([0,H_AX,-1]) cylinder(d=BORE, h=TH+42, $fn=32);
  // slotted base screws (the block slides along the base to set the skein length)
  for (x=[-BA_W/2+10, BA_W/2-10]) translate([x, -1, TH+18]) rotate([-90,0,0]) cylinder(d=M4_CL, h=8, $fn=20);
}

// ---- hook collar: slides on the shaft end; M3 grub screw holds it; a 3 mm pin through the cross hole is the skein hook ---
module hook_collar() difference() {
  cylinder(d=16, h=16, $fn=40);
  translate([0,0,-1]) cylinder(d=BORE, h=18, $fn=32);
  translate([0,0,11]) rotate([0,90,0]) cylinder(d=M3_CL, h=12, $fn=16);                   // grub screw, +x
  translate([5.5,-1.7,9.4]) cube([5,3.4,3.2]);                                             // nut slot
  translate([0,0,4]) rotate([90,0,0]) cylinder(d=3.2, h=20, center=true, $fn=20);          // cross hole for the 3 mm hook pin
}

// ---- crank handle on shaft A -------------------------------------------------------------------------
module crank() difference() {
  union() {
    cylinder(d=18, h=14, $fn=40);
    hull() { cylinder(d=14, h=6, $fn=40); translate([0,70,0]) cylinder(d=12, h=6, $fn=40); }
    translate([0,70,0]) cylinder(d=12, h=6);
  }
  translate([0,0,-1]) cylinder(d=BORE, h=16, $fn=32);
  translate([0,70,-1]) cylinder(d=M4_CL, h=8, $fn=20);                                      // M4 bolt as a handle
  translate([0,0,9]) rotate([0,90,0]) cylinder(d=M3_CL, h=14, $fn=16);                     // grub screw
  translate([7,-1.7,7.4]) cube([5,3.4,3.2]);
  // arrow showing the winding direction (counter-clockwise looking from the skein side)
}

// ---- ratchet wheel (24 teeth, free rotation counter-clockwise in this view), pawl ---------------------
R_RAT = 22;  N_RAT = 24;
module ratchet_wheel() difference() {
  union() {
    linear_extrude(6) mirror([1,0]) polygon(concat([for (i=[0:N_RAT-1]) each [rot2([R_RAT-5,0], i*360/N_RAT+2), rot2([R_RAT,0], i*360/N_RAT+360/N_RAT-2)]]));   // mirrored so the wheel turns freely counter-clockwise
    cylinder(d=14, h=6);
  }
  translate([0,0,-1]) cylinder(d=BORE, h=8, $fn=32);
  translate([0,0,3]) rotate([0,90,0]) cylinder(d=M3_CL, h=14, $fn=16);
  translate([5,-1.7,1.4]) cube([5,3.4,3.2]);
}
PAWL_P = [24, 16];                                     // relative to the shaft axis (u across, v up) as in block_a; its tip rests on the wheel's tooth tips at 78.7 degrees and the pawl's own weight seats it (keep the jig upright)
module hold_pawl() linear_extrude(6) difference() {
  hull() { circle(r=5); translate([-19.4,7.2]) circle(r=1.6); }
  circle(d=M4_CL);
}

// ---- counter: 10 tooth pinion on shaft A, 100 tooth dial with 10 marks (one mark = one turn) -------------
module count_pinion() difference() {
  union() { linear_extrude(6) gear2d(10); cylinder(d=10, h=10); }
  translate([0,0,-1]) cylinder(d=BORE, h=12, $fn=32);
  translate([0,0,8]) rotate([0,90,0]) cylinder(d=M3_CL, h=12, $fn=16);
}
module count_dial() difference() {
  union() { linear_extrude(6) gear2d(100); }
  translate([0,0,-1]) cylinder(d=4.4, h=8, $fn=24);
  for (k=[0:4]) rotate(k*72+18) translate([30,0,-1]) cylinder(r=9, h=8, $fn=32);          // lightening holes
  for (k=[0:9]) rotate(k*36) translate([38, -(k==0?1.2:0.6), 5.4]) cube([k==0?10:6, k==0?2.4:1.2, 1]);   // marks; the long one is zero
}

// ---- torque arm on shaft B. The arm lies horizontal along -y; the underside of its rounded tip rests on the scale pad, ARM_L from the shaft axis ---
module torque_arm() difference() {
  union() {
    cylinder(d=18, h=14, $fn=40);
    hull() { cylinder(d=12, h=6, $fn=40); translate([0,ARM_L,0]) cylinder(d=10, h=6, $fn=40); }
    translate([0,ARM_L,0]) cylinder(d=10, h=6);
  }
  translate([0,0,-1]) cylinder(d=BORE, h=16, $fn=32);
  translate([0,0,9]) rotate([0,90,0]) cylinder(d=M3_CL, h=14, $fn=16);
  translate([7,-1.7,7.4]) cube([5,3.4,3.2]);
}

// ---- scale pad: sits on the kitchen scale; the arm foot rests on it ------------------------------------
module scale_pad() difference() { cube([90, 24, 5]); translate([45,12,5-0.8]) cylinder(d=0.1, h=1); }
// ---- rest post: holds the arm up between readings --------------------------------------------------------
module rest_post() difference() { union() { cube([20, 20, 30]); translate([-10,0,0]) cube([40, 20, 5]); }
  translate([-5,10,-1]) cylinder(d=M4_CL, h=7, $fn=20); translate([25,10,-1]) cylinder(d=M4_CL, h=7, $fn=20); }

// ---- skein loop jig: two pegs set the free length; the strip is wound around them ---------------------
PEG_X = [15, 115, 165, 215, 265, 315];
module loop_jig() difference() {
  hull() { translate([0,0,0]) cylinder(d=36, h=8); translate([330,0,0]) cylinder(d=36, h=8); }
  for (x=PEG_X) translate([x,0,-1]) cylinder(d=6.4, h=10, $fn=24);
  for (x=[-6, 336]) translate([x,0,-1]) cylinder(d=M4_CL, h=10, $fn=20);
}

// ---- assembly (for a picture; positions are approximate) -------------------------------------------------
module rot_yz() rotate([90,0,90]) children();       // local (u,v,w) -> world (y,z,x)
module assembly() {
  XB = L_FREE + 60;
  module back(x0, v=H_AX, u=0) translate([x0,0,0]) rot_yz() translate([u,v,0]) children();
  color("lightgray") translate([-60,-120,-12]) cube([XB+170, 240, 12]);                       // plywood base
  color("silver") rot_yz() block_a();
  color("silver") translate([XB,0,0]) rot_yz() block_b();
  color("dimgray") translate([-34,0,H_AX]) rotate([0,90,0]) cylinder(d=SH_D, h=34+40);        // shaft A
  color("dimgray") translate([XB-30,0,H_AX]) rotate([0,90,0]) cylinder(d=SH_D, h=200);        // shaft B
  color("orange") translate([34,0,H_AX]) rotate([0,90,0]) hook_collar();
  color("orange") translate([XB-30,0,H_AX]) rotate([0,90,0]) hook_collar();
  color("black") translate([34+4,-14,H_AX]) rotate([-90,0,0]) cylinder(d=3, h=28);
  color("black") translate([XB-30+4,-14,H_AX]) rotate([-90,0,0]) cylinder(d=3, h=28);
  color("burlywood") translate([34+16, 0, H_AX]) rotate([0,90,0]) cylinder(d=10, h=XB-30-34-16, $fn=24);   // skein (rough)
  color("gold") back(-6) count_pinion();
  color("goldenrod") back(-6, H_AX+COUNT_C) count_dial();
  color("steelblue") back(-14) ratchet_wheel();
  color("crimson") back(-14, H_AX+16, 24) rotate(0) hold_pawl();
  color("tomato") translate([-28,0,0]) rot_yz() translate([0,H_AX,0]) crank();
  color("tomato") translate([XB+6+40+55,0,0]) rot_yz() translate([0,H_AX,0]) rotate(90) torque_arm();
  color("silver") translate([XB+60,-ARM_L-45,H_AX-10]) cube([90,24,5]);                       // scale pad (on the kitchen scale)
  color("dimgray") translate([XB+30,-ARM_L-70,0]) cube([140,60,H_AX-14]);                     // the kitchen scale, roughly
}

if      (part=="block_a")      block_a();
else if (part=="block_b")      block_b();
else if (part=="hook_collar")  hook_collar();
else if (part=="crank")        crank();
else if (part=="ratchet_wheel") ratchet_wheel();
else if (part=="hold_pawl")    hold_pawl();
else if (part=="count_pinion") count_pinion();
else if (part=="count_dial")   count_dial();
else if (part=="torque_arm")   torque_arm();
else if (part=="scale_pad")    scale_pad();
else if (part=="rest_post")    rest_post();
else if (part=="loop_jig")     loop_jig();
else if (part=="assembly")     assembly();
