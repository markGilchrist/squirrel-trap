// Clockwork self-resetting squirrel trap, printable TEST RIG v7 (millimetres).
// Render one part with  -D 'part="name"'  (list at the bottom) or run export_stls.sh.
// Axes: x along the tunnel (entrance at +x), y up, z across. The clockwork sits OUTSIDE the +z wall.
// Positions follow the web model (cm x 10).

part      = "assembly";
$fn       = 48;

// ---- test-rig switch --------------------------------------------------------------------------------
TEST      = true;     // true: light rubber-band hammer that stops 25 mm above the floor.
                      // false: reserved for a later full-strength build (do NOT use yet)

// ---- vertical (tree-mount) concept switch: adds the trip shaft holes to the walls and plates A and B ----
VERT = false;
TRIP = [-90, 7];                       // trip shaft (4 mm rod along z): x, y
TRIP_REST = -25;  TRIP_BETA = 27.5;    // plate rest angle (deg from flat), arm angle built into the shaft arms
TRIP_PL = 34;  TRIP_LA = 30;  TRIP_LB = 33.6;     // plate length, arm A (pushes the pawl foot) and arm B (pushes rod B) lengths

// ---- gears -------------------------------------------------------------------------------------------
M = 1.5;  PA = 20;  BL = 0.25;  BORE = 4.4;  SBORE = 6.4;  ABORE = 8.4;  GT = 6;

// ---- arm angles (deg from vertical, 0 = standing up)
PHI_C = 74.7;                          // closed
PHI_END = -3.6;                        // cocked: the 8 driver teeth wind the arms 3.6 deg past vertical, then the pawl holds them
// ---- timeline (s). The floor tilts first, then the arms are wound back up by gears. ----
CYC = 100;  RATE = 360/CYC;
T_DWELL = 60;  T_TILT = 4;  T_LIFT = (PHI_C-PHI_END)/RATE;  T_HOLD = 4;  T_RET = 6;   // the lift runs at the cam shaft rate (3.6 deg/s)
tt0 = T_DWELL;  tt1 = tt0+T_TILT;  tl0 = tt1-0.75;  tl1 = tl0+T_LIFT;  th1 = tl1+T_HOLD;  th2 = th1+T_RET;   // the first driver tooth meets the idler 0.75 s before the floor has finished tilting

// ---- hammer: hinge at the rear, behind the bait. The arms stand up when cocked and fall FORWARD onto the floor ----
X_H = -138;  Y_H = VERT ? 16 : 12;  L_ARM = 52;     // vertical build: the hinge is 16 mm from the board so the arm hub (radius 9) clears it as it turns (see HAMMER_TRIP.md)
BARY_C = Y_H + L_ARM*cos(PHI_C);       // bar centre when closed
Y_C   = BARY_C - 4;                    // bar underside when closed: about 22 mm above the floor (TEST)

// ---- re-arm gear chain: sector gear on the hinge shaft -> idler -> driver gear on the cam shaft ----
T_S = 40;  T_I = 30;  T_D = 40;  BETA = 67.5;     // teeth; both centre lines run at 67.5 deg (this angle times the first driver tooth to meet the idler exactly at the start of the lift)
P_I = [X_H + (T_S+T_I)*M/2*cos(BETA), Y_H + (T_S+T_I)*M/2*sin(BETA)];
CAM = [P_I[0] + (T_I+T_D)*M/2*cos(BETA), P_I[1] + (T_I+T_D)*M/2*sin(BETA)];     // cam shaft = driver gear centre
ZG = VERT ? 59 : 55;                               // z of the bottom of the re-arm gear layer (plate A is z 51..54)
ZSH = 33;                              // the rest of the gear train sits this much further out than in v5
S_TEETH = [6:16];                      // sector gear teeth (local 54..144 deg)
D_TEETH = [34,35,36,37,38,39,0,1];     // driver gear teeth (local -54..9 deg): 8 teeth = 72 deg, exactly the 71 deg the arms need
PAWL_P = VERT ? [X_H+13, Y_H+43] : [-94, 39];  PAWL_TAIL = 30;   // ratchet pawl pivot and tail length
LR = 175;  ROLL_R = 6;  HINGE_X = -150;  IW = 90;  TAB = [45, 3];

function smooth(u) = u<=0 ? 0 : (u>=1 ? 1 : 0.5-0.5*cos(180*u));
function armPhi(t)  = t<0 ? PHI_END : (t<0.1 ? PHI_END+(PHI_C-PHI_END)*pow(t/0.1,2) : (t<tl0 ? PHI_C : (t<tl1 ? PHI_C-RATE*(t-tl0) : PHI_END)));   // arm angle from vertical (deg); the lift is at constant speed
function floorAng(t) = t<tt0 ? 0 : (t<tt1 ? 40*smooth((t-tt0)/T_TILT) : (t<th1 ? 40 : (t<th2 ? 40*(1-smooth((t-th1)/T_RET)) : 0)));
function plateX(s,h,th) = HINGE_X + s*cos(th) + h*sin(th);
function plateY(s,h,th) = -s*sin(th) + h*cos(th);
function rollerY(t)  = plateY(TAB[0],TAB[1],floorAng(t)) + sqrt(LR*LR - pow(plateX(TAB[0],TAB[1],floorAng(t))-CAM[0],2));
function camR1(t)    = rollerY(t) - CAM[1] - ROLL_R;                        // floor cam (follower on top)

// ---- involute spur gear ---------------------------------------------------------------------------------
function inv(a) = tan(a) - a*PI/180;
function rot(p,a) = [p[0]*cos(a)-p[1]*sin(a), p[0]*sin(a)+p[1]*cos(a)];
function fl_th(r,rp,rb,T) = 90/T - (inv(acos(rb/r)) - inv(acos(rb/rp)))*180/PI - BL*90/(PI*rp);
function tooth(T) = let(rp=M*T/2, rb=rp*cos(PA), ra=rp+M, rr=rp-1.25*M, r0=max(rb,rr+0.01), n=6,
    th0=fl_th(r0,rp,rb,T),
    Lp=[for(i=[0:n]) let(r=r0+(ra-r0)*i/n, th=fl_th(r,rp,rb,T)) [r*cos(-th), r*sin(-th)]],
    Rp=[for(i=[n:-1:0]) let(r=r0+(ra-r0)*i/n, th=fl_th(r,rp,rb,T)) [r*cos(th), r*sin(th)]])
    concat([[rr*cos(-th0), rr*sin(-th0)]], Lp, Rp, [[rr*cos(th0), rr*sin(th0)]]);
