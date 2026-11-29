// Clockwork self-resetting squirrel trap, printable TEST RIG v2 (millimetres).
// Render one part with  -D 'part="name"'  (list at the bottom) or run export_stls.sh.
// Axes: x along the tunnel (entrance at +x), y up, z across. Gear train sits on the +z side.
// Positions follow the web model (cm x 10).

part      = "assembly";
$fn       = 48;

// ---- test-rig switch --------------------------------------------------------------------------------
TEST      = true;     // true: light gravity-drop bar, stops 25 mm above the floor (cam base circle).
                      // false: bar drops to 2 mm above the floor (do NOT print or run this until the test rig works).

// ---- gears -------------------------------------------------------------------------------------------
M = 1.5;  PA = 20;  BL = 0.25;  BORE = 4.4;  SBORE = 6.4;  ABORE = 8.4;  GT = 6;

// ---- timeline (s). Floor tilts first, then the bar lifts; this lets the treadle spring back and re-arm
//      the sear before the bar comes up (the carcass falls through the open floor as the bar lifts). ----
CYC = 100;  T_DWELL = 60;  T_TILT = 4;  T_LIFT = 20;  T_HOLD = 4;  T_RET = 6;
RATE = 360/CYC;
tt0 = T_DWELL;  tt1 = tt0+T_TILT;  tl0 = tt1;  tl1 = tl0+T_LIFT;  th1 = tl1+T_HOLD;  th2 = th1+T_RET;

