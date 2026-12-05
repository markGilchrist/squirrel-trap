#!/usr/bin/env python3
"""Size a motor re-cocker for a DOC-type trap from MEASURED values.
usage: python3 recocker_calc.py PEAK_FORCE_N LEVER_MM SWEEP_DEG [CYCLE_S] [EFFICIENCY]
  PEAK_FORCE_N  peak pull at the setting handle (spring scale), at LEVER_MM from the hinge
  LEVER_MM      distance from the handle's hinge to where you pulled
  SWEEP_DEG     angle the handle turns from the struck position to fully drawn back
  CYCLE_S       time allowed to re-cock (default 20 s)
  EFFICIENCY    motor + gears + linkage (default 0.25)
The defaults printed with no arguments use PLACEHOLDER numbers, not DOC 200 data."""
import sys, math
a = [float(x) for x in sys.argv[1:]]
F, L, sweep = (a + [60, 100, 90][len(a):])[:3] if len(a) < 3 else a[:3]
cycle = a[3] if len(a) > 3 else 20.0
eta = a[4] if len(a) > 4 else 0.25
if not a: print("PLACEHOLDER inputs (not measured): 60 N at 100 mm, 90 degrees\n")
arc = math.radians(sweep)
torque = F * L / 1000                    # N.m at the handle hinge, peak
energy = 0.7 * torque * arc              # J, assumes the force averages about 0.7 of the peak over the stroke
rpm = sweep / 360 / (cycle / 60) * 1      # output speed if the whole sweep takes CYCLE_S
power_out = energy / cycle
elec = energy / eta
print(f"peak torque at the handle hinge   {torque:.2f} N.m")
print(f"energy to re-cock (est.)          {energy:.2f} J")
print(f"output speed if sweep takes {cycle:.0f} s   {rpm:.2f} rpm")
print(f"mechanical power                  {power_out*1000:.0f} mW")
print(f"battery energy per cycle          {elec:.1f} J = {elec/3.6:.1f} mWh at {eta:.0%} efficiency")
print(f"cycles per 10 Wh (about 4 AA)     {10*3600/elec:.0f}")
print("motor: needs about %.1f N.m at the output shaft with a worm or high-ratio gearbox, plus margin of 2x" % (torque * 2))