module gear2d(T, bore=BORE) {
  rp = M*T/2;
  difference() {
    polygon([for(i=[0:T-1]) for(p=tooth(T)) rot(p, i*360/T)]);
    circle(d=bore, $fn=32);
    if (T>=48) for (k=[0:4]) rotate(k*72+18) translate([rp*0.56,0]) circle(r=rp*0.18, $fn=24);
  }
}
module gear(T, bore=BORE, th=GT) linear_extrude(th) gear2d(T, bore);
module compound(Ts, Tb, bore=BORE, sleeve=10) {          // small gear at z 0, big gear at z 8, joined by a sleeve
  gear(Ts, bore);
  translate([0,0,8]) gear(Tb, bore);
  difference() { cylinder(d=sleeve, h=14); translate([0,0,-1]) cylinder(d=bore, h=16, $fn=32); }
}
function meshoff(TA,offA,TB,phi) = phi+180-(180-TA*(phi-offA))/TB;
function meshpos(p,TA,TB,phi) = [p[0]+(TA+TB)*M/2*cos(phi), p[1]+(TA+TB)*M/2*sin(phi)];
DPHI = let(rS=-armPhi(74), rI=meshoff(T_S,rS,T_I,BETA), rD=meshoff(T_I,rI,T_D,BETA)) (((rD-RATE*74)%9)+13.5)%9-4.5;   // driver phase so its first tooth meets the idler
P_GD = meshpos(CAM,15,90,15);   P_P1 = meshpos(CAM,72,18,150);
P_P2 = meshpos(P_P1,60,15,60);  P_P3 = meshpos(P_P2,60,12,0);
OFF_GD = meshoff(15,0,90,15);   OFF_P1 = meshoff(72,0,18,150);
OFF_P2 = meshoff(60,OFF_P1,15,60);  OFF_P3 = meshoff(60,OFF_P2,12,0);
R_ESC = 22;  ESC_N = 15;
ANCH  = [P_P3[0], P_P3[1] + R_ESC + 16];

// ---- gear train parts ------------------------------------------------------------------------------------
module p_pc_Gc() difference() { compound(15, 72, SBORE, 18); translate([0,0,7]) grub(0); }   // fixed to the cam shaft with an M3 grub screw
module p_p1_G1() compound(18, 60);
module p_p2_G2() compound(15, 60);
module saw2d(n, ri, ro) polygon([for(i=[0:n-1]) each [rot([ri,0], i*360/n), rot([ro,0], i*360/n+2)]]);
module p_p3_esc() {
  gear(12);
  translate([0,0,8]) linear_extrude(GT) difference() {
    saw2d(ESC_N, R_ESC-5, R_ESC);
    circle(d=BORE,$fn=32);
    for (k=[0:4]) rotate(k*72+18) translate([9,0]) circle(r=3,$fn=20);
  }
  difference() { cylinder(d=10, h=14); translate([0,0,-1]) cylinder(d=BORE,h=16,$fn=32); }
}
module p_anchor() {
  linear_extrude(GT) difference() {
    union() { polygon([[-14,-21],[-9,-25],[-2,-8],[2,-8],[9,-25],[14,-21],[8,-4],[5,18],[-5,18],[-8,-4]]); translate([0,18]) circle(r=9); }
    circle(d=BORE,$fn=32);
    translate([0,18]) circle(d=8.2,$fn=6);          // M5 nut pocket for tuning mass
  }
}

// ---- drive: 90T gear free on an M8 bolt, ratchet fixed to the bolt, pawl carried by the gear, cord spool -----
RAT_N = 10;  RAT_TIP = [-12.6, 7.25];  RAT_P = [-4.6, 21.1];  RAT_Q = [-16, 28];   // pawl geometry in the gear's frame
module p_Gd() {                                  // the 90T gear
  difference() {
    gear(90, ABORE);
    translate([RAT_P[0],RAT_P[1],-1]) cylinder(d=4.4,h=8,$fn=24);                  // pawl pivot bolt (M4)
    translate([RAT_P[0],RAT_P[1],-0.01]) cylinder(d=7.6,h=3.4,$fn=6);              // nut pocket, rear face
    translate([RAT_Q[0],RAT_Q[1],-1]) cylinder(d=3.4,h=8,$fn=24);                  // rubber-band post (M3)
    translate([RAT_Q[0],RAT_Q[1],-0.01]) cylinder(d=6.4,h=2.8,$fn=6);
  }
}
module p_ratchet() {
  difference() {
    union() { linear_extrude(GT) saw2d(RAT_N, 13, 16); cylinder(d=18, h=GT+8); }
    translate([0,0,-1]) cylinder(d=ABORE, h=GT+10, $fn=32);
    translate([0,0,GT+3]) grub(0);
  }
}
module p_drive_pawl() {
  tail = RAT_P + 9*[0.5,0.866];
  linear_extrude(GT) difference() {
    union() {
      hull() { translate(RAT_P) circle(r=5); translate(RAT_TIP) circle(r=1.6,$fn=16); }
      hull() { translate(RAT_P) circle(r=5); translate(tail) circle(r=3.2); }
    }
    translate(RAT_P) circle(d=4.4,$fn=24);
    translate(tail) circle(d=3.2,$fn=16);
  }
}
module p_cord_spool() {                          // outside the front plate; cord leaves on the right (clockwise pull)
  difference() {
    union() { cylinder(r=30,h=30); cylinder(r=38,h=3); translate([0,0,27]) cylinder(r=38,h=3); }
    translate([0,0,-1]) cylinder(d=ABORE,h=32,$fn=32);
    translate([0,0,15]) grub(0);
    translate([34,0,-1]) cylinder(d=4,h=6,$fn=16);       // cord anchor hole in the flange
  }
}

