# Re-cocker for a DOC-type trap (DOC 200 first)

Goal: a mechanism that resets an approved DOC 200 after each strike, so the trap itself stays a standard DOC 200. This is a concept and a measurement plan. **No DOC 200 dimensions or forces are published that I could find**, so nothing here is sized yet.

## What the manual reset involves

The published reset instructions ([Predator Free NZ](https://predatorfreenz.org/?p=14353), [Greater Wellington DOC 200 sheet](https://www.gw.govt.nz/assets/Uploads/doc200-predator-trap.pdf)) say: pull back firmly on the setting handle, **push down the treadle plate while holding the handle**, then ease the handle closed slowly. So the trigger may not set itself when the handle is drawn back; the treadle may have to be held down while the bar is lowered onto it. Check this on a real trap before assuming a pull is enough.

The re-cocker would do the same four steps in order:

1. **Draw the bar back** to the fully set position, against the springs.
2. **Press and hold the treadle plate** (or whatever catches the bar).
3. **Lower the bar slowly** until it is held by the trigger.
4. **Release the treadle**, and check that the trap is set (a sensor, see `SENSORS.md`).

## Concept

- A **lever or hook** on a motor-driven shaft engages the setting handle and draws it through its arc.
- A **second cam or finger** presses the treadle during steps 2 and 3.
- A **slow return** on the lever (the gearbox or a worm drive back-driving only slowly, or a brake) makes step 3 gentle.
- A **limit switch or hall sensor** at each end of travel tells the controller when to stop.
- Why a motor: the spring energy is several joules per cycle, which clockwork can't supply (see `torque_calc.py`), but a small geared motor needs only a few milliwatt-hours.
- The test-rig gear lift, pawl and ratchet in this repo are the right shape for step 1 and step 3 (a gear drives the lever, a ratchet holds it), at a much higher torque.
- `recocker_calc.py PEAK_FORCE_N LEVER_MM SWEEP_DEG` turns measured numbers into torque, energy and battery per cycle. With the placeholder 60 N at 100 mm over 90 degrees it gives about 6 N·m peak and 6.6 J, or about 1,400 cycles from 10 Wh.

## What to measure on a real DOC 200

1. **Photos** of the open trap from the side, top and front with a ruler.
2. **Handle:** its length, hinge position, the arc it moves through, and the pull force at the end (a luggage or fishing scale), noted every 20 degrees.
3. **Does the trigger set when the handle is drawn back?** And if the treadle has to be pressed, how much force and travel it needs.
4. **Treadle:** plate size, travel, trip force.
5. **Striker bar:** length, hinge position, how far it falls, and what it rests against after a strike.
6. **Box and tunnel:** inside width, height, the tunnel design the Order requires (the DOC tunnel specification), and the space around the handle.
7. **Which DOC 200 you have** (the NZ-made one or a UK-made one) and the serial or batch marks.

With those I can draw a lever and treadle finger to fit the handle, size the motor and gears, and show it in the model.

## Open questions

- A DOC trap in a vertical tree mount: is the strike still reliable and is the treadle reachable from the tunnel?
- Does the re-cocker count as a modification to the approved trap? Ask Defra and the maker before relying on it commercially.