// ---- layout ------------------------------------------------------------------------------------------
CAM = [-105, 230];
HINGE_X = -150;  IW = 90;  TAB = [45, 3];  LR = 303;  ROLL_R = 6;
// ---- spring-loaded hinged hammer: hinge at floor level, arm stands up when open, swings down 90 deg onto the floor ----
Y_C   = TEST ? 25 : 4;                 // bar underside when closed (mm above the floor)
X_H = -40;  Y_H = 12;                  // hinge (shaft through the side walls), mid-tunnel, forward of the bait
L_ARM = 52;  RC = 50;                  // arm length (bar lands at x about -89, 45 mm behind a nose at the bait), crank radius
BARY_C = Y_C + 4;                      // bar centre when closed
PHI_C = acos((BARY_C - Y_H)/L_ARM);    // arm angle from vertical when closed (0 = standing up)
DELTA = TEST ? 90 - PHI_C : 3;          // crank offset from the arm; puts the crank pin at hinge height when closed (FULL setting is a placeholder, see README)
PIN_C = Y_H + RC*cos(PHI_C+DELTA);  PIN_O = Y_H + RC*cos(DELTA);
PINX_C = X_H - RC*sin(PHI_C+DELTA); PINX_O = X_H - RC*sin(DELTA);
H     = PIN_O - PIN_C;                 // cam lift = crank pin travel
R0  = 40;                              // kill-cam base radius
function smooth(u) = u<=0 ? 0 : (u>=1 ? 1 : 0.5-0.5*cos(180*u));
function barRise(t) = t<0 ? 1 : (t<0.1 ? 1-pow(t/0.1,2) : (t<tl0 ? 0 : (t<tl1 ? smooth((t-tl0)/T_LIFT) : 1)));   // 1 = open, 0 = closed
function rollerR(t) = 276 + H*barRise(t);                                    // lift-plate roller axle height
function pinY(t)    = PIN_C + H*barRise(t);                                  // crank pin height
function armPhi(t)  = acos(min(1,(pinY(t)-Y_H)/RC)) - DELTA;                // arm angle from vertical
function floorAng(t) = t<tt0 ? 0 : (t<tt1 ? 40*smooth((t-tt0)/T_TILT) : (t<th1 ? 40 : (t<th2 ? 40*(1-smooth((t-th1)/T_RET)) : 0)));
function plateX(s,h,th) = HINGE_X + s*cos(th) + h*sin(th);
function plateY(s,h,th) = -s*sin(th) + h*cos(th);
function rollerY(t)  = plateY(TAB[0],TAB[1],floorAng(t)) + sqrt(LR*LR - pow(plateX(TAB[0],TAB[1],floorAng(t))-CAM[0],2));
function camR1(t)    = rollerY(t) - CAM[1] - ROLL_R;                        // floor cam (follower on top)
function camR2(t)    = R0 + H*(t<tl0 ? 0 : (t<tl1 ? smooth((t-tl0)/T_LIFT) :   // kill cam (follower on top, lifts the bar)
                       (t<tl1+2 ? 1 : (t<tl1+6 ? 1-smooth((t-tl1-2)/4) : 0))));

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
module cam_profile(which) {                       // pitch curve (roller centre path), then offset inward by the roller radius. 1 = floor cam, 2 = kill cam; both followers ride on top
  offset(delta=-ROLL_R) polygon([for (k=[0:239]) let(th=k*1.5, a=90-th, r=(which==1?camR1(th/RATE):camR2(th/RATE))+ROLL_R) [r*cos(a), r*sin(a)]]);
}
module p_cam_kill()  difference() { union() { linear_extrude(10) cam_profile(2); cylinder(d=16,h=20); } translate([0,0,-1]) cylinder(d=SBORE,h=24); translate([0,0,16]) grub(0); }
module p_cam_floor() difference() { union() { linear_extrude(10) cam_profile(1);  cylinder(d=16,h=18); } translate([0,0,-1]) cylinder(d=SBORE,h=22); translate([0,0,14]) grub(0); }
module p_stop_disc() {                            // notch at the bottom (270 deg) when the cam shaft is parked
  difference() {
    union() {
      linear_extrude(6) polygon([for (a=[0:3:357]) let(dd=abs(a-270), r=dd<7?23:(dd<11?23+(dd-7)*7/4:30)) [r*cos(a), r*sin(a)]]);
      cylinder(d=16,h=14);
    }
    translate([0,0,-1]) cylinder(d=SBORE,h=18);
    translate([0,0,10]) grub(0);
  }
}
// stop lever: pivots on an M4 bolt through the mid plate at (-140,196); tooth sits in the disc notch from below
module lever2d() difference() {
  union() {
    hull() { circle(r=8); translate([-20,-3]) circle(r=4); }
    hull() { circle(r=8); translate([30,-8]) square([12,8]); }
  }
  circle(d=4.4,$fn=24);  translate([20,-4]) circle(d=3.4,$fn=16);  translate([-20,-3]) circle(d=3.2,$fn=16);
}
module p_stop_lever() {                           // lever plane z 6..12, tooth finger z 0..6 (prints on its back)
  translate([0,0,6]) linear_extrude(6) lever2d();
  linear_extrude(6) polygon([[30,-1],[40,-1],[36,11],[33,11]]);
}
// sear pawl: hangs from an M4 bolt in the bracket; finger hooks over the lug on the yoke
// sear pawl: hangs from an M4 bolt (x -150). Its tooth sits under the foot of lift plate A and holds the bar open.
// Rod from the treadle pulls the right arm down; the tooth swings left and drops away.
SEAR_X = -150;  SEAR_Y = 120.5 + H;                  // pivot position (tooth top is 10 mm below the pivot)
module sear2d() difference() {
  union() {
    translate([-4,-17.5]) square([8,17.5]);            // stem
    translate([-5,-17.5]) square([7,7.5]);             // tooth, x -155..-148
    hull() { circle(r=8); translate([28,0]) circle(r=5); }   // right arm
  }
  circle(d=4.4,$fn=24);  translate([19,0]) circle(d=3.4,$fn=16);       // pivot, rod hole (x -131)
}
module p_sear() { linear_extrude(5) sear2d(); translate([-5,-17.5,0]) cube([7,7.5,24]); }   // finger reaches z -5 to meet the foot
module p_sear_bracket() {
  PY = SEAR_Y - 100;
  difference() {
    union() {
      cube([20,3,27]);                                                       // base x 0..20 (world -156..-136), z 0..27
      for (z=[7,17]) translate([0,0,z]) { hull() { cube([20,3,3]); translate([6,PY,0]) cylinder(d=18,h=3); }
                                           hull() { translate([6,PY,0]) cylinder(d=10,h=3); translate([31,PY-8,0]) cylinder(d=14,h=3); } }
    }
    translate([6,PY,-1]) cylinder(d=4.4,h=40,$fn=24);                        // sear pivot
    translate([31,PY-8,-1]) cylinder(d=4.4,h=40,$fn=24);                     // safety pin (world x -125), M4 x 70 from the back plate
    for (x=[6,14]) for (z=[3.5,23.5]) translate([x,-1,z]) rotate([-90,0,0]) cylinder(d=3.4,h=6,$fn=16);
  }
}

