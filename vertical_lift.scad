// Lift-to-release trap for the vertical tunnel (millimetres). The hammer SLIDES on its hinge shaft as well as swinging.
//   STEEL HAMMER: one strip of 4 x 25 mm flat, profiled and bent into a U. The web is the killing bar (25 wide, 70 tall) and the two legs are the arms.
//   Each leg has a 6.4 mm hole, so the hammer is pinned to the hinge shaft in two places, one at the bottom and one at the top. The shaft is a 6 mm steel rod.
//   - A compression spring above the hub pushes the hammer DOWN the post (about 8 N).
//   - A skein or spring (not modelled yet) drives the swing. Two hooks are modelled: one on the arm, one on the base.
//   - A lug under the arm drops into a recess in the floor at the cocked angle. The catch wall takes the drive load across a 2.5 x 8 mm face. No pin takes it.
//   - A ROCKER under the floor has the PAD (level with the floor) on one end and a LIFTER on the other. The lifter forms the bottom of the recess.
//     Treading on the pad lifts the lifter, which lifts the hammer 2.7 mm, so the lug clears the catch wall and the drive spring slams the bar shut.
//   - After the strike the lug rides on the floor (the hub is 2.5 mm up the post). Turning the bar back against the drive, the lug comes over the recess,
//     the axial spring drops it in and the trap is set. Nothing else is needed.
// World frame as vertical_hammer.scad: x across the tunnel, y out from the board, z up the post. Render one part with -D 'part="name"'.
include <vertical_hammer.scad>
part = "none";
$fn = 40;

FL_X = [-150, -92];  FL_Y = [6, 60];  FL_Z = [-62, -44];       // floor plate, top at z -44
SKIN = -45.8;                                                       // underside of the top skin over the cavities
// ---- shaft and hammer travel ----
POST_D = 6;
RIDE = 2.5;  LIFT = 2.8;                                           // hammer height above the set position: riding on the floor, and lifted clear by the rocker
// ---- lug and recess (in the arm's own frame: x tangential, y radial) ----
LUG_R = 34;  LUG_T = 6;  LUG_L = 8;  LUG_Z = [-46.5, -42];
POCKET = [-9.5, 3.1];  POCKET_R = [LUG_R-4.7, LUG_R+4.7];          // catch wall at +3.1: the lug's +x face is at +3, so 0.1 mm of play
LIFTER = [-8.9, 1.8];  LIFTER_R = [LUG_R-4.5, LUG_R+4.5];
module arm_frame(phi) translate([HX,HY,0]) rotate(-phi) children();
// ---- rocker: see-saw about a pin along y ----
XPV = -134;  ZPV = -48.7;                                          // pivot line
PAD = [[-118,-100],[9.5,27]];                                      // pad, x and y
RK_ANG = 18;                                                        // lifter up by about 2.8 mm; the pad goes down about 7 mm at its centre
module rocker_at(p=0) translate([XPV,0,ZPV]) rotate([0,p*RK_ANG,0]) translate([-XPV,0,-ZPV]) children();

module hook_peg(x,y) translate([x,y,-44.01]) { cylinder(d=5, h=18); translate([0,0,18]) cylinder(d=8, h=2); }
ANCHOR = [-96, 62];