// ---- cams, stop disc, trip levers --------------------------------------------------------------------------
module grub(h) {                                  // M3 grub-screw hole with nut trap, along +y from the axis
  rotate([-90,0,0]) { cylinder(d=3.2,h=20,$fn=16); translate([0,0,6]) cylinder(d=6.4,h=2.6,$fn=6); }
}
module cam_profile() {                            // floor cam: pitch curve (roller centre path), then offset inward by the roller radius; the follower rides on top
  offset(delta=-ROLL_R) polygon([for (k=[0:239]) let(th=k*1.5, a=90-th, r=camR1(th/RATE)+ROLL_R) [r*cos(a), r*sin(a)]]);
}
module p_cam_floor() difference() { union() { linear_extrude(10) cam_profile();  cylinder(d=16,h=10); } translate([0,0,-1]) cylinder(d=SBORE,h=12); translate([0,0,5]) grub(0); }
module p_stop_disc() {                            // notch at the TOP (90 deg) when the cam shaft is parked; the stop plunger drops into it
  difference() {
    union() {
      linear_extrude(6) polygon([for (a=[0:3:357]) let(dd=abs(a-90), r=dd<7?23:(dd<11?23+(dd-7)*7/4:30)) [r*cos(a), r*sin(a)]]);
      cylinder(d=16,h=6);
    }
    translate([0,0,-1]) cylinder(d=SBORE,h=8);
    translate([0,0,3]) grub(0);
  }
}
// stop plunger: slides in the guide above the disc. Origin = bottom tip. Lug carries the loose rod B (hung from it by an M3 nut).
PL_H = 78;  LUG_X = 41.4;  LUG_Y = 9;
module p_plunger() difference() {
  linear_extrude(6) difference() { union() { translate([-4,0]) square([8,PL_H]); translate([0,LUG_Y]) hull() { translate([0,0]) square([6,8]); translate([LUG_X,4]) circle(r=5); } translate([-12,8]) square([9,9]); } translate([-8,12.5]) circle(d=3.4,$fn=16); }   // ear with a hole for the return band (below the guide, so it clears it when the plunger lifts)
  translate([LUG_X,LUG_Y-4,3]) rotate([-90,0,0]) cylinder(d=3.4,h=20,$fn=16);
}
module p_plunger_guide() difference() {                 // 6 mm blocks either side of an 8.6 mm slot, screws to plate C
  translate([-14,0,0]) cube([28,40,6]);
  translate([-4.3,-1,-1]) cube([8.6,42,8]);
  for (x=[-10,10]) for (y=[6,34]) translate([x,y,-1]) cylinder(d=3.4,h=8,$fn=16);
}
// ---- re-arm gears (sector gear on the hinge shaft, idler, driver gear on the cam shaft) ----------------------------------
module gear_part2d(T, idx, bore=BORE, relieved=[]) {    // gear with only the listed teeth; the rest is a toothless rim that clears the mating gear's tips. Relieved teeth are shortened so they enter and leave the mesh gently.
  rp = M*T/2;
  difference() {
    union() { circle(r=rp-2.5*M, $fn=96);
              for (i=idx) rotate(i*360/T) {
                intersection() { polygon(tooth(T)); if (len(search(i,relieved))>0) circle(r=rp+0.15*M, $fn=96); }
                intersection() { circle(r=rp-1.25*M+0.01, $fn=96); polygon([[0,0],[rp*cos(-180/T),rp*sin(-180/T)],[rp*cos(180/T),rp*sin(180/T)]]); }   // root material under the tooth, joins it to the rim
              } }
    circle(d=bore, $fn=32);
  }
}
module ratchet_ring2d(a0, a1, n, r0=30.5, r1=36.5, ri=24, hook=2.5) {   // sawtooth sector on the sector gear, 6 mm deep. The steep face leans back 2.5 deg so the pawl tip is trapped.
  p = (a1-a0)/n;
  polygon(concat([for (a=[a0:3:a1]) [r0*cos(a), r0*sin(a)]], [[r0*cos(a1), r0*sin(a1)]], [for (a=[a1:-3:a0]) [ri*cos(a), ri*sin(a)]], [[ri*cos(a0), ri*sin(a0)]]));   // base ring
  for (k=[0:n-1]) let(ak=a0+k*p, ak1=a0+(k+1)*p)
    polygon([[0.97*r0*cos(ak), 0.97*r0*sin(ak)], [r1*cos(ak-hook), r1*sin(ak-hook)], [r0*cos(ak1), r0*sin(ak1)], [0.97*r0*cos(ak1), 0.97*r0*sin(ak1)]]);
}
// The sector gear is two prints so the pawl and ring can be re-tuned without reprinting the gear.
//   gear_sector  z 0..6 gear, hub to 12, three 4 mm lugs on the top face. Grub screw to the 6 mm hinge shaft.
//   ratchet_ring 4 mm thick ring segment with three blind pockets on its underside. It drops over the lugs (print it pocket side down) and is held by a dab of glue or a 2 mm pin.
RING_HOOK = VERT ? 0 : 2.5;                              // lean-back of the steep tooth face (deg). 0 for the vertical build: with the tangent pawl a lean-back catches the nose as it lifts (sweep test)
RING_LUG_R = 26.5;  RING_LUG_A = [30, 63, 96];  RING_RI = 22;
module p_gear_sector() difference() {                   // the gear part
  union() {
    linear_extrude(GT) gear_part2d(T_S, S_TEETH, SBORE);
    cylinder(d=18, h=12);
    for (a=RING_LUG_A) rotate(a) translate([RING_LUG_R,0,GT-0.1]) cylinder(d=4, h=3.1, $fn=24);
  }
  translate([0,0,-1]) cylinder(d=SBORE, h=14, $fn=32);
  translate([0,0,3]) grub(0);
}
module p_ratchet_ring() difference() {                  // printed as drawn: pocket side down on the bed
  linear_extrude(4) ratchet_ring2d(18, 108, 10, ri=RING_RI, hook=RING_HOOK);
  for (a=RING_LUG_A) rotate(a) translate([RING_LUG_R,0,-1]) cylinder(d=4.4, h=4.2, $fn=24);   // blind, 3.2 mm deep
}
module p_gear_sector_assy() { p_gear_sector(); translate([0,0,GT]) p_ratchet_ring(); }
// ---- printed fittings to replace metal for bench tests ----
PIN_D = 4;  PIN_L = 40;  STANDOFF_L = 16;
module p_pin(d=4, l=40) {                               // printed axle: head at one end, groove for a clip at the other. Print lying on its side, PETG, 100% infill. Size it as a slightly loose fit in the part it turns in.
  rotate([0,90,0]) union() {
    cylinder(d=d-0.2, h=l, $fn=32);
    translate([0,0,-3]) cylinder(d=d+4, h=3, $fn=32);
  }
}
module p_standoff(l=16) difference() {                  // replaces an M6 threaded spacer between plates: print upright, 3 mm hole for an M3 screw each end
  cylinder(d=10, h=l, $fn=6);
  translate([0,0,-1]) cylinder(d=3.2, h=l+2, $fn=20);
}
module p_gear_idler() compound_plain();
module compound_plain() gear(T_I, BORE);
module p_gear_driver() difference() {                   // z 0..6 gear, hub to 12. Fixed to the cam shaft with a grub screw.
  union() { linear_extrude(GT) gear_part2d(T_D, D_TEETH, SBORE, [D_TEETH[0], D_TEETH[len(D_TEETH)-1]]); cylinder(d=16, h=12); }
  translate([0,0,-1]) cylinder(d=SBORE, h=14, $fn=32);
  translate([0,0,8]) grub(0);
}
// ratchet pawl: pivots on an M4 bolt through plates A and B at PAWL_P. The tip rests on the ratchet ring. The tail has a vertical hole for loose rod A.
// The pawl nose is the valley of the ratchet ring (ring points r0 30.5, r1 36.5, hook 2.5 deg, valley at 27 deg), shrunk by 0.35 mm, so it sits in the tooth gap with the arms vertical.
function ringpt(r,a) = [X_H + r*cos(a) - PAWL_P[0], Y_H + r*sin(a) - PAWL_P[1]];
NOSE = [for (p=[[30.5,27], [36.5,27-RING_HOOK], [36.5,18-RING_HOOK]]) ringpt(p[0], p[1]-(VERT ? PHI_END : 0))];   // cocked, the sector sits PHI_END (-3.6) deg past vertical, so the valley is 3.6 deg further round in space
NOSE_BASE = (NOSE[1]+NOSE[2])/2;
module p_pawl() difference() {
  union() {
    linear_extrude(4) difference() {
      union() {
        hull() { circle(r=5); translate(NOSE_BASE) circle(r=1.6,$fn=16); }
        offset(delta=-0.35) polygon(NOSE);
        hull() { circle(r=5); translate([PAWL_TAIL,0]) circle(r=4); }
      }
      circle(d=4.4,$fn=24);
    }
    translate([PAWL_TAIL-7,-4,-3]) cube([14,8,8]);                                // thicker tail block (z -3..5) so the rod slot leaves walls on both sides
  }
  hull() for (dx=[-3,3]) translate([PAWL_TAIL+dx,-10,1]) rotate([-90,0,0]) cylinder(d=3.4,h=20,$fn=16);   // slot for rod A, 6 mm long in x: the pawl tilts about 26 degrees while the rod stays upright
}
// pawl spacer: a 6 mm tube on the pawl pivot rod that lifts the pawl to the level of the ratchet ring (one gear thickness). On the jig it sits on the jig plate; in the full rig it sits on plate A.
module p_pawl_spacer() difference() { cylinder(d=9,h=GT,$fn=40); translate([0,0,-1]) cylinder(d=4.6,h=GT+2,$fn=24); }
// ---- trigger rocker: pivots on a 4 mm axle through two lugs under the floor. The treadle pin presses the short arm down; the long arm pushes the two loose rods up. ----
ROCK_PIV = [32,-25.5];                                  // floor-local x, y
module p_rocker() difference() {                        // local frame = floor frame; plate y -27..-24 (hangs 19 mm under the floor so its long arm can rise 15 mm without touching it), x 14..95, z 17..126 plus a tab to z 142 for rod A
  union() {
    translate([14,-27,17]) cube([81,3,109]);
    translate([60,-27,125]) cube([30,3,17]);
    for (z=[35,105]) translate([ROCK_PIV[0]-4,-32.5,z]) cube([8,8.5,8]);   // pivot ears
  }
  for (z=[34,104]) translate([ROCK_PIV[0],ROCK_PIV[1],z]) cylinder(d=4.4,h=10,$fn=20);
}
// ---- gear test jig: holds the sector gear, idler, driver gear and pawl at their real positions so the mesh can be tried by hand ----
module p_gear_jig() translate([0,0,0]) linear_extrude(4) difference() {
  hull() for (p=VERT ? [[X_H,Y_H],P_I,[CAM[0],CAM[1]]] : [[X_H,Y_H],P_I,[CAM[0],CAM[1]],PAWL_P]) translate([p[0]-X_H,p[1]-Y_H]) circle(r=10);
  translate([0,0]) circle(d=6.6,$fn=32);                                   // hinge shaft (6 mm rod) under the sector gear
  translate([P_I[0]-X_H,P_I[1]-Y_H]) circle(d=4.6,$fn=32);                  // idler axle (4 mm rod)
  translate([CAM[0]-X_H,CAM[1]-Y_H]) circle(d=6.6,$fn=32);                  // cam shaft (6 mm rod) under the driver gear
  if (!VERT) translate([PAWL_P[0]-X_H,PAWL_P[1]-Y_H]) circle(d=4.6,$fn=32);   // pawl pivot (4 mm rod). In the vertical build the pawl pivot sits over the idler, so the pawl has its own jig
}
// pawl test jig (vertical build): the sector gear on the hinge rod, the pawl on its spacer, the cable post and the band pin. No idler, so nothing is in the pawl's way.
module p_pawl_jig() linear_extrude(4) difference() {
  hull() for (p=[[X_H,Y_H],PAWL_P,CABLE_G,BAND_H]) translate([p[0]-X_H,p[1]-Y_H]) circle(r=10);
  circle(d=6.6,$fn=32);
  for (p=[PAWL_P,CABLE_G,BAND_H]) translate([p[0]-X_H,p[1]-Y_H]) circle(d=4.6,$fn=32);
}
// ---- trip mechanism for the vertical concept ---------------------------------------------------------------------------
// A 4 mm shaft lies along z just above the kill board and passes through both walls and plates A and B. The trip plate is clamped to it inside the tunnel.
// Arm A (outside the +z wall) lifts the foot on the pawl; arm B (beside the stop disc) lifts the plunger through push-rod B. Local frame: shaft at the origin.
module p_trip_plate() difference() {                           // 42 wide, 34 long flap hanging off the shaft toward the rear (top)
  union() {
    translate([-TRIP_PL,-1.5,-21]) cube([TRIP_PL,3,42]);
    translate([0,0,-21]) cylinder(d=9,h=42,$fn=32);
    for (z=[-21,18]) translate([-TRIP_PL,-3,z]) cube([4,4.5,3]);   // small lips so a paw does not slide off the end
  }
  translate([0,0,-22]) cylinder(d=4.4,h=44,$fn=24);
  for (z=[-14,14]) translate([0,0,z]) grub(0);                   // M3 grub screws onto the shaft
  for (z=[-10,10]) translate([-TRIP_PL+8,-3,z]) rotate([-90,0,0]) cylinder(d=3.4,h=6,$fn=16);   // holes for the return band
}
module trip_arm2d(L) { circle(d=12,$fn=32); hull() { circle(d=6,$fn=24); rotate(TRIP_BETA) translate([L,0]) circle(d=6,$fn=24); } }   // hub plus a constant 6 mm bar
module p_trip_arm_a() difference() {                           // z 0..6, pushes up on the foot of the pawl; the return band hooks into the hole near the tip
  linear_extrude(6) difference() { trip_arm2d(TRIP_LA); circle(d=4.4,$fn=24); rotate(TRIP_BETA) translate([TRIP_LA-7,0]) circle(d=3.4,$fn=16); }
  translate([0,0,3]) rotate([0,0,180]) grub(0);
}
module p_trip_arm_b() difference() {                           // z 0..6, tip has a slot for the 3 mm push-rod B (the arm swings about 5 mm across it)
  linear_extrude(6) difference() { trip_arm2d(TRIP_LB); circle(d=4.4,$fn=24); }
  translate([0,0,3]) rotate([0,0,180]) grub(0);
  hull() for (dx=[-8,2]) translate([TRIP_LB*cos(TRIP_BETA)+dx,TRIP_LB*sin(TRIP_BETA)-10,3]) rotate([-90,0,0]) cylinder(d=3.8,h=20,$fn=16);
}
// pawl for the vertical concept. The pivot sits on the tangent to the ring at the engaged valley (PAWL_P is 44.6 from the hinge, the nose 33 from it and the pivot-to-nose line is
// square to the radius), so the ring load runs along the pawl, there is no torque to jam it, and the nose lifts straight off the tooth when the pawl turns anticlockwise.
// (The first print had the pivot almost in line with the radius: the nose swung along the ring and caught the next tooth.) The arm runs down to a flat foot that arm A pushes up from below.
NOSE_SH = 0.6;                                                  // nose shrink (mm). 0.35 caught the neighbouring tooth between 6 and 8 deg of lift in the sweep test; 0.6 is clear all the way
// Release: the pawl turns anticlockwise to lift the nose. A 12 mm tail on the far side of the pivot carries a cable hole; a thin cable pulls it along its path (T_DIR),
// and a rubber band from the same hole to a pin on the opposite side pulls it back. 12 degrees of lift is about 2.5 mm of cable.
PAWL_TAILV = 12;
TAIL_REL = -PAWL_TAILV * NOSE_BASE / norm(NOSE_BASE);           // tail end in the pawl frame, opposite the nose
TAIL_W   = PAWL_P + TAIL_REL;                                    // in plate coordinates
T_DIR    = [-TAIL_REL[1], TAIL_REL[0]] / PAWL_TAILV;             // unit direction the tail moves as the pawl lifts
CABLE_G  = TAIL_W + 50 * T_DIR;                                  // guide post for the cable (the cable pulls the tail toward it)
BAND_H   = TAIL_W - 25 * T_DIR;                                  // anchor pin for the return band
SAFETY_P = TAIL_W + 6.5 * T_DIR;                                 // safety bolt sits just in the tail's way
module p_pawl_v() difference() {
  union() {
    linear_extrude(4) difference() {
      union() {
        offset(delta=-NOSE_SH) polygon(NOSE);
        hull() { translate(NOSE_BASE) circle(r=2,$fn=16); translate(ringpt(41,30.6)) circle(r=3.5,$fn=20); }   // neck: straight out from the nose to the arc
        for (a=[27:6:60]) hull() { translate(ringpt(41,a)) circle(r=3.5,$fn=20); translate(ringpt(41,a+6)) circle(r=3.5,$fn=20); }   // arc round the outside of the ring (1 mm clear of the tooth tips)
        hull() { translate(ringpt(41,66)) circle(r=3.5,$fn=20); circle(r=5); }
        hull() { circle(r=5); translate(TAIL_REL) circle(r=4,$fn=24); }                   // tail
      }
      circle(d=4.4,$fn=24);
    }
  }
  translate([TAIL_REL[0],TAIL_REL[1],-1]) cylinder(d=1.6,h=6,$fn=12);                  // cable hole
  translate(TAIL_REL*0.55 + [0,0,-1]) cylinder(d=3.2,h=6,$fn=16);                      // return band hole
}
module p_cable_post() difference() { cylinder(d=6,h=22,$fn=24); translate([0,0,-1]) cylinder(d=4.4,h=24,$fn=20); }   // on a 4 mm pin between plates A and B, wire passes round it
module p_band_pin()   difference() { cylinder(d=7,h=10,$fn=24); translate([0,0,-1]) cylinder(d=4.4,h=12,$fn=20); }    // anchor for the return band, on a 4 mm pin
module p_pawl_stub()  difference() { cylinder(d=8,h=8,$fn=24); translate([0,0,-1]) cylinder(d=4.4,h=10,$fn=20); }     // spacer on the pivot pin under the pawl
// ---- plates ---------------------------------------------------------------------------------------------------------------
module plate_hull() { if (VERT) translate([-182,-22]) square([130,172]); else translate([-215,-3]) square([270,288]); }   // vertical: covers the sector, idler, driver (y to 144), pawl and cable posts
PLUNGER_BAND_D = [CAM[0]-10, CAM[1]+11];  // anchor pin for the plunger's return band (vertical concept), in plate D
TRIP_BAND_A = [-62,-12];                 // anchor pin for the trip-plate return band (vertical concept), in plate A

