#!/usr/bin/env python3
"""Turn torque-arm readings into torque, energy and J/kg.
usage: python3 skein_analyse.py data.csv SKEIN_MASS_G [ARM_MM] [STRIKE_J] [RESETS]
data.csv: two columns with a header, `turns,grams` (turns of twist; the scale reading in grams at the arm). Readings taken
          while UNWINDING (the energy you can use), from the most wound state down to zero.
ARM_MM    arm length (default 100)    STRIKE_J, RESETS: what the trap needs (defaults 5 J, 30 resets, drive efficiency 0.5)"""
import sys, csv, math
f = sys.argv[1]; mass_g = float(sys.argv[2])
arm = float(sys.argv[3]) if len(sys.argv) > 3 else 100.0
strike = float(sys.argv[4]) if len(sys.argv) > 4 else 5.0
resets = float(sys.argv[5]) if len(sys.argv) > 5 else 30
rows = [(float(r[0]), float(r[1])) for r in list(csv.reader(open(f)))[1:] if r]
rows.sort()
T = [(t, g * 9.81e-3 * arm / 1000 * 1000) for t, g in rows]      # mN.m: grams -> N (x9.81e-3) x arm (m) -> N.m x1000
E = sum((T[i+1][0] - T[i][0]) * 2 * math.pi * (T[i][1] + T[i+1][1]) / 2 / 1000 for i in range(len(T) - 1))    # J
print(f"turns {T[0][0]:.0f} to {T[-1][0]:.0f}; peak torque {max(t for _, t in T):.1f} mN.m; torque at the least wound point {T[0][1]:.1f}")
print(f"energy released over that range  {E:.1f} J")
print(f"energy density                   {E/(mass_g/1000):.0f} J/kg  (design basis 1000 J/kg)")
need = strike / 0.5 * resets
print(f"for {resets:.0f} resets at {strike:g} J (drive efficiency 0.5) the store must hold {need:.0f} J")
print(f"-> skein mass at this density      {need/(E/(mass_g/1000)):.2f} kg")
print(f"   that is {need/E:.1f} times this test skein (strands, and so torque, scale with the number of test skeins)")
