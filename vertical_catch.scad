// Self-resetting bar catch for the VERTICAL tunnel, all inside the killing bar. (millimetres)
// A spring-loaded slider in the bar has two jobs at different heights. The pressure pad (upper part) sits flush with the animal-facing inner face of the bar:
// an animal stepping on it presses the slider in 2.5 mm. The nose (lower part) hooks a fixed steel pin that holds the hammer cocked, so pressing the pad frees the pin and the bar falls.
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
WEB_X = [-3, 1];  WEB_Y = [-6, 0];          // web of the slider (4 wide); spring sits behind it, y 0 to 5
PAD_X = [-5, 5];  PAD_Z = [-9, 9];  PAD_Y = [-6, -4];   // pad: 10 x 18 mm, FLUSH with the inner face (y -6), so the animal walks over it
NOSE_Z = [-26, -14];  NOSE_TIP = -8.5;        // nose height range and tip (y)
EXT_MAX = 2.5;                                // slider travel when pressed
PIN_D = 3;  PIN_XY = [2.6, -7.9];             // striker pin centre in the bar frame (tangential, radial), 0.4 mm clear of the bar face
PIN_Z = [-34, -12];                           // pin: below the pad zone, so the pad never meets it. A stub from the left wall carries it at the bottom
module p_vh_bar2() difference() {                                  // print on its side
  translate([-BW/2,-BD/2,BAR_Z[0]]) cube([BW,BD,BAR_Z[1]-BAR_Z[0]]);
  for (z=[[-44,-28],[12,30]]) translate([0,0,z[0]]) cylinder(d=ROD_D+0.3, h=z[1]-z[0], $fn=24);   // two short rods; the middle is the cavity
  translate([SLOT_X[0],CAV_Y[0]-1,SL_Z[0]]) cube([SLOT_X[1]-SLOT_X[0],CAV_Y[1]-CAV_Y[0]+1,SL_Z[1]-SL_Z[0]]);                 // slot for the web, open to the inner face
  translate([WIN_PAD[0][0],CAV_Y[0]-1,WIN_PAD[1][0]]) cube([WIN_PAD[0][1]-WIN_PAD[0][0],CAV_Y[1]-CAV_Y[0]+1,WIN_PAD[1][1]-WIN_PAD[1][0]]);   // pad pocket
  translate([WIN_NOSE[0][0],CAV_Y[0]-1,WIN_NOSE[1][0]]) cube([WIN_NOSE[0][1]-WIN_NOSE[0][0],3,WIN_NOSE[1][1]-WIN_NOSE[1][0]]);          // nose window
}
module p_vh_slider() {                                             // print on its side; a compression spring (about 3.4 mm outside diameter, 5 mm long) goes behind the web, one for the nose zone
  translate([WEB_X[0],WEB_Y[0],SL_Z[0]+0.3]) cube([WEB_X[1]-WEB_X[0],WEB_Y[1]-WEB_Y[0],SL_Z[1]-SL_Z[0]-0.6]);   // web
  translate([PAD_X[0],PAD_Y[0],PAD_Z[0]]) cube([PAD_X[1]-PAD_X[0],PAD_Y[1]-PAD_Y[0],PAD_Z[1]-PAD_Z[0]]);        // pressure pad
  translate([0,0,NOSE_Z[0]]) linear_extrude(NOSE_Z[1]-NOSE_Z[0]) polygon([[-3,-6.4],[1,-6.4],[1,NOSE_TIP],[-0.2,NOSE_TIP],[-3,-6.8]]);   // nose: ramp on the arriving side, steep face on the holding side
}
module p_vh_striker() translate([0,0,PIN_Z[0]]) cylinder(d=PIN_D, h=PIN_Z[1]-PIN_Z[0], $fn=20);   // M3 steel bolt shank or dowel

// ---- placement
module bar2_at(phi) translate([HX + LA*sin(phi), HY + LA*cos(phi), 0]) rotate(-phi) children();
module hammer2(phi) { for (z=ARM_Z) arm_at(phi, z); bar2_at(phi) p_vh_bar2(); }
module slider_at(phi, ext=0) bar2_at(phi) translate([0,ext,0]) p_vh_slider();      // pressing moves the slider towards the bar axis (+y)
function bar_pt(phi,x,r) = [HX + LA*sin(phi) + x*cos(phi) + r*sin(phi), HY + LA*cos(phi) - x*sin(phi) + r*cos(phi)];
PIN_W = bar_pt(PHI_END, PIN_XY[0], PIN_XY[1]);
module stub() translate([TX0-6, PIN_W[1]-3.5, PIN_Z[0]]) cube([PIN_W[0]-(TX0-6)+PIN_D/2-0.5, 3.5+PIN_D/2-0.5, 4]);   // from inside the left wall to the pin, z -34 to -30
module striker() { translate([PIN_W[0],PIN_W[1],0]) p_vh_striker(); stub(); }

PHI = 0;  EXT = 0;
if      (part=="bar2")      p_vh_bar2();
else if (part=="slider")    p_vh_slider();
else if (part=="striker")   p_vh_striker();
else if (part=="c_hammer_pin")   intersection() { hammer2(PHI); striker(); }
else if (part=="c_slider_pin")   intersection() { slider_at(PHI,EXT); striker(); }
else if (part=="c_slider_hammer")intersection() { slider_at(PHI,EXT); hammer2(PHI); }
else if (part=="c_slider_walls") intersection() { slider_at(PHI,EXT); union() { walls(); p_vh_foot(); pins(); } }
else if (part=="c_hammer_walls") intersection() { hammer2(PHI); walls(); }
else if (part=="assembly") {
  color("orangered") hammer2(PHI_END);
  color("gold") slider_at(PHI_END);
  color("silver") striker();
}