ROD_HOLES = VERT ? [[-176,-16],[-58,-16],[-176,144],[-58,144],[-58,60]] : [[-205,5],[45,5],[-205,272],[45,272],[-85,272]];
WALL_SCR = [[-135,25],[-135,80],[-75,25],[-75,80],[-15,25],[-15,80]];
module plate_holes(kind) {
  translate(CAM) circle(d=SBORE);
  if (kind!="D") { translate([X_H,Y_H]) circle(d=SBORE); translate(P_I) circle(d=BORE); if (!VERT || kind=="B") translate(PAWL_P) circle(d=4.4); }   // vertical: the pawl pivot is a stub from plate B only (it sits over the idler)
  if (kind!="A") { translate(P_P1) circle(d=BORE); translate(P_P2) circle(d=BORE); translate(P_P3) circle(d=BORE); translate(ANCH) circle(d=BORE); translate(P_GD) circle(d=ABORE+0.4); }
  if (kind=="A") for (p=WALL_SCR) translate(p) circle(d=3.4,$fn=16);
  if (kind=="B") translate(VERT ? SAFETY_P : [PAWL_P[0]+PAWL_TAIL,PAWL_P[1]+13]) circle(d=4.4,$fn=24);          // safety bolt (vertical: just in the way of the tail)
  if (VERT && kind!="D") { translate(CABLE_G) circle(d=4.4,$fn=20); translate(BAND_H) circle(d=4.4,$fn=20); }
  for (p=ROD_HOLES) translate(p) circle(d=6.4,$fn=24);
  if (VERT && kind!="D") translate(TRIP) circle(d=4.6,$fn=20);                   // trip shaft (vertical concept)
  if (VERT && kind=="D") translate(PLUNGER_BAND_D) circle(d=3.4,$fn=16);

}
module plate(kind) { linear_extrude(3) difference() { offset(r=6) offset(delta=-6) intersection() { plate_hull(); if (kind=="D" && !VERT) translate([-215,45]) square([270,250]); }  plate_holes(kind); } }
module plate_c2d() difference() {                       // bracket on the outside of the -z wall: holds the cam shaft end, stop disc and plunger guide
  hull() { translate([-150,20]) square([100,70]); translate(CAM) circle(r=25); translate([CAM[0]-18,CAM[1]+60]) square([36,45]); }
  translate(CAM) circle(d=SBORE);
  for (p=[[-135,40],[-135,80],[-70,40],[-70,80]]) translate(p) circle(d=3.4,$fn=16);
  for (x=[-10,10]) for (y=[6,34]) translate([CAM[0]+x,CAM[1]+58+y]) circle(d=3.4,$fn=16);
}
module p_plate_c() linear_extrude(3) plate_c2d();

