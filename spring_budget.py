#!/usr/bin/env python3
"""How much drill-wound spring does a self-resetting trap need?
usage: python3 spring_budget.py STRIKE_J [RESETS] [EFFICIENCY] [SPRING_J_PER_KG]
  STRIKE_J         energy the kill spring stores each time it is re-cocked (J). Not known for our trap yet.
  RESETS           resets wanted per winding (default 10)
  EFFICIENCY       drive spring to kill spring: gears, friction, damping (default 0.4)
  SPRING_J_PER_KG  usable energy of the winding spring per kg of spring steel (default 100; coiled strip or
                   torsion spring, a rough figure, check against a real spring's data sheet)
Estimates only."""
import sys
a = [float(x) for x in sys.argv[1:]]
strike = a[0] if a else 6.0
resets = a[1] if len(a) > 1 else 10
eta = a[2] if len(a) > 2 else 0.4
jkg = a[3] if len(a) > 3 else 100.0
if not a: print("PLACEHOLDER strike energy 6 J (not our measured value)\n")
per = strike / eta
tot = per * resets
print(f"energy drawn from the drive spring per reset   {per:.1f} J")
print(f"energy to store for {resets:.0f} resets            {tot:.0f} J")
print(f"spring steel needed at {jkg:.0f} J/kg              {tot/jkg:.2f} kg")
print(f"equal to a weight falling 1 m                   {tot/9.81:.1f} kg")
print("\nresets per winding for a given spring mass (strike %.1f J, eta %.2f):" % (strike, eta))
for m in (0.25, 0.5, 1.0, 1.5, 2.0):
    print(f"  {m:4.2f} kg -> {m*jkg/per:5.1f} resets")
