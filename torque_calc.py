#!/usr/bin/env python3
"""Drive-weight check for the clockwork trap (spring-loaded hinged hammer, gear re-arm).

The hammer arm is pulled shut by a spring (TEST: rubber bands from the arm to a post on each side wall). A sector gear on the hinge
shaft, an idler and a driver gear on the cam shaft wind the arms back up at constant speed (T_S = T_D, so the sector gear turns about
as far as the driver does). While that happens the cam shaft must supply the spring torque x (dArmAngle / dCamAngle). That peak,
multiplied by the gear ratio back to the drum, is what the weight on the cord (or a real mainspring) must beat.

Run:  python3 torque_calc.py [band_force_N_per_side] [strike_energy_J]
Keep the constants in step with squirrel_trap.scad.
"""
import math, sys
CYC, T_DWELL, T_TILT, T_LIFT = 100, 60, 4, 20
Y_H, X_H, L_ARM = 12.0, -138.0, 52.0                   # mm: hinge height, hinge x, arm length (the arms fall forward, +x)
T_S, T_D = 40, 40                                     # sector gear and driver gear teeth (idler does not change the ratio)
POST = (-50.0, 9.0)                                   # rubber-band post
BAND_R = 40.0                                         # band hole radius on the arm
RATIO_DRUM_TO_CAM = 90 / 15                           # drum turns 1 for every 6 turns of the cam shaft
DRUM_R = 0.030                                        # m, cord spool barrel radius
G = 9.81
smooth = lambda u: 0 if u <= 0 else 1 if u >= 1 else 0.5 - 0.5 * math.cos(math.pi * u)

PHI_C, PHI_END = 74.7, -3.6                          # arm angle from vertical when closed, and when cocked (deg)
T_LIFT = (PHI_C - PHI_END) / 3.6

def phi(u):
    """arm angle from vertical (deg) at lift progress u (0 = closed, 1 = open); the lift runs at constant speed"""
    return PHI_C + (PHI_END - PHI_C) * u

def lever_arm(ph):
    """moment arm (m) of a band from the arm's band hole to the post, about the hinge"""
    a = math.radians(ph)
    hx, hy = X_H + BAND_R * math.sin(a), Y_H + BAND_R * math.cos(a)
    dx, dy = POST[0] - hx, POST[1] - hy
    d = math.hypot(dx, dy)
    rx, ry = hx - X_H, hy - Y_H
    return abs(rx * dy - ry * dx) / d / 1000.0

def peak_cam_torque(force_per_side, n=2000):
    best = 0.0
    dth = math.radians(PHI_C - PHI_END) / n
    for i in range(n):
        p0, p1 = phi(i / n), phi((i + 1) / n)
        ph = 0.5 * (p0 + p1)
        dphi = math.radians(abs(p0 - p1))
        tau = 2 * force_per_side * lever_arm(ph)         # both sides
        best = max(best, tau * dphi / dth)
    return best

F = float(sys.argv[1]) if len(sys.argv) > 1 else 2.0
tau_cam = peak_cam_torque(F)
tau_drum = tau_cam * RATIO_DRUM_TO_CAM * 2.0
print(f"TEST RIG: rubber bands, {F:g} N per side (arm swings {PHI_C:.1f} deg from closed to standing; the cam shaft turns {PHI_C-PHI_END:.0f} deg to wind it)")
print(f"  peak torque on the cam shaft     {tau_cam:8.3f} N·m")
print(f"  drum torque incl. x2 margin      {tau_drum:8.2f} N·m  ->  hanging weight on r={DRUM_R*1000:.0f} mm spool: {tau_drum/DRUM_R/G:6.1f} kg")
print(f"  cord paid out per cycle          {math.radians(360/RATIO_DRUM_TO_CAM)*DRUM_R*1000:8.0f} mm")
print()
e = float(sys.argv[2]) if len(sys.argv) > 2 else 6.0
# energy to re-cock = strike energy; average over the lift gives the cam-shaft torque scale
dphi_total = math.radians(PHI_C)
tau_spring_avg = e / dphi_total
tau_cam_full = tau_spring_avg * 2.0 * (dphi_total / math.radians(360 * T_LIFT / CYC))   # peak ~2x average slope
print(f"FULL-STRENGTH: a {e:g} J strike spring (average spring torque {tau_spring_avg:.1f} N·m on the hinge)")
print(f"  rough peak torque on the cam shaft {tau_cam_full:8.1f} N·m")
print(f"  drum torque incl. x2 margin        {tau_cam_full*RATIO_DRUM_TO_CAM*2:8.1f} N·m")