// ---- tunnel --------------------------------------------------------------------------------------------------
ROOF_X_REAR = [-148,-124,-100];  ROOF_X_MID = [-50,-15];  ROOF_X_FRONT = [40,90,140];
module wall_profile() translate([-156,2]) square([306,92]);               // y 2 .. 94, roof sits on top
module p_wall_a(slot=false) {
  difference() {
    linear_extrude(6) intersection() { wall_profile(); translate([-156,-20]) square([171,140]); }
    translate([-3,0,3]) cube([18,200,4]);                                 // lap rebate (top half)
    for (y=[20,70]) translate([6,y,-1]) cylinder(d=3.4,h=8,$fn=16);
    for (y=[38,62,86]) translate([-153,y,-1]) cylinder(d=3.4,h=8,$fn=16);                       // M3 x 16 into the rear wall's end face
    for (x=ROOF_X_REAR) translate([x,94.01,3]) rotate([90,0,0]) cylinder(d=2.6,h=12,$fn=12);   // roof screw pilots
    translate([X_H,Y_H,-1]) cylinder(d=6.4,h=8,$fn=24);                                              // hinge shaft (6 mm rod)
    for (x=[-118,-106]) for (zz=[-0.01,6.01]) translate([x,9,zz]) cylinder(d=2.6,h=8,center=true,$fn=12);   // band-post pilots, either face
    for (x=ROOF_X_MID) translate([x,94.01,3]) rotate([90,0,0]) cylinder(d=2.6,h=12,$fn=12);
    if (slot) {
      translate([-150,17,-1]) cube([20,14,8]);                                                     // bait drawer slot
      for (y=[11,37]) translate([-140,y,6.01]) cylinder(d=2.6,h=8,center=true,$fn=12);            // guide screw pilots
    }
  }
  translate([-150,0,0]) difference() { cylinder(d=12,h=6); translate([0,0,-1]) cylinder(d=BORE,h=8,$fn=32); }   // hinge lug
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
  translate([-131+156,-1,51-26]) rotate([-90,0,0]) cylinder(d=7,h=8,$fn=24);          // sear rod
  translate([-120+156,-1,51+30]) rotate([-90,0,0]) cylinder(d=7,h=8,$fn=24);          // stop-lever rod
  for (z=[-32.5,32.5]) translate([42,-1,51+z-3.5]) cube([16,8,7]);                                // link straps (world x -114..-98)
  for (x=[-150,-142]) for (z=[-36.5,-16.5]) translate([x+156,-1,51+z]) rotate([-90,0,0]) cylinder(d=3.4,h=8,$fn=16);   // sear bracket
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
// local frame: x from the hinge, y up (top surface y=0, plate y -5..0), z 0..152 (world z = local - 76)
module p_floor_a() {
  difference() {
    union() {
      translate([0,-5,0]) cube([150,5,152]);
      for (z=[36,69,102]) translate([0,0,z]) cylinder(d=10,h=14,$fn=32);                      // hinge knuckles
      translate([39,-5,-31]) cube([12,5,32]);                                                  // outboard wing for the hanger
      translate([39,0,-31]) cube([12,12,9]);                                                   // hanger lug
    }
    translate([0,0,-1]) cylinder(d=BORE,h=154,$fn=24);                                         // hinge pin
    for (z=[24,120]) translate([-1,-6,z]) cube([9,12,8]);                                      // clearance for the wall lugs
    translate([12,-6,40]) cube([56,6,72]);                                                     // treadle window
    translate([45,3,-32]) cylinder(d=4.4,h=12,$fn=20);                                         // strap pin, z -32..-20
    translate([38,-6,-28.2]) cube([14,20,3.4]);                                                // 3 mm strap slot, centre z -26.5
    translate([140,-6,-1]) cube([11,3.5,154]);                                                 // lap (bottom)
    for (z=[10,40,76,112,142]) translate([145,-1,z]) rotate([90,0,0]) cylinder(d=3.4,h=6,$fn=16);   // M3 x 12 lap screws (heads on top)
  }
  // treadle, printed in place inside the window, 1.2 mm living hinge at its front edge
  difference() {
    union() { translate([14,-3.5,42]) cube([50,3.5,68]); translate([64,-1.2,42]) cube([4,1.2,68]); }
    translate([19,1,50]) rotate([90,0,0]) cylinder(d=3.4,h=6,$fn=16);                          // sear rod (M3)
    translate([30,1,106]) rotate([90,0,0]) cylinder(d=3.4,h=6,$fn=16);                         // stop-lever rod (M3)
  }
}
module p_floor_b() {
  difference() {
    union() {
      translate([0,-5,0]) cube([160,5,152]);
      for (z=[10,40,76,112,142]) translate([2,-9,z-6]) cube([12,4,12]);                       // nut bosses under the lap
    }
    translate([-1,-2.5,-1]) cube([11,4,154]);
    for (z=[10,40,76,112,142]) { translate([5,-10,z]) rotate([-90,0,0]) cylinder(d=3.4,h=8,$fn=16);
                                 translate([5,-9.01,z]) rotate([-90,0,0]) cylinder(d=6.4,h=2.8,$fn=6); }   // hex nut trap in each boss
  }
}

// ---- hammer, lift assembly and links -------------------------------------------------------------------------------------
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
module p_hammer_crank() difference() {                                            // plate z 0..5, hub boss z -6..0
  union() { linear_extrude(5) hull() { circle(d=18); rotate(DELTA) translate([0,RC]) circle(d=10); }  translate([0,0,-6]) cylinder(d=18,h=6); }
  translate([0,0,-7]) cylinder(d=SBORE,h=14);
  translate([0,0,-3]) grub(0);
  rotate(DELTA) translate([0,RC,-1]) cylinder(d=4.2,h=8,$fn=20);                  // crank pin (M4)
}
module p_hammer_bar() difference() { cube([8,8,76]); translate([4,4,-1]) cylinder(d=4.4,h=78,$fn=20); }   // slides on a 4 mm rod through both arm tips
module p_band_post() difference() {                                               // screws to the inside of a side wall; peg points toward the tunnel centre
  union() { translate([-8,-7,0]) cube([16,14,4]); cylinder(d=6,h=14,$fn=24); translate([0,0,10]) cylinder(d=10,h=4,$fn=24); }
  for (x=[-6,6]) translate([x,0,-1]) cylinder(d=3.4,h=6,$fn=16);
}
module p_link() {                                                                 // strap + foot with the crank-pin slot. Origin = (x -106, frame underside)
  D = PIN_C - 106;  XO = PINX_O + 106 + 2;  XC = PINX_C + 106 - 2;
  linear_extrude(3) difference() {
    union() { translate([-6,D-6.2]) square([12,11.2-D]); translate([-6,D-6.2]) square([XO+6+2,14.4]); }
    translate([XC,D-2.2]) square([XO-XC,6.4]);                                    // slot; the pin rests on its lower edge and is lifted by it
    for (x=[-3,3]) translate([x,2.5]) circle(d=3.4,$fn=16);                       // M3 into the frame's end face
  }
}
module p_lift_plate(foot=false) difference() {
  linear_extrude(5) lift_plate2d(foot);
  for (x=[-3,9]) translate([x,-166,2.5]) rotate([-90,0,0]) cylinder(d=2.6,h=12,$fn=12);   // screw pilots from the frame (world x -108, -96)
}
module lift_plate2d(foot) difference() {                                          // origin = roller axle
  union() {
    translate([-LP_W/2,-165]) square([LP_W,173]);
    if (foot) polygon([[-LP_W/2,-165],[-47,-165],[-47,-163],[-43,-159],[-LP_W/2,-159]]);   // foot reaching back over the sear tooth; chamfer on its top tip
  }
  circle(d=4.4,$fn=24);                                                           // roller axle (M4)
  translate([-9,-(46+H)-9]) square([18,(46+H)-46+18]);                            // slot (18 wide, clears the 16 mm cam hub) for the cam shaft as the plate rises
}
module p_lift_frame() difference() {                                              // world x -114..-74, z -31..31
  cube([40,5,62]);
  for (x=[6,18]) for (z=[23.5,38.5]) translate([x,-1,z]) rotate([-90,0,0]) cylinder(d=3.4,h=8,$fn=16);   // plate screws (M3 x 16)
  for (x=[5,11]) { translate([x,2.5,-1]) rotate([0,0,0]) cylinder(d=2.6,h=12,$fn=12);                    // link-strap screws into each end face
                    translate([x,2.5,51.01]) cylinder(d=2.6,h=12,$fn=12); }
}
module p_roller() difference() { cylinder(r=ROLL_R,h=9); translate([0,0,-1]) cylinder(d=4.4,h=11,$fn=20); }
// ---- brackets, mount, bait ----------------------------------------------------------------------------------------
module p_foot_back()  difference() {                                                         // plate z -82..-79 ; slab over roof
  union() { cube([36,6,39]); translate([0,0,0]) cube([36,30,6]); }                           // z 0..39 (world -79..-40); tab z 0..6, y 0..30
  for (x=[8,32]) translate([x,-1,31]) rotate([-90,0,0]) cylinder(d=3.4,h=8,$fn=16);          // roof screws (M3x20 into wall tops)
  for (x=[8,28]) for (y=[12,24]) translate([x,y,-1]) cylinder(d=3.4,h=8,$fn=16);             // plate screws
}
module p_foot_front() difference() {                                                         // plate z 88..91 ; slab z 40..88
  union() { cube([36,6,48]); translate([0,0,42]) cube([36,30,6]); }
  for (x=[8,32]) translate([x,-1,8]) rotate([-90,0,0]) cylinder(d=3.4,h=8,$fn=16);
  for (x=[8,28]) for (y=[12,24]) translate([x,y,41]) cylinder(d=3.4,h=8,$fn=16);
}
module p_mount_plate() difference() {                                                        // 6 mm, bolts to the rear wall; 160 wide x 130 tall
  cube([6,130,160]);
  for (y=[70,110]) for (z=[50,110]) translate([-1,y,z]) rotate([0,90,0]) cylinder(d=4.4,h=8,$fn=20);   // world y 30,70; z -30,30
  for (z=[18,142]) translate([-1,15,z-4]) cube([8,100,8]);                                    // strap slots
  for (y=[10,120]) for (z=[8,152]) translate([-1,y,z]) rotate([0,90,0]) cylinder(d=5,h=8,$fn=20);
}
// bait drawer: slides through the +z wall so the bait can be changed without reaching into the tunnel
module p_bait_drawer() difference() {
  union() { cube([18,8,140]); translate([9,8,128]) cylinder(d=14,h=12,$fn=32); }               // tray + finger knob
  translate([2,4,4]) cube([14,5,34]);                                                          // bait well at the inner end
}
module p_bait_guide() difference() {                                                           // screws to the outside of the +z wall
  union() {
    cube([24,32,4]);                                                                           // flange
    translate([0,9,4]) cube([24,3,36]);                                                        // channel floor
    for (x=[0,22]) translate([x,9,4]) cube([2,14,36]);                                         // channel sides, open top
  }
  translate([2,9,-1]) cube([20,14,6]);                                                         // opening through the flange
  for (y=[3,29]) translate([12,y,-1]) cylinder(d=3.4,h=6,$fn=16);
}
module p_safety_tag() difference() {                                                           // red flag that sits under the bolt head
  union() { linear_extrude(3) hull() { circle(d=12); translate([34,0]) circle(d=22); } }
  translate([0,0,-1]) cylinder(d=4.6,h=6,$fn=24);
}
// ---- frame plates ------------------------------------------------------------------------------------------------------
module plate_outline() { translate([-220,100]) square([270,285]); }
module plate_holes(kind) {
  translate(CAM) circle(d=SBORE);
  if (kind=="front") translate(P_GD) circle(d=ABORE+0.4); if (kind=="mid") translate(P_GD) circle(d=ABORE+0.4);
  if (kind!="back") { translate(P_P1) circle(d=BORE); translate(P_P2) circle(d=BORE); translate(P_P3) circle(d=BORE); translate(ANCH) circle(d=BORE); }
  if (kind=="mid") { translate([-140,196]) circle(d=4.4); translate([-160,170]) circle(d=3.4); }    // stop-lever pivot, band post
  if (kind!="mid") for (x=[-148,-128]) for (y=[112,124]) translate([x,y]) circle(d=3.4,$fn=16);    // foot screws
  if (kind=="back") translate([-125,SEAR_Y-8]) circle(d=4.4,$fn=24);                              // safety pin
  for (p=[[-210,108],[40,108],[-210,375],[40,375],[-85,375]]) translate(p) circle(d=6.4,$fn=24);   // M6 spacer rods
}
module plate(kind) { linear_extrude(3) difference() { offset(r=6) offset(delta=-6) plate_outline(); plate_holes(kind); } }
module hanger2d() hull() { circle(d=12); translate([LR,0]) circle(d=12); }
module p_hanger2d() difference() { hanger2d(); circle(d=4.4); translate([LR,0]) circle(d=4.4); }

// ---- world-placed groups (used by the assembly and the fit checks) --------------------------------------------------------
module at(p, z, rz=0) translate([p[0],p[1],z]) rotate([0,0,rz]) children();
module w_walls()  { for (s=[-1,1]) translate([0,0,s>0?45:-51]) { p_wall_a(slot=(s>0)); p_wall_b(); } }
module w_roof()   { translate([-156,94,-51]) p_roof_rear(); translate([-70,94,-51]) p_roof_mid(); translate([26,94,-51]) p_roof_front(); translate([-156,8,-45]) p_rear_wall(); }
module w_floor(t=0) translate([HINGE_X,0,-76]) rotate([0,0,-floorAng(t)]) { p_floor_a(); translate([140,0,0]) p_floor_b(); }
module w_hammer(t=0) {
  ph = armPhi(t);
  translate([X_H,Y_H,0]) rotate([0,0,ph]) {
    for (m=[0,1]) mirror([0,0,m]) { translate([0,0,38]) p_hammer_arm(); translate([0,0,26]) p_hammer_crank(); }
    translate([-4,L_ARM-4,-38]) p_hammer_bar();
    translate([0,0,-56]) cylinder(d=6,h=112,$fn=20);                              // 6 mm shaft
    translate([0,L_ARM,-44]) cylinder(d=4,h=88,$fn=16);                           // 4 mm bar rod
    rotate(DELTA) translate([0,RC,-36]) cylinder(d=4,h=72,$fn=16);                // crank pins
  }
}
module w_lift(t=0) {
  yr = rollerR(t);
  translate([-105,yr,-10]) p_lift_plate(true);
  translate([-105,yr,5])  p_lift_plate(false);
  translate([-114,yr-170,-31]) p_lift_frame();
  translate([-105,yr,-4.5]) p_roller();
  translate([-106,yr-170,31]) p_link();
  mirror([0,0,1]) translate([-106,yr-170,31]) p_link();
}
module w_posts() { for (m=[0,1]) mirror([0,0,m]) translate([-112,9,45]) mirror([0,0,1]) p_band_post(); }
module w_sear(t=0) {
  open = (t>0 && t<tt1+1) ? 22 : 0;                       // pulled back by the treadle for most of the cycle
  translate([SEAR_X,SEAR_Y,-29]) rotate([0,0,-open]) p_sear();
  translate([-156,100,-40]) p_sear_bracket();
}
module w_stop(t=0) {
  open = (t>0 && t<tt1+1) ? 18 : 0;
  translate([-140,196,21]) rotate([0,0,-open]) p_stop_lever();
}
module w_cams(t=0) { Th = t<=0?0:min(360,RATE*t); at(CAM,-5,Th) p_cam_kill(); at(CAM,-100,Th) p_cam_floor(); at(CAM,20,Th) p_stop_disc(); }
module w_hangers(t=0) {
  tab = [plateX(TAB[0],TAB[1],floorAng(t)), plateY(TAB[0],TAB[1],floorAng(t))];
  ry = rollerY(t);
  hull() { translate([CAM[0],ry,-102.5]) cylinder(d=12,h=3,center=true); translate([tab[0],tab[1],-102.5]) cylinder(d=12,h=3,center=true); }
  translate([CAM[0],ry,-95]) cylinder(r=ROLL_R,h=9,center=true);
}
module w_gears(t=0) {
  Th = t<=0 ? 0 : RATE*t;
  at(CAM,40,Th) p_pc_Gc();
  at(P_GD,40,OFF_GD-Th*15/90) p_Gd();
  at(P_P1,48,OFF_P1-Th*4) p_p1_G1();
  at(P_P2,56,OFF_P2+Th*16) p_p2_G2();
  at(P_P3,64,OFF_P3-Th*80) p_p3_esc();
  at(ANCH,72) p_anchor();
  at(P_GD,47,OFF_GD-Th*15/90) { p_ratchet(); p_drive_pawl(); }
  at(P_GD,96,OFF_GD-Th*15/90) p_cord_spool();
}
module w_plates() { translate([0,0,-82]) plate("back"); translate([0,0,34]) plate("mid"); translate([0,0,88]) plate("front"); }
module w_feet() { translate([-156,100,-79]) p_foot_back(); translate([-156,100,40]) p_foot_front(); }
module w_mount() translate([-162,-40,-80]) p_mount_plate();
module w_rods() {                                          // 3 mm threaded rods from the treadle to the trip levers
  translate([-131,-2,-26]) rotate([-90,0,0]) cylinder(d=3,h=SEAR_Y-2,$fn=12);     // nut sits on top of the sear arm (lost motion)
  translate([-120,-2,30])  rotate([-90,0,0]) cylinder(d=3,h=190,$fn=12);     // nut sits on top of the stop lever
}
module w_bait(out=0) {                                    // out: 0 = pushed in (bait in the tunnel), 70 = pulled out for rebaiting
  translate([-149,20,-18+out]) p_bait_drawer();
  translate([-152,8,51]) p_bait_guide();
}
module w_safety() translate([-125,SEAR_Y-8,-90]) cylinder(d=4,h=70,$fn=20);   // M4 x 70 bolt that locks the sear (and so the whole trigger)
module assembly(t=0) {
  color("silver")    w_walls();
  color("lightblue") w_roof();
  color("teal")      w_floor(t);
  color("orangered") { w_lift(t); w_hammer(t); }
  color("peru")      if (TEST) w_posts();
  color("slategray") { w_sear(t); w_stop(t); }
  color("steelblue") w_cams(t);
  color("goldenrod") w_gears(t);
  color("tan")       w_hangers(t);
  color("lightgray", 0.35) w_plates();
  color("peru")      { w_feet(); w_mount(); w_bait(); }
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
else if (part=="cam_kill")    p_cam_kill();
else if (part=="cam_floor")   p_cam_floor();
else if (part=="stop_disc")   p_stop_disc();
else if (part=="stop_lever")  p_stop_lever();
else if (part=="sear")        p_sear();
else if (part=="sear_bracket") p_sear_bracket();
else if (part=="wall_a")      p_wall_a();
else if (part=="wall_a_slot") p_wall_a(slot=true);
else if (part=="bait_drawer") p_bait_drawer();
else if (part=="bait_guide")  p_bait_guide();
else if (part=="safety_tag")  p_safety_tag();
else if (part=="wall_b")      p_wall_b();
else if (part=="rear_wall")   p_rear_wall();
else if (part=="roof_rear")   p_roof_rear();
else if (part=="roof_mid")    p_roof_mid();
else if (part=="roof_front")  p_roof_front();
else if (part=="floor_a")     p_floor_a();
else if (part=="floor_b")     p_floor_b();
else if (part=="roller")      p_roller();
else if (part=="lift_plate_foot") p_lift_plate(true);
else if (part=="lift_plate")  p_lift_plate(false);
else if (part=="lift_frame")  p_lift_frame();
else if (part=="hammer_arm")  p_hammer_arm();
else if (part=="hammer_crank") p_hammer_crank();
else if (part=="hammer_bar")  p_hammer_bar();
else if (part=="link")        p_link();
else if (part=="band_post")   p_band_post();
else if (part=="foot_back")   p_foot_back();
else if (part=="foot_front")  p_foot_front();
else if (part=="mount_plate") p_mount_plate();
else if (part=="plate_back")  plate("back");
else if (part=="plate_mid")   plate("mid");
else if (part=="plate_front") plate("front");
else if (part=="plate_back_2d")  projection() plate("back");
else if (part=="plate_mid_2d")   projection() plate("mid");
else if (part=="plate_front_2d") projection() plate("front");
else if (part=="hanger_2d")      p_hanger2d();
