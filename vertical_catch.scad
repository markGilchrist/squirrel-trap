// Self-resetting bar catch for the VERTICAL tunnel, all inside the killing bar. (millimetres)
// A BUMPER hangs under the bar's lower end and faces the animal, which climbs the post head-on from below. A thin tread rod slides up the bar's animal-facing edge, and its wedge head pushes the slider's pad in 2.5 mm. The nose (lower part) hooks a fixed steel pin that holds the hammer cocked, so pressing the pad frees the pin and the bar falls.
// A FLOOR PLATE on the kill board, hinged at its lower edge and standing 3.3 mm proud at its free edge, is the second trigger: pressing it flat swings a strut on its hinge, which lifts a push rod up the left wall to the bumper (same 2.5 mm stroke).
// Lifting the bar pushes the pin against the nose's ramp, which presses the slider in; the spring pushes it out again behind the pin: the trap has re-set.
// Bar frame: x tangential, y radial outward from the hinge (inner face at y = -6, outer face at +6), z along the bar. Render one part with -D 'part="name"'.
include <vertical_hammer.scad>
part = "none";

BW = 14;  BD = 12;                            // bar section v2 (was 10 x 8): room for the slider
SL_Z   = [-27, 11];                           // slider cavity height (the rods only run outside this: z -44..-28 and 12..30)
SLOT_X = [-4.4, 2.4];                         // slot for the slider web
WIN_PAD  = [[-5.4, 5.4], [-9.4, 9.4]];        // window in the inner face for the pad: x, z
WIN_NOSE = [[-3.2, 1.2], [-26.2, -13.8]];     // window for the nose: x, z
CAV_Y = [-6, 5];                              // cavity from the inner face to 1 mm short of the outer face
WEB_X = [-3, 1];  WEB_Y = [-6.5, 0];          // web of the slider (4 wide); spring sits behind it, y 0 to 5
PAD_X = [-5, 5];  PAD_Z = [-9, 9];  PAD_Y = [-8.5, -6.5];   // pad: 10 x 18 mm, proud of the inner face by 2.5 mm
NOSE_Z = [-26, -14];  NOSE_TIP = -8.5;        // nose height range and tip (y)
ROD_X = [5.2, 7.2];  ROD_Y = [-10.5, -8.7];  ROD_Z = [-49, 14];          // tread rod, slides along z on the right-hand edge of the bar (clear of the pin, stub and pad)
BUMP_X = [-7, 7.2];  BUMP_Y = [-12, -6.3];  BUMP_Z = [-49, -47];         // bumper plate facing down the tunnel, 5 mm below the lower arm; stroke 2.5 leaves 0.5 mm below the steel rod end
HEAD_X = [-4, 7.2];  HEAD_Z0 = -11.7;                                  // wedge head: top face is a 45 degree slope matching the chamfer on the pad
GUIDE_X = [4.7, 7.7];  GUIDE_Y = [-11.4, -6];  GUIDE_Z = [12, 16];      // guide block on the bar face, with a clear hole for the rod
NOTCH_X = [4.9, 8.0];  NOTCH_Y = [-10.7, -8.5];                          // notch in the lower arm for the rod
EXT_MAX = 2.5;                                // slider travel when pressed
PIN_D = 3;  PIN_XY = [2.6, -7.9];             // striker pin centre in the bar frame (tangential, radial), 0.4 mm clear of the bar face
PIN_Z = [-34, -12];                           // pin: below the pad zone, so the pad never meets it. A stub from the left wall carries it at the bottom
module _bar2_body() difference() {                                  // print on its side
  translate([-BW/2,-BD/2,BAR_Z[0]]) cube([BW,BD,BAR_Z[1]-BAR_Z[0]]);
  for (z=[[-44,-28],[12,30]]) translate([0,0,z[0]]) cylinder(d=ROD_D+0.3, h=z[1]-z[0], $fn=24);   // two short rods; the middle is the cavity
  translate([SLOT_X[0],CAV_Y[0]-1,SL_Z[0]]) cube([SLOT_X[1]-SLOT_X[0],CAV_Y[1]-CAV_Y[0]+1,SL_Z[1]-SL_Z[0]]);                 // slot for the web, open to the inner face
  translate([WIN_PAD[0][0],CAV_Y[0]-1,WIN_PAD[1][0]]) cube([WIN_PAD[0][1]-WIN_PAD[0][0],CAV_Y[1]-CAV_Y[0]+1,WIN_PAD[1][1]-WIN_PAD[1][0]]);   // pad pocket
  translate([WIN_NOSE[0][0],CAV_Y[0]-1,WIN_NOSE[1][0]]) cube([WIN_NOSE[0][1]-WIN_NOSE[0][0],3,WIN_NOSE[1][1]-WIN_NOSE[1][0]]);          // nose window
}
module p_vh_bar2() { _bar2_body(); translate([GUIDE_X[0],GUIDE_Y[0],GUIDE_Z[0]]) difference() { cube([GUIDE_X[1]-GUIDE_X[0],GUIDE_Y[1]-GUIDE_Y[0]+0.1,GUIDE_Z[1]-GUIDE_Z[0]]); translate([ROD_X[0]-0.15-GUIDE_X[0],ROD_Y[0]-0.15-GUIDE_Y[0],-1]) cube([ROD_X[1]-ROD_X[0]+0.3,ROD_Y[1]-ROD_Y[0]+0.3,GUIDE_Z[1]-GUIDE_Z[0]+2]); } }   // guide block for the tread rod
module p_vh_slider() {                                             // print on its side; a compression spring (about 3.4 mm outside diameter, 5 mm long) goes behind the web, one for the nose zone
  translate([WEB_X[0],WEB_Y[0],SL_Z[0]+0.3]) cube([WEB_X[1]-WEB_X[0],WEB_Y[1]-WEB_Y[0],SL_Z[1]-SL_Z[0]-0.6]);   // web
  translate([PAD_X[0],0,0]) rotate([90,0,90]) linear_extrude(PAD_X[1]-PAD_X[0]) polygon([[PAD_Y[0],PAD_Z[1]],[PAD_Y[1],PAD_Z[1]],[PAD_Y[1],-8.5],[-8.5,-6.5]]);   // pressure pad; its lower front corner is a 45 degree ramp (z = -15 - y) for the wedge
  translate([0,0,NOSE_Z[0]]) linear_extrude(NOSE_Z[1]-NOSE_Z[0]) polygon([[-3,-6.4],[1,-6.4],[1,NOSE_TIP],[-0.2,NOSE_TIP],[-3,-6.8]]);   // nose: ramp on the arriving side, steep face on the holding side
}
module p_vh_tread() {                                                 // print on its side: bumper, rod and wedge head in one piece
  translate([ROD_X[0],ROD_Y[0],ROD_Z[0]]) cube([ROD_X[1]-ROD_X[0],ROD_Y[1]-ROD_Y[0],ROD_Z[1]-ROD_Z[0]]);
  translate([BUMP_X[0],BUMP_Y[0],BUMP_Z[0]]) cube([BUMP_X[1]-BUMP_X[0],BUMP_Y[1]-BUMP_Y[0],BUMP_Z[1]-BUMP_Z[0]]);
  translate([HEAD_X[0],0,0]) rotate([90,0,90]) linear_extrude(HEAD_X[1]-HEAD_X[0]) polygon([[ROD_Y[0],HEAD_Z0],[-6.6,HEAD_Z0],[-6.6,-15+6.6-0.05],[ROD_Y[0],-15-ROD_Y[0]-0.05]]);
}
module p_vh_arm_lo() difference() { p_vh_arm(); translate([0,0,-1]) { translate([NOTCH_X[0],LA+NOTCH_Y[0],0]) cube([NOTCH_X[1]-NOTCH_X[0],NOTCH_Y[1]-NOTCH_Y[0],ARM_T+2]); } }   // lower arm with a notch for the tread rod
module p_vh_striker() translate([0,0,PIN_Z[0]]) cylinder(d=PIN_D, h=PIN_Z[1]-PIN_Z[0], $fn=20);   // M3 steel bolt shank or dowel