SHAFT_Z = [-54, 44];                                                // 6 mm steel rod, pressed 10 mm into the floor and ending in the roof
COLLAR_Z = [38, 41];                                                // collar or E-clip on the shaft, the top seat of the spring
module shaft() translate([HX,HY,SHAFT_Z[0]]) cylinder(d=POST_D, h=SHAFT_Z[1]-SHAFT_Z[0]);
BOSS = [-97.1, 10.5];                                               // stop boss: the closed leg lands against it
module cavities() {
  translate([XPV-3.2, 20.5, -52.5]) cube([6.4, 36, SKIN+52.5]);                                // spine channel under the skin
  translate([-134.7,9,-61.5]) cube([134.7-98.5, 19.5, 61.5+SKIN]);  // under the pad, deep
  translate([PAD[0][0]-0.4, PAD[1][0]-0.4, -61.5]) cube([PAD[0][1]-PAD[0][0]+0.8, PAD[1][1]-PAD[1][0]+0.8, 17.6]);  // pad slot, open at the top
  translate([-139.5, 44.5, -51]) cube([8.2, 11, SKIN+51]);                                      // neck
  arm_frame(PHI_END) translate([POCKET[0], POCKET_R[0], -50.5]) cube([POCKET[1]-POCKET[0], POCKET_R[1]-POCKET_R[0], 7]);   // recess, open at the top
  translate([XPV, 21, ZPV]) rotate([-90,0,0]) cylinder(d=3, h=41, $fn=20);                   // pin hole, from the back of the plate
}
module base_all() {
  difference() {
    union() {
      translate([FL_X[0],FL_Y[0],FL_Z[0]]) cube([FL_X[1]-FL_X[0],FL_Y[1]-FL_Y[0],FL_Z[1]-FL_Z[0]]);
      translate([-108,60,FL_Z[0]]) cube([16,8,18]);                                         // tab for the drive-spring anchor
      translate([-124,FL_Y[0],FL_Z[0]]) cube([32,3,32]);                                    // flange against the board, to z -30
    }
    cavities();
    translate([HX,HY,-54]) cylinder(d=POST_D, h=10.01);                                 // socket for the shaft
    for (x=[-118,-98]) translate([x,0,-37]) rotate([-90,0,0]) cylinder(d=3.4, h=20, $fn=16);   // M3 through the board
  }
  translate([BOSS[0],BOSS[1],-44.01]) cylinder(d=6, h=12);                                // stop boss where the leg lands
  hook_peg(ANCHOR[0], ANCHOR[1]);
}
module p_rocker() difference() {
  union() {
    translate([PAD[0][0],PAD[1][0],-48]) cube([PAD[0][1]-PAD[0][0], PAD[1][1]-PAD[1][0], 4]);            // pad, top at z -44
    translate([-134,PAD[1][0],-50.7]) cube([17, PAD[1][1]-PAD[1][0], 4]);                            // plate under the skin
    translate([XPV,21,ZPV]) rotate([-90,0,0]) cylinder(d=5.4, h=34, $fn=24);                                      // spine
    translate([-138,45,-50.5]) cube([6.5,10,2.5]);                                                       // neck
    arm_frame(PHI_END) translate([LIFTER[0], LIFTER_R[0], -50.5]) cube([LIFTER[1]-LIFTER[0], LIFTER_R[1]-LIFTER_R[0], 4]);   // lifter, top at z -46.5
  }
  translate([XPV, 20, ZPV]) rotate([-90,0,0]) cylinder(d=3.2, h=40, $fn=20);
}
LEG_Z = [[-42,-38],[24,28]];                                          // lower and upper leg, 4 mm steel
STRAP_W = 25;  STRAP_T = 4;
module leg2d() difference() {                                         // profiled flat: hub r9 (flat on the board side), widening to 25 at the bar
  hull() { intersection() { circle(r=9); translate([-9,-5.5]) square([18,30]); } translate([-STRAP_W/2,30]) square([STRAP_W, LA+STRAP_T/2-30]); }
  circle(d=6.4);
}
module p_hammer() {
  for (z=LEG_Z) translate([0,0,z[0]]) linear_extrude(z[1]-z[0]) difference() { leg2d(); if (z[0]<0) translate([0,27]) circle(d=5, $fn=20); }   // hook hole in the lower leg only
  translate([-STRAP_W/2, LA-STRAP_T/2, -42]) cube([STRAP_W, STRAP_T, 70]);                          // web = killing bar
  translate([-LUG_T/2, LUG_R-LUG_L/2, LUG_Z[0]]) cube([LUG_T, LUG_L, LUG_Z[1]-LUG_Z[0]+0.01]);   // lug: a welded steel block (or a tab bent down from the leg)
}
module collar() difference() { translate([HX,HY,COLLAR_Z[0]]) cylinder(d=14, h=3); translate([HX,HY,COLLAR_Z[0]-1]) cylinder(d=6, h=5); }
module hammer_w(phi, h=0) translate([0,0,h]) translate([HX,HY,0]) rotate(-phi) p_hammer();

// flat pattern of the strap (2D, for the laser or the saw): lower leg, web and upper leg in one line. Bend lines at y = 54 and y = 124 (no bend allowance added).
module flat_strap() {
  difference() {
    union() {
      difference() { leg2d(); translate([0,27]) circle(d=5, $fn=20); }
      translate([-STRAP_W/2, LA+STRAP_T/2-0.01]) square([STRAP_W, 70.02]);
      translate([0, 2*(LA+STRAP_T/2)+70]) mirror([0,1]) leg2d();
    }
  }
}
PHI = PHI_END;  H = 0;  P = 0;
if      (part=="kbase")   base_all();
else if (part=="khammer") p_hammer();
else if (part=="krocker") p_rocker();
else if (part=="kflat")   flat_strap();
else if (part=="kshaft")  shaft();
else if (part=="kcollar") collar();
else if (part=="kc_hammer_shaft") intersection() { hammer_w(PHI,H); shaft(); }
else if (part=="kc_hammer_base")   intersection() { hammer_w(PHI,H); base_all(); }
else if (part=="kc_hammer_rocker") intersection() { hammer_w(PHI,H); rocker_at(P) p_rocker(); }
else if (part=="kc_rocker_base")   intersection() { rocker_at(P) p_rocker(); base_all(); }
else if (part=="kassembly") { color("seagreen") base_all(); color("gold") rocker_at(P) p_rocker(); color("orangered") hammer_w(PHI,H); color("grey") shaft(); color("grey") collar(); }