// ---- tunnel --------------------------------------------------------------------------------------------------
ROOF_X_REAR = [-148,-124,-100];  ROOF_X_MID = [-50,-15];  ROOF_X_FRONT = [40,90,140];
module wall_profile() translate([-156,2]) square([306,92]);               // y 2 .. 94, roof sits on top
module p_wall_a(plus=false) {            // plus: the +z wall (plate A on its outer face); otherwise the -z wall (plate C on its outer face)
  difference() {
    linear_extrude(6) intersection() { wall_profile(); translate([-156,-20]) square([171,140]); }
    translate([-3,0,3]) cube([18,200,4]);                                 // lap rebate (top half)
    for (y=[20,70]) translate([6,y,-1]) cylinder(d=3.4,h=8,$fn=16);
    for (y=[38,62,86]) translate([-153,y,-1]) cylinder(d=3.4,h=8,$fn=16);                       // M3 x 16 into the rear wall's end face
    for (x=ROOF_X_REAR) translate([x,94.01,3]) rotate([90,0,0]) cylinder(d=2.6,h=12,$fn=12);   // roof screw pilots
    translate([X_H,Y_H,-1]) cylinder(d=6.4,h=8,$fn=24);                                              // hinge shaft (6 mm rod)
    if (VERT) translate([TRIP[0],TRIP[1],-1]) cylinder(d=4.6,h=8,$fn=20);                              // trip shaft (vertical concept)
    for (p=[[-56,9],[-44,9],[-110.4,10.35],[-98.4,10.35]]) for (zz=[-0.01,6.01]) translate([p[0],p[1],zz]) cylinder(d=2.6,h=8,center=true,$fn=12);   // band-post and arm-stop pilots, either face
    for (x=ROOF_X_MID) translate([x,94.01,3]) rotate([90,0,0]) cylinder(d=2.6,h=12,$fn=12);
    if (plus) for (p=WALL_SCR) translate([p[0],p[1],6.01]) cylinder(d=2.6,h=8,center=true,$fn=12);              // plate A screw pilots, outer face
    else for (p=[[-135,40],[-135,80],[-70,40],[-70,80]]) translate([p[0],p[1],-0.01]) cylinder(d=2.6,h=8,center=true,$fn=12);   // plate C pilots, outer face
  }
  if (!VERT) translate([-150,0,0]) difference() { cylinder(d=12,h=6); translate([0,0,-1]) cylinder(d=BORE,h=8,$fn=32); }   // floor hinge lug (horizontal build only)
}
module p_wall_b() {
  difference() {
    linear_extrude(6) intersection() { wall_profile(); translate([-3,-20]) square([153,140]); }
    translate([-3,0,-1]) cube([18,200,4]);                                // lap rebate (bottom half)
    for (y=[20,70]) translate([6,y,-1]) cylinder(d=3.4,h=8,$fn=16);
    for (x=ROOF_X_FRONT) translate([x,94.01,3]) rotate([90,0,0]) cylinder(d=2.6,h=12,$fn=12);
  }
}
module p_rear_wall() difference() {
  cube([6,86,90]);                                                         // x -156..-150, y 8..94 (8 mm slit above the floor clears the hinge), z -45..45
  for (y=[22,62]) for (z=[15,75]) translate([-1,y,z]) rotate([0,90,0]) cylinder(d=4.4,h=8,$fn=20);   // mount bolts (world y 30,70; z -30,30)
  for (y=[30,54,78]) { translate([3,y,-0.01]) cylinder(d=2.6,h=11,$fn=12); translate([3,y,79.01]) cylinder(d=2.6,h=11,$fn=12); }   // pilots for the wall screws (both end faces)
  for (z=[45,75]) translate([3,86.01,z]) rotate([90,0,0]) cylinder(d=2.6,h=11,$fn=12);                          // pilots for the roof screws (top edge)
}
// roof sections: local x along the tunnel, z across (102 wide = tunnel + both walls), y thickness 6
module roof_holes(xs) { for (x=xs) for (z=[3,99]) translate([x,-1,z]) rotate([-90,0,0]) cylinder(d=3.4,h=8,$fn=16); }
module p_roof_rear() difference() {                                         // world x -156..-70
  cube([86,6,102]);
  for (x=ROOF_X_REAR) for (z=[3,99]) translate([x+156,-1,z]) rotate([-90,0,0]) cylinder(d=3.4,h=8,$fn=16);
  for (z=[51,81]) translate([3,-1,z]) rotate([-90,0,0]) cylinder(d=3.4,h=8,$fn=16);   // M3 x 16 down into the rear wall's top edge (world z 0, 30)
}
module p_roof_mid() difference() {                                          // world x -70..26
  cube([96,6,102]);
  for (x=ROOF_X_MID) for (z=[3,99]) translate([x+70,-1,z]) rotate([-90,0,0]) cylinder(d=3.4,h=8,$fn=16);
}
module p_roof_front() difference() {
  cube([124,6,102]);
  for (x=ROOF_X_FRONT) for (z=[3,99]) translate([x-26,-1,z]) rotate([-90,0,0]) cylinder(d=3.4,h=8,$fn=16);
}