// ---- floor trigger (world frame: fixed to the board and the left wall) ----
FL_Y0 = TY0;  FL_HING = [7.8, -112];                 // plate lies on the board face (y 6); hinge axis along x at (y 7.8, z -112)
FL_X = [-143.9, -66];  FL_Z = [-112, -52];  FL_T = 2;   // plate 78 x 60 mm; rest angle below
FL_TH = 3.13;                                        // rest angle: free edge 3.3 mm proud; the strut tip (51.9 mm up) then moves 2.8 mm when the plate is pressed flat
ST_X = [-149.4, -144.4];  ST_Z = [-113.5, -105.5];  ST_Y = [7.8, 59.7];   // strut (part of the plate), rises from the hinge to the height of the bumper
PR_XY = [-146.8, 58.7];  PR_D = 2;  PR_Z = [-108.2, -49.3];               // push rod (2 mm steel wire) at rest: rests on the strut tip, 0.3 mm below the bumper
GD_Z = [[-100,-95],[-70,-65]];  GD_X = [-150,-144.8];  GD_Y = [55,62.4];   // two guide blocks on the left wall
EAR_X = [[-141,-138],[-70,-67]];                     // two hinge ears screwed to the board
module p_vh_floor() difference() {                   // print flat; M2 pin or 2 mm steel rod through the knuckle and ears
  union() {
    translate([FL_X[0],FL_Y0,FL_Z[0]]) cube([FL_X[1]-FL_X[0],FL_T,FL_Z[1]-FL_Z[0]]);
    translate([ST_X[0],FL_HING[0],FL_HING[1]]) rotate([0,90,0]) cylinder(d=3.6,h=FL_X[1]-ST_X[0],$fn=24);
    translate([ST_X[0],ST_Y[0],ST_Z[0]]) cube([ST_X[1]-ST_X[0],ST_Y[1]-ST_Y[0],ST_Z[1]-ST_Z[0]]);
  }
  translate([ST_X[0]-1,FL_HING[0],FL_HING[1]]) rotate([0,90,0]) cylinder(d=2.3,h=FL_X[1]-ST_X[0]+2,$fn=16);
  for (e=EAR_X) translate([e[0]-0.4,FL_Y0-1,FL_Z[0]-3]) cube([e[1]-e[0]+0.8,12,6]);   // clearance for the ears
}
module p_vh_floorears() for (e=EAR_X) difference() {
  translate([e[0],FL_Y0,FL_HING[1]-1.8]) cube([e[1]-e[0],3.6+FL_HING[0]-FL_Y0-1.8+1.0,3.6]);
  translate([e[0]-1,FL_HING[0],FL_HING[1]]) rotate([0,90,0]) cylinder(d=2.3,h=e[1]-e[0]+2,$fn=16);
}
module p_vh_pushrod() translate([PR_XY[0],PR_XY[1],PR_Z[0]]) cylinder(d=PR_D,h=PR_Z[1]-PR_Z[0],$fn=16);
module p_vh_rodguides() for (g=GD_Z) translate([GD_X[0],GD_Y[0],g[0]]) difference() {
  cube([GD_X[1]-GD_X[0],GD_Y[1]-GD_Y[0],g[1]-g[0]]);
  translate([PR_XY[0]-GD_X[0],PR_XY[1]-GD_Y[0],-1]) cylinder(d=PR_D+0.4,h=g[1]-g[0]+2,$fn=16);
}
module floor_at(p=0) translate([0,FL_HING[0],FL_HING[1]]) rotate([-FL_TH*(1-p),0,0]) translate([0,-FL_HING[0],-FL_HING[1]]) p_vh_floor();   // p = 1: pressed flat on the board
module pushrod_at(p=0) translate([0,0,2.8*p]) p_vh_pushrod();
// ---- placement
module bar2_at(phi) translate([HX + LA*sin(phi), HY + LA*cos(phi), 0]) rotate(-phi) children();
module hammer2(phi) { translate([HX,HY,ARM_Z[0][0]]) rotate(-phi) p_vh_arm_lo(); arm_at(phi, ARM_Z[1]); bar2_at(phi) p_vh_bar2(); }
module tread_at(phi, s=0) bar2_at(phi) translate([0,0,s]) p_vh_tread();      // pushed up by s (head strike)
module slider_at(phi, ext=0) bar2_at(phi) translate([0,ext,0]) p_vh_slider();      // pressing moves the slider towards the bar axis (+y)
function bar_pt(phi,x,r) = [HX + LA*sin(phi) + x*cos(phi) + r*sin(phi), HY + LA*cos(phi) - x*sin(phi) + r*cos(phi)];
PIN_W = bar_pt(PHI_END, PIN_XY[0], PIN_XY[1]);
module stub() translate([TX0-6, PIN_W[1]-3.5, PIN_Z[0]]) cube([PIN_W[0]-(TX0-6)+PIN_D/2-0.5, 3.5+PIN_D/2-0.5, 4]);   // from inside the left wall to the pin, z -34 to -30
module striker() { translate([PIN_W[0],PIN_W[1],0]) p_vh_striker(); stub(); }

