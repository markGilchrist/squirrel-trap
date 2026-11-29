#!/usr/bin/env python3
"""Drive-weight check for the clockwork trap (vertical drop bar).

The bar assembly (bar, lift frame, two lift plates, two rods, ballast nuts) is lifted by the kill cam and dropped by gravity.
Run:  python3 torque_calc.py [bar_mass_kg] [strike_energy_J]

While the bar lifts, the cam shaft must supply (weight x dHeight/dCamAngle). That peak, multiplied by the gear ratio back to the
drum, is what the weight on the cord (or a real mainspring) must beat.
"""
import math, sys
CYC, T_DWELL, T_TILT, T_LIFT = 100, 60, 4, 20      # keep in step with squirrel_trap.scad
H = 0.045                                         # m, bar lift in TEST mode (0.068 for TEST = false)
RATIO_DRUM_TO_CAM = 90 / 15                       # drum turns 1 for every 6 turns of the cam shaft
DRUM_R = 0.030                                    # m, cord spool barrel radius
G = 9.81
smooth = lambda u: 0 if u <= 0 else 1 if u >= 1 else 0.5 - 0.5 * math.cos(math.pi * u)

def peak_slope(h=H, n=2000):
    """largest dheight/dcamangle during the lift (m per rad)"""
    best = 0.0
    for i in range(n):
        u0, u1 = i / n, (i + 1) / n
        dth = math.radians(360 * (T_LIFT / CYC)) * (u1 - u0)
        best = max(best, h * (smooth(u1) - smooth(u0)) / dth)
    return best

def report(label, force_n, h=H, margin=2.0):
    k = peak_slope(h)
    tau_cam = force_n * k
    tau_drum = tau_cam * RATIO_DRUM_TO_CAM * margin
    print(label)
    print(f"  force to lift the bar assembly   {force_n:8.2f} N   (energy per lift {force_n*h:6.3f} J over {h*1000:.0f} mm)")
    print(f"  peak dHeight/dCamAngle           {k*1000:8.1f} mm/rad")
    print(f"  peak torque on the cam shaft     {tau_cam:8.3f} N·m")
    print(f"  drum torque incl. x{margin:g} margin    {tau_drum:8.2f} N·m  ->  hanging weight on r={DRUM_R*1000:.0f} mm spool: {tau_drum/DRUM_R/G:6.1f} kg")
    print(f"  cord paid out per cycle          {math.radians(360/RATIO_DRUM_TO_CAM)*DRUM_R*1000:8.0f} mm")
    print()

m = float(sys.argv[1]) if len(sys.argv) > 1 else 0.2
report(f"TEST RIG: drop bar assembly of {m*1000:.0f} g (weigh yours and add ballast nuts to reach about 200 g)", m * G)
e = float(sys.argv[2]) if len(sys.argv) > 2 else 6.0
report(f"FULL-STRENGTH: a drop bar needing {e:g} J (about {e/0.068:.0f} N over a 68 mm fall)", e / 0.068, h=0.068)