// ---- floor with in-place living-hinge treadle ----------------------------------------------------------------
// local frame: x from the hinge, y up (top surface y=0, plate y -5..0), z 14..126 (world z = local - 76 = -62..50)
ZLAP = [24,50,76,102,122];
module p_floor_a() {
  difference() {
    union() {
      translate([0,-5,14]) cube([150,5,112]);
      for (z=[36,69,102]) translate([0,0,z]) cylinder(d=10,h=14,$fn=32);                      // hinge knuckles
      translate([39,-5,2]) cube([12,17,12]);                                                   // hanger clevis block (world z -74..-62); the hanger strap sits on its outer face
      translate([39,-5,2]) cube([12,2,14]);                                                    // bridge under the floor edge
      for (z=[28,114]) translate([ROCK_PIV[0]-4,-30.5,z]) cube([8,25.6,6]);                     // rocker pivot lugs (outside the treadle window so they join the floor plate)
    }
    translate([0,0,13]) cylinder(d=BORE,h=114,$fn=24);                                         // hinge pin
    for (z=[24,120]) translate([-1,-6,z]) cube([9,12,8]);                                      // clearance for the wall lugs
    translate([12,-6,40]) cube([56,6,72]);                                                     // treadle window
    translate([45,3,1]) cylinder(d=4.4,h=14,$fn=20);                                           // hanger pin (M4, through the hanger strap and the clevis block)
    translate([82,-6,13]) cube([18,7,12]);                                                     // slot for loose rod B (world z -57)
    for (z=[28,114]) translate([ROCK_PIV[0],ROCK_PIV[1],z-1]) cylinder(d=4.4,h=8,$fn=20);      // rocker axle
    translate([140,-6,13]) cube([11,3.5,114]);                                                 // lap (bottom)
    for (z=ZLAP) translate([145,-1,z]) rotate([90,0,0]) cylinder(d=3.4,h=6,$fn=16);            // M3 x 12 lap screws (heads on top)
  }
  // treadle, printed in place inside the window, 1.2 mm living hinge at its front edge; the pin underneath presses the rocker
  union() {
    translate([14,-3.5,42]) cube([50,3.5,68]); translate([64,-1.2,42]) cube([5,1.2,68]);
    translate([17,-24,76]) rotate([-90,0,0]) cylinder(d=6,h=20.6,$fn=24);
  }
}
module p_floor_b() {
  difference() {
    union() {
      translate([0,-5,14]) cube([160,5,112]);
      for (z=ZLAP) translate([2,-9,z-6]) cube([12,4,12]);                                      // nut bosses under the lap
    }
    translate([-1,-2.5,13]) cube([11,4,114]);
    for (z=ZLAP) { translate([5,-10,z]) rotate([-90,0,0]) cylinder(d=3.4,h=8,$fn=16);
                   translate([5,-9.01,z]) rotate([-90,0,0]) cylinder(d=6.4,h=2.8,$fn=6); }   // hex nut trap in each boss
  }
}