PHI = 0;  EXT = 0;
if      (part=="bar2")      p_vh_bar2();
else if (part=="slider")    p_vh_slider();
else if (part=="tread")     p_vh_tread();
else if (part=="arm_lo")    p_vh_arm_lo();
else if (part=="striker")   p_vh_striker();
else if (part=="floor")     p_vh_floor();
else if (part=="floorears") p_vh_floorears();
else if (part=="pushrod")   p_vh_pushrod();
else if (part=="rodguides") p_vh_rodguides();
else if (part=="c_floor_world")  intersection() { floor_at(EXT); union() { walls(); p_vh_foot(); p_vh_floorears(); } }
else if (part=="c_floor_hammer") intersection() { union() { floor_at(EXT); pushrod_at(EXT); p_vh_rodguides(); p_vh_floorears(); } hammer2(PHI); }
else if (part=="c_floor_tread")  intersection() { union() { floor_at(EXT); pushrod_at(EXT); p_vh_rodguides(); } tread_at(PHI,2.5*EXT); }
else if (part=="c_rod_world")    intersection() { pushrod_at(EXT); union() { walls(); p_vh_foot(); p_vh_rodguides(); floor_at(EXT); } }
else if (part=="c_hammer_pin")   intersection() { hammer2(PHI); striker(); }
else if (part=="c_slider_pin")   intersection() { slider_at(PHI,EXT); striker(); }
else if (part=="c_slider_hammer")intersection() { slider_at(PHI,EXT); hammer2(PHI); }
else if (part=="c_slider_walls") intersection() { slider_at(PHI,EXT); union() { walls(); p_vh_foot(); pins(); } }
else if (part=="c_hammer_walls") intersection() { hammer2(PHI); walls(); }
else if (part=="c_tread_hammer") intersection() { tread_at(PHI,EXT); hammer2(PHI); }
else if (part=="c_tread_slider") intersection() { tread_at(PHI,EXT); slider_at(PHI,EXT); }
else if (part=="c_tread_world")  intersection() { tread_at(PHI,EXT); union() { walls(); p_vh_foot(); pins(); striker(); } }
else if (part=="assembly") {
  color("orangered") hammer2(PHI_END);
  color("gold") slider_at(PHI_END);
  color("lightsteelblue") tread_at(PHI_END);
  color("silver") striker();
}
