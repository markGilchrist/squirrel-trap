#!/usr/bin/env python3
"""Size a twisted-rubber (skein) energy store for a self-resetting trap. Rough design numbers, to be replaced by bench data.
usage: python3 elastomer_calc.py [STRIKE_J] [RESETS] [DRIVE_EFF] [DESIGN_J_PER_KG] [SKEIN_LEN_MM] [WIND_FRACTION]
  STRIKE_J         energy to re-cock the kill spring (default 5, unknown for our trap)
  RESETS           resets per winding (default 30)
  DRIVE_EFF        skein -> kill spring, incl. gears and friction (default 0.5)
  DESIGN_J_PER_KG  usable energy per kg of rubber at the planned wind. Premium model-aircraft rubber returns up to about
                   10,000 J/kg near its breaking turns; 1,000 is 10% of that, leaving margin for ageing and stress
                   relaxation while the skein sits wound for weeks. (default 1000)
  SKEIN_LEN_MM     free length of the skein between its end caps (default 250)
  WIND_FRACTION    fraction of the breaking turns used (default 0.6)
Assumptions: 3.2 mm square gum strand (about 9.4 g per metre), about 100 breaking turns per inch of free length,
torque falling off as the skein unwinds. All of these need a bench test."""
import sys, math
a = [float(x) for x in sys.argv[1:]]
strike, resets, eta, jkg, length, wf = (a + [5, 30, 0.5, 1000, 250, 0.6][len(a):])[:6]
E = strike / eta * resets
mass = E / jkg
g_per_m = 9.4
strands = mass * 1000 / (g_per_m * length / 1000)
tpi = 100
turns_break = tpi * length / 25.4
turns = wf * turns_break
tavg = E / (2 * math.pi * turns)
hinge_T = strike / 1.36                       # N.m, average at the hinge over the 78 degree lift
ratio = hinge_T / (tavg * 0.6)                # gear efficiency 0.6
turns_per_reset = ratio * 1.36 / (2 * math.pi)
print(f"stored energy needed             {E:.0f} J  ({resets:.0f} resets x {strike:g} J / {eta:g})")
print(f"rubber at {jkg:.0f} J/kg            {mass:.2f} kg  (about {strands:.0f} strands, {length:.0f} mm long)")
print(f"turns: breaking about {turns_break:.0f}; wind to {turns:.0f} ({wf:.0%})")
print(f"average skein torque             {tavg*1000:.0f} mN.m (peak about 2x at full wind, falling to nearly nothing at 0 turns)")
print(f"hinge torque needed              {hinge_T:.1f} N.m average")
print(f"reduction, skein to hinge        about {ratio:.0f}:1, or {turns_per_reset:.0f} skein turns per reset")
print(f"turns used per winding           {turns_per_reset*resets:.0f} of {turns:.0f} wound")
for rpm in (500, 1000):
    print(f"winding time with a {rpm} rpm drill  {turns/rpm*60:.0f} s direct, {turns/(rpm*3)*60:.0f} s with a 3:1 step-up")
