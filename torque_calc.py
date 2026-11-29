#!/usr/bin/env python3
"""Drive-torque check for the clockwork trap. Run: python3 torque_calc.py [band_force_N] [strike_energy_J]

The strike spring is re-cocked by the cam, so the cam shaft must supply (spring torque x dAlpha/dTheta) while the
bar lifts. That peak, multiplied by the gear ratio back to the drum, is what the mainspring (or test weight) must beat.
"""
import math, sys
CYC, T_DWELL, T_LIFT = 100, 60, 20          # keep in step with squirrel_trap.scad
RATIO_DRUM_TO_CAM = 90 / 15                 # drum turns 1 for every 6 turns of the cam shaft
DRUM_R = 0.030                              # m, cord spool barrel radius in the CAD
LEVER = 0.040                               # m, rubber-band lever on the kill-bar shaft
smooth = lambda u: 0 if u <= 0 else 1 if u >= 1 else 0.5 - 0.5 * math.cos(math.pi * u)

def lift_profile(n=2000):
    """alpha(t) in rad (bar swings 90 deg) against cam angle in rad, during the lift"""
    out = []
    for i in range(n + 1):
        u = i / n
        out.append((math.radians(360 * (T_LIFT / CYC) * u), math.radians(90) * smooth(u)))
    return out

def peak_ratio():
    p = lift_profile(); best = 0
    for (th0, a0), (th1, a1) in zip(p, p[1:]):
        best = max(best, (a1 - a0) / (th1 - th0))
    return best

def report(label, tau_bar, margin=2.0):
    k = peak_ratio()
    tau_cam = tau_bar * k
    tau_drum = tau_cam * RATIO_DRUM_TO_CAM * margin
    energy = tau_bar * math.radians(90)
    print(f"{label}")
    print(f"  spring torque on the bar shaft  {tau_bar:8.3f} N·m   (energy to re-cock {energy:6.2f} J)")
    print(f"  peak dAlpha/dTheta               {k:8.2f}")
    print(f"  peak torque on the cam shaft     {tau_cam:8.3f} N·m")
    print(f"  drum torque incl. x{margin:g} margin    {tau_drum:8.2f} N·m  ->  hanging weight on r={DRUM_R*1000:.0f} mm drum: {tau_drum/DRUM_R/9.81:6.1f} kg")
    print(f"  cord paid out per cycle          {math.radians(360/RATIO_DRUM_TO_CAM)*DRUM_R*1000:8.0f} mm")
    print()

band = float(sys.argv[1]) if len(sys.argv) > 1 else 2.0
report(f"TEST RIG: rubber bands, {band:g} N at the {LEVER*1000:.0f} mm lever", band * LEVER * 0.95)
if len(sys.argv) > 2:
    e = float(sys.argv[2]); report(f"FULL-STRENGTH: {e:g} J strike spring", e / math.radians(90))
else:
    report("FULL-STRENGTH: 6 J strike spring (for comparison)", 6 / math.radians(90))
