// Two-moulding self-setting trap for the vertical tunnel (millimetres). Made to be moulded, not machined: no loose pins, springs or screws.
//   1. BASE: floor plate + flange for the board + hinge post with a snap head + stop boss + a trip TONGUE, a flat cantilever beam cut into the floor.
//      The tongue is its own spring. A moulded tooth stands up from it into a blind hole in the underside of the hammer hub and holds the bar cocked.
//      Its far end is the pad, level with the floor. Pressing the pad bends the tongue down, the tooth leaves the hole and the bar falls.
//   2. HAMMER: arm, hub and killing bar in one piece. The hub snaps over the post; its underside has the tooth hole.
// SELF-SETTING: after the fall the flat underside of the hub holds the tooth (and the tongue) down. When the bar is lifted back to the cocked angle the hole comes
// round over the tooth and the tongue springs up, so the trap is set again. Nothing else is needed, so a hand or the clockwork can lift the bar.
// World frame as vertical_hammer.scad: x across the tunnel, y out from the board, z up the post. Render one part with -D 'part="name"'.
include <vertical_hammer.scad>
part = "none";
$fn = 40;

// ---- floor and post ----
FL_X = [-150, -92];  FL_Y = [6, 30];  FL_Z = [-55, -44];   // floor plate, 11 mm thick, top at z -44
POST_D = 6;  COLLAR_D = 8;  COLLAR_Z = [-44, -42];          // hub rests on the collar
POST_TOP = -33;  HEAD_D = 7.4;                              // snap head: lip at z -36 (the top of the arm), chamfer above
SLOT_W = 1.6;  SLOT_DEPTH = 7;                              // slot across the head so that it squeezes through the 6.4 mm bore
BOSS_D = 7.4;                                                // stop boss where the arm lands (replaces the stop pins), at PIN_XY

// ---- tongue (all in the floor, z -47..-44 is the top skin) ----
TG_Z = [-47, -44];
module tongue2d() difference() {
  union() {
    translate([-147.4, 8])   square([13.1, 3.6]);              // beam from the root to the head, passes the post on the board side
    translate([-135.2, 8])   square([7.2, 7]);                 // head, carries the tooth
    translate([-128, 9.5])   square([12, 17.5]);                // pad, 12 x 17.5, outside the circle swept by the hub and clear of the flange (y 6..9)
  }
  translate([HX,HY]) circle(r=4.3);                            // keeps the head clear of the collar
}
TOOTH_D = 3.4;  HOLE_D = 3.8;  HOLE_DEPTH = 2.5;
LP_R = 6;  LP_ANG = -40;  LP_TOUCH = 0.19;                   // hole position in the arm's own frame, and its turn past the tooth (holds with no play)
LOC = [LP_R*cos(LP_ANG), LP_R*sin(LP_ANG)];
TOOTH_W = [HX + LOC[0]*cos(-PHI_END) - LOC[1]*sin(-PHI_END), HY + LOC[0]*sin(-PHI_END) + LOC[1]*cos(-PHI_END)];   // tooth position, world
TONGUE_AX = [-147.4, -44];                                  // the tongue bends about this line (along y)
TONGUE_STOP = atan(2.9 / (TOOTH_W[0] - TONGUE_AX[0]));        // 2.9 mm of tooth travel (the release needs 2.5)

module tooth() translate([TOOTH_W[0],TOOTH_W[1],-44.01]) { cylinder(d=TOOTH_D, h=3.6); translate([0,0,3.6]) cylinder(d1=TOOTH_D, d2=TOOTH_D-1.2, h=0.71); }   // top at z -39.7, 0.2 mm short of the end of the hole (z -39.5)

module post() {
  translate([HX,HY,-44.01]) cylinder(d=COLLAR_D, h=2.01);                         // collar
  translate([HX,HY,-42]) cylinder(d=POST_D, h=6.0);                               // stem up to the lip
  difference() {
    translate([HX,HY,-36]) { cylinder(d=HEAD_D, h=1.2); translate([0,0,1.2]) cylinder(d1=HEAD_D, d2=POST_D-0.6, h=POST_TOP+36-1.2); }
    translate([HX-5,HY-SLOT_W/2,POST_TOP-SLOT_DEPTH]) cube([10,SLOT_W,SLOT_DEPTH+1]);
  }
}
module tongue_shape(h=1) translate([0,0,TG_Z[0]]) linear_extrude(TG_Z[1]-TG_Z[0]) children();