// ---- hammer arms, bar, band posts / arm stops -------------------------------------------------------------------------------------
// The hammer arms and cranks are fixed to a 6 mm shaft that runs through the side walls at (-20, 12). The kill cam lifts a roller; two lift
// plates, a frame and two link straps raise the crank pins, which swings the arms up to the cocked (standing) position. The sear holds the frame up.
LP_W = 30;
module p_hammer_arm() difference() {                                              // +z arm. Plate z 0..6, hub boss z -6..0 (toward the tunnel centre). Along +y when standing
  union() { linear_extrude(6) hull() { circle(d=18); translate([0,L_ARM]) circle(d=12); }  translate([0,0,-6]) cylinder(d=18,h=6); }
  translate([0,0,-7]) cylinder(d=SBORE,h=14);
  translate([0,0,-3]) grub(0);
  translate([0,L_ARM,-1]) cylinder(d=4.2,h=8,$fn=20);                             // 4 mm bar rod
  translate([0,40,-1]) cylinder(d=3.4,h=8,$fn=16);                                // rubber-band hole (TEST)
}
module p_hammer_bar() difference() { cube([8,8,68]); translate([4,4,-1]) cylinder(d=4.4,h=70,$fn=20); }   // slides on a 4 mm rod through both arm tips
module p_band_post() difference() {                                               // screws to the inside of a side wall; peg points toward the tunnel centre
  union() { translate([-8,-7,0]) cube([16,14,4]); cylinder(d=6,h=14,$fn=24); translate([0,0,10]) cylinder(d=10,h=4,$fn=24); }
  for (x=[-6,6]) translate([x,0,-1]) cylinder(d=3.4,h=6,$fn=16);
}
module p_roller() difference() { cylinder(r=ROLL_R,h=9); translate([0,0,-1]) cylinder(d=4.4,h=11,$fn=20); }
// ---- brackets, mount, bait ----------------------------------------------------------------------------------------
module p_mount_plate() difference() {                                                        // 6 mm, bolts to the rear wall; 102 wide x 105 tall (y -15..90, clear of the swinging rocker)
  cube([6,105,102]);
  for (y=[45,85]) for (z=[21,81]) translate([-1,y,z]) rotate([0,90,0]) cylinder(d=4.4,h=8,$fn=20);   // world y 30,70; z -30,30
  for (y=[10,95]) for (z=[8,94]) translate([-1,y,z]) rotate([0,90,0]) cylinder(d=5,h=8,$fn=20);
}
module p_safety_tag() difference() {                                                           // red flag that sits under the bolt head
  union() { linear_extrude(3) hull() { circle(d=12); translate([34,0]) circle(d=22); } }
  translate([0,0,-1]) cylinder(d=4.6,h=6,$fn=24);
}
module hanger2d() hull() { circle(d=12); translate([LR,0]) circle(d=12); }
module p_hanger2d() difference() { hanger2d(); circle(d=4.4); translate([LR,0]) circle(d=4.4); }

// ---- tree base plate: the trap stands off the -z wall on four 10 mm printed standoffs (so the shaft ends clear the plate) ----
BASE_X = [-200, 160];  BASE_Y = [-15, 115];  STRAP_X = [-175, -60, 50, 140];
module base_plate2d() difference() {
  translate([BASE_X[0],BASE_Y[0]]) offset(r=6) offset(delta=-6) square([BASE_X[1]-BASE_X[0], BASE_Y[1]-BASE_Y[0]]);
  for (p=[[-135,40],[-135,80],[-70,40],[-70,80]]) translate(p) circle(d=3.4,$fn=16);                       // match the -z wall pilots (M3 into the wall through a 10 mm standoff)
  for (x=STRAP_X) for (y=[BASE_Y[0]+14, BASE_Y[1]-14]) translate([x-12.5,y-2.5]) square([25,5]);        // strap slots (ratchet strap or cable ties)
  for (x=[-190,150]) for (y=[0,100]) translate([x,y]) circle(d=4.4,$fn=20);                              // screw holes for fixing to a post
}

// ---- world-placed groups (used by the assembly and the fit checks) --------------------------------------------------------
module at(p, z, rz=0) translate([p[0],p[1],z]) rotate([0,0,rz]) children();
module w_walls()  { for (s=[-1,1]) translate([0,0,s>0?45:-51]) { p_wall_a(plus=(s>0)); p_wall_b(); } }
module w_roof()   { translate([-156,94,-51]) p_roof_rear(); translate([-70,94,-51]) p_roof_mid(); translate([26,94,-51]) p_roof_front(); translate([-156,8,-45]) p_rear_wall(); }
// treadle pin presses the rocker 3.7 mm from the moment of the strike until the floor starts to tilt
function dipT(t) = (t>=0 && t<61) ? 3.7 : 0;
function rockA(t) = atan(dipT(t)/(32-17));                                    // rocker angle (deg, short arm down)
// loose rods: rise of the rocker's long arm above its rest height, measured in the world (the floor tilt carries the rocker away)
function rockTipY(t,s) = let(la=rockA(t), fa=floorAng(t), xl=32+(s-32)*cos(la)-1.5*sin(la), yl=-25.5+(s-32)*sin(la)+1.5*cos(la)) plateY(xl,yl,fa);
function riseA(t) = max(0, rockTipY(t,86)+24);
function riseB(t) = max(0, rockTipY(t,CAM[0]+LUG_X-HINGE_X)+24);
function pawlAng(t) = asin(min(1, riseA(t)/PAWL_TAIL));
function plungerUp(t) = let(Th=t<=0?0:RATE*t, eng = (t>=0&&t<0.3) ? 1-smooth(t/0.3) : ((t>=0.3&&Th<352) ? 0 : (Th>=352 ? smooth((Th-352)/8) : 1))) max(7*(1-eng), riseB(t));
module w_floor(t=0) translate([HINGE_X,0,-76]) rotate([0,0,-floorAng(t)]) {
  p_floor_a(); translate([140,0,0]) p_floor_b();
  translate([ROCK_PIV[0],ROCK_PIV[1],0]) rotate([0,0,rockA(t)]) translate([-ROCK_PIV[0],-ROCK_PIV[1],0]) p_rocker();
  translate([ROCK_PIV[0],ROCK_PIV[1],28]) cylinder(d=4,h=92,$fn=16);          // 4 mm rocker axle
}
module w_hammer(t=0) {
  translate([X_H,Y_H,0]) rotate([0,0,-armPhi(t)]) {
    for (m=[0,1]) mirror([0,0,m]) translate([0,0,34]) p_hammer_arm();
    translate([-4,L_ARM-4,-34]) p_hammer_bar();
    translate([0,L_ARM,-44]) cylinder(d=4,h=88,$fn=16);                           // 4 mm bar rod
  }
  translate([X_H,Y_H,-52]) cylinder(d=6,h=124,$fn=20);                            // 6 mm hinge shaft, runs out to plate B
}
module w_posts() {
  for (m=[0,1]) mirror([0,0,m]) { translate([-50,9,45]) mirror([0,0,1]) p_band_post(); translate([-104.4,10.35,45]) mirror([0,0,1]) p_band_post(); }   // band posts and arm stops
}
module w_regear(t=0) {
  Th = t<=0 ? 0 : RATE*t;  rS = -armPhi(t);
  translate([X_H,Y_H,ZG]) rotate(rS) p_gear_sector_assy();
  translate([P_I[0],P_I[1],ZG]) rotate(meshoff(T_S,rS,T_I,BETA)) p_gear_idler();
  translate([P_I[0],P_I[1],51]) cylinder(d=4,h=19,$fn=16);                        // idler axle
  translate([CAM[0],CAM[1],ZG]) rotate(Th+DPHI) p_gear_driver();
  translate([PAWL_P[0],PAWL_P[1],61]) rotate(pawlAng(t)) { if (VERT) p_pawl_v(); else p_pawl(); }
  translate([PAWL_P[0],PAWL_P[1],51]) cylinder(d=4,h=20,$fn=16);                  // pawl pivot bolt
}
module w_stop(t=0) {
  Th = t<=0 ? 0 : RATE*t;
  at(CAM,-60,Th) p_stop_disc();
  translate([CAM[0],CAM[1]+23+plungerUp(t),-60]) p_plunger();
  translate([CAM[0],CAM[1]+58,-60]) p_plunger_guide();
  translate([CAM[0],CAM[1],-72]) cylinder(d=6,h=197,$fn=20);                       // cam shaft (6 mm rod)
}
module w_cams(t=0) { Th = t<=0?0:min(360,RATE*t); at(CAM,-73,Th) p_cam_floor(); }
module w_hangers(t=0) {
  tab = [plateX(TAB[0],TAB[1],floorAng(t)), plateY(TAB[0],TAB[1],floorAng(t))];
  ry = rollerY(t);
  hull() { translate([CAM[0],ry,-75.5]) cylinder(d=12,h=3,center=true); translate([tab[0],tab[1],-75.5]) cylinder(d=12,h=3,center=true); }   // z -77..-74
  translate([CAM[0],ry,-68]) cylinder(r=ROLL_R,h=9,center=true);
  translate([CAM[0],ry,-77]) cylinder(d=4,h=16,$fn=16);                            // roller axle (cantilevered from the strap)
}
module w_gears(t=0) {
  Th = t<=0 ? 0 : RATE*t;
  at(CAM,40+ZSH,Th) p_pc_Gc();
  at(P_GD,40+ZSH,OFF_GD-Th*15/90) p_Gd();
  at(P_P1,48+ZSH,OFF_P1-Th*4) p_p1_G1();
  at(P_P2,56+ZSH,OFF_P2+Th*16) p_p2_G2();
  at(P_P3,64+ZSH,OFF_P3-Th*80) p_p3_esc();
  at(ANCH,72+ZSH) p_anchor();
  at(P_GD,47+ZSH,OFF_GD-Th*15/90) { p_ratchet(); p_drive_pawl(); }
  at(P_GD,96+ZSH,OFF_GD-Th*15/90) p_cord_spool();
}
module w_plates() { translate([0,0,51]) plate("A"); translate([0,0,67]) plate("B"); translate([0,0,121]) plate("D"); translate([0,0,-54]) p_plate_c(); }
module w_mount() translate([-162,-15,-51]) p_mount_plate();
module w_rods() {
  for (p=ROD_HOLES) translate([p[0],p[1],51]) cylinder(d=6,h=73,$fn=16);          // M6 spacer rods through plates A, B and D
  // loose 3 mm rods: A hangs from the pawl tail, B from the plunger lug; both rest on the rocker
  ya = -24 + riseA(t_rod);  yta = PAWL_P[1] + PAWL_TAIL*sin(pawlAng(t_rod)) + 8;
  translate([PAWL_P[0]+PAWL_TAIL,ya,62]) rotate([-90,0,0]) cylinder(d=3,h=yta-ya,$fn=12);
  yb = -24 + riseB(t_rod);  ytb = CAM[1]+23+plungerUp(t_rod)+LUG_Y+14;
  translate([CAM[0]+LUG_X,yb,-57]) rotate([-90,0,0]) cylinder(d=3,h=ytb-yb,$fn=12);
}
t_rod = 0;
module w_safety() translate(VERT ? [SAFETY_P[0],SAFETY_P[1],ZG+1] : [PAWL_P[0]+PAWL_TAIL,PAWL_P[1]+13,56]) cylinder(d=4,h=25,$fn=20);   // M4 x 25 bolt through plate B, just over the pawl tail
module assembly(t=0) {
  color("silver")    w_walls();
  color("lightblue") w_roof();
  color("teal")      w_floor(t);
  color("orangered") w_hammer(t);
  color("peru")      if (TEST) w_posts();
  color("goldenrod") { w_regear(t); w_gears(t); }
  color("slategray") w_stop(t);
  color("steelblue") w_cams(t);
  color("tan")       w_hangers(t);
  color("lightgray", 0.35) w_plates();
  color("peru")      w_mount();
  color("dimgray")   w_rods();
  color("red")       w_safety();
}

// ---- PART LIST --------------------------------------------------------------------------------------------------------------
if (part=="assembly")           assembly(0);
else if (part=="assembly_strike") assembly(30);
else if (part=="assembly_lift")   assembly(tl0+T_LIFT/2);
else if (part=="gear_pc_Gc")  p_pc_Gc();
else if (part=="gear_p1_G1")  p_p1_G1();
else if (part=="gear_p2_G2")  p_p2_G2();
else if (part=="gear_p3_esc") p_p3_esc();
else if (part=="anchor")      p_anchor();
else if (part=="gear_Gd")     p_Gd();
else if (part=="ratchet")     p_ratchet();
else if (part=="drive_pawl")  p_drive_pawl();
else if (part=="cord_spool")  p_cord_spool();
else if (part=="gear_sector") p_gear_sector();
else if (part=="ratchet_ring") p_ratchet_ring();
else if (part=="pin")          p_pin(PIN_D, PIN_L);
else if (part=="standoff")     p_standoff(STANDOFF_L);
else if (part=="gear_idler")  p_gear_idler();
else if (part=="gear_driver") p_gear_driver();
else if (part=="pawl")        p_pawl();
else if (part=="pawl_v")      p_pawl_v();
else if (part=="trip_plate")  p_trip_plate();
else if (part=="trip_arm_a")  p_trip_arm_a();
else if (part=="trip_arm_b")  p_trip_arm_b();
else if (part=="rocker")      p_rocker();
else if (part=="plunger")     p_plunger();
else if (part=="plunger_guide") p_plunger_guide();
else if (part=="cam_floor")   p_cam_floor();
else if (part=="stop_disc")   p_stop_disc();
else if (part=="wall_a")      p_wall_a();
else if (part=="wall_a_plus") p_wall_a(plus=true);
else if (part=="safety_tag")  p_safety_tag();
else if (part=="wall_b")      p_wall_b();
else if (part=="rear_wall")   p_rear_wall();
else if (part=="roof_rear")   p_roof_rear();
else if (part=="roof_mid")    p_roof_mid();
else if (part=="roof_front")  p_roof_front();
else if (part=="floor_a")     p_floor_a();
else if (part=="floor_b")     p_floor_b();
else if (part=="roller")      p_roller();
else if (part=="hammer_arm")  p_hammer_arm();
else if (part=="hammer_bar")  p_hammer_bar();
else if (part=="band_post")   p_band_post();
else if (part=="mount_plate") p_mount_plate();
else if (part=="gear_jig")    p_gear_jig();
else if (part=="pawl_jig")    p_pawl_jig();
else if (part=="cable_post")  p_cable_post();
else if (part=="band_pin")    p_band_pin();
else if (part=="pawl_stub")   p_pawl_stub();
else if (part=="pawl_spacer") p_pawl_spacer();
else if (part=="plate_A")     plate("A");
else if (part=="plate_B")     plate("B");
else if (part=="plate_D")     plate("D");
else if (part=="plate_C")     p_plate_c();
else if (part=="base_plate_2d") base_plate2d();
else if (part=="plate_A_2d")  projection() plate("A");
else if (part=="plate_B_2d")  projection() plate("B");
else if (part=="plate_D_2d")  projection() plate("D");
else if (part=="plate_C_2d")  plate_c2d();
else if (part=="hanger_2d")      p_hanger2d();