module base_all() difference() {
  union() {
    translate([FL_X[0],FL_Y[0],FL_Z[0]]) cube([FL_X[1]-FL_X[0],FL_Y[1]-FL_Y[0],FL_Z[1]-FL_Z[0]]);
    translate([-124,FL_Y[0],FL_Z[0]]) cube([32,3,25]);                          // flange against the board, to z -30
    post();
    translate([PIN_XY[0],PIN_XY[1],-44.01]) cylinder(d=BOSS_D, h=10);            // stop boss
    tooth();
  }
  // pocket under the tongue, open to the bottom, so the tongue can bend down 6 mm (not under the root)
  intersection() {
    translate([-147.4,0,FL_Z[0]-1]) cube([60,60,20]);
    translate([0,0,FL_Z[0]-1]) linear_extrude(TG_Z[0]-FL_Z[0]+1) offset(r=1.5) tongue2d();
  }
  // slot round the tongue through the top skin (not at the root)
  intersection() {
    translate([-147.4,0,TG_Z[0]-0.01]) cube([40,40,4]);
    translate([0,0,TG_Z[0]-0.01]) linear_extrude(TG_Z[1]-TG_Z[0]+0.02) difference() { offset(r=1.0) tongue2d(); tongue2d(); }
  }
  for (x=[-118,-98]) translate([x,0,-37]) rotate([-90,0,0]) cylinder(d=3.4, h=20, $fn=16);   // M3 through the board
}
module tongue_part() intersection() { base_all(); translate([0,0,-60]) linear_extrude(30) tongue2d(); }   // the moving part of the base (for the checks and the animation)
module base_fixed() difference() { base_all(); translate([0,0,-60]) linear_extrude(30) tongue2d(); }
module tongue_at(p=0) translate([TONGUE_AX[0],0,TONGUE_AX[1]]) rotate([0,p*TONGUE_STOP,0]) translate([-TONGUE_AX[0],0,-TONGUE_AX[1]]) tongue_part();   // p = 1: pressed to its stop

// ---- hammer: one piece ----
module p_snap_hammer() {
  difference() {
    union() {
      translate([0,0,-42]) linear_extrude(ARM_T) arm2d_s();
      translate([-BAR_W/2,LA-BAR_D/2,-42]) cube([BAR_W,BAR_D,BAR_Z[1]-BAR_Z[0]]);        // killing bar, 70 long
    }
    rotate(-LP_TOUCH/LP_R*180/PI) translate([LOC[0],LOC[1],-42.01]) cylinder(d=HOLE_D, h=HOLE_DEPTH+0.01, $fn=24);   // blind hole for the tooth, turned past it
  }
}
module arm2d_s() difference() {                                                   // as the old arm, with the hub bore
  hull() { intersection() { circle(r=9); translate([-9,-5.5]) square([18,30]); } translate([0,LA]) circle(r=ARM_W/2); }
  circle(d=6.4);
}
module hammer_s(phi) translate([HX,HY,0]) rotate(-phi) p_snap_hammer();

PHI = 0;  P = 0;
if      (part=="sbase")    base_all();
else if (part=="shammer") p_snap_hammer();
else if (part=="stongue")  tongue_part();
else if (part=="sfixed")   base_fixed();
else if (part=="sc_hammer_fixed")  intersection() { hammer_s(PHI); base_fixed(); }
else if (part=="sc_hammer_tongue") intersection() { hammer_s(PHI); tongue_at(P); }
else if (part=="sc_tongue_fixed")  intersection() { tongue_at(P); base_fixed(); }
else if (part=="sc_tongue_pocket") intersection() { tongue_at(P); difference() { base_fixed(); translate([-160,0,-70]) cube([14,40,40]); } }   // pressed tongue against the pocket, leaving out the root (a rigid turn overlaps the root, a real beam bends)
else if (part=="sc_hammer_post")  intersection() { hammer_s(PHI); post(); }
else if (part=="sc_hammer_boss")  intersection() { hammer_s(PHI); translate([PIN_XY[0],PIN_XY[1],-44.01]) cylinder(d=BOSS_D, h=10); }
else if (part=="sc_hammer_floor") intersection() { hammer_s(PHI); translate([FL_X[0],FL_Y[0],FL_Z[0]]) cube([FL_X[1]-FL_X[0],FL_Y[1]-FL_Y[0],FL_Z[1]-FL_Z[0]]); }
else if (part=="sassembly") { color("seagreen") base_fixed(); color("gold") tongue_at(0); color("orangered") hammer_s(PHI_END); }
