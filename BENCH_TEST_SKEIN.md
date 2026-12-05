# Bench test: twisted rubber skein energy store

Purpose: measure what a real skein of rubber stores and how it behaves, before the trap's reduction gearing is designed around it (`ENERGY_STORE.md`). The jig measures **torque against turns** with a torque arm and a kitchen scale. Results go into `skein_analyse.py`, which gives energy, J/kg and the size of skein the trap would need.

![jig](img/skein_jig.png)

The picture is an assembly sketch. The skein is the tan bar; block A (left) has the crank, counter dial and ratchet; block B (right) lets its shaft slide as the skein shortens; the arm rests on a pad on a kitchen scale.

## Safety

- **Wear eye protection and use a screen.** A wound skein that breaks releases its energy suddenly and whips. Never wind a skein you have not first broken on a sacrificial sample (test 1).
- Never wind past 80% of the breaking turns. Keep your head and hands out of the line of the skein while winding.
- Keep hold of the crank when unwinding. Lift the pawl only while gripping the crank.
- Test with the skein at modest size first (20 to 30 strands, about 50 g). This is not a trap and has no kill spring.

## Parts

**Print** (`./export_skein_jig.sh` writes `jig/*.stl`; PETG for the collars, crank, arm and pawl at 100% infill, the rest PLA at 40%): `block_a`, `block_b`, 2 x `hook_collar`, `crank`, `ratchet_wheel`, `hold_pawl`, `count_pinion`, `count_dial`, `torque_arm`, `scale_pad`, `rest_post`. `loop_jig` (330 mm) is for making skeins; if your bed is smaller, cut the same layout from ply (peg holes at 15, 115, 165, 215, 265, 315 mm from one end).

**Buy:**
| Item | For |
|---|---|
| 6 mm steel rod, 120 mm and 200 mm | Shaft A and shaft B |
| 4 mm steel rod, 30 mm | Dial axle |
| 3 mm rod or M3 bolt, 2 x 30 mm | Hook pins |
| M3 grub screws and nuts, 6 | Collars, crank, ratchet, pinion, arm |
| M4 x 25 bolt and nut | Pawl pivot |
| M4 x 20 bolt and nut | Crank handle |
| 6 M4 wood screws | Blocks and rest post to the base |
| Plywood 550 x 250 x 12 mm | Base |
| Kitchen scale, 1 g resolution | Torque reading (about 1 mN·m per gram at 100 mm) |
| Rubber strip, 3 mm square (about 1/8 in) | Skeins. Two types to compare: model aircraft rubber strip, and gum rubber sheet 3 mm thick cut into 3 mm strips |
| Glycerine or silicone rubber lube | Skein lubricant |
| Pencil, tape, spirit level (phone app) | Marking and levelling |

## Rubber to buy (nothing in stock yet)

Do not wait for ideal rubber. The first run only has to tell us how much energy and torque a real skein gives, and it will do that for any rubber. Prices below come from search listings, not orders; check delivery times, because several cheap sellers ship from China.

| Option | What to look for | Skein for the jig | Notes |
|---|---|---|---|
| **Solid square catapult band, 6 mm** | "6 mm solid square catapult elastic", natural latex, on eBay UK and catapult shops | 3 laps (6 strands) of 250 mm, about 50 g | Easiest to start with: few strands, thick and strong. Fewer breaking turns than thin strip |
| **Latex catapult or surgical tubing, 3 x 6 mm** | "natural latex surgical tubing 3 x 6 mm", 5 m listed at about £7.88 plus postage | 5 laps (10 strands), about 50 g | Hollow, so it behaves differently from solid strip; use it to compare, not as the final answer |
| **Model aircraft rubber strip, 1/8 in (3 mm)** | A free flight model shop (for example Arthur Williams, Wheelspin Models). Ask whether they sell loose strip | 10 laps (20 strands), about 50 g | The best energy store of the three, and the one the 1,000 J/kg figure is based on. I could not confirm a UK supplier of loose strip, so email a model shop |
| **Large office rubber bands** (natural rubber, loops) | A bag of about 500 g of the biggest natural rubber bands | Chain loops in parallel to 250 mm | Cheapest and quickest for a rough first torque curve tonight. Poor consistency; do not use for the stress-relaxation test |

Buy about 200 g of whichever you pick so you can break one skein (test 1) and keep another for tests 2 and 3. If you can, order the 6 mm solid square and the model aircraft strip and compare them.

Avoid flat exercise bands (for example TheraBand), which are far too thick and wide for this.

## Build

1. The shafts turn freely in the printed 6.4 mm bores; ream the bores if they bind and grease them lightly with PTFE or silicone grease.
2. On the plywood base, mark block A's plate at x = 60 mm and block B's plate at x = 370 mm (310 mm apart for a 250 mm free length). Screw both flanges down through their M4 holes (about 24 mm behind each plate face, 22 mm either side of the centre line).
3. Shaft A (120 mm) goes through block A's bore. On its back side (crank side), in order from the plate: the pinion (flush to the plate), the ratchet wheel (8 mm out), then the crank (14 mm further out). On its front side, a hook collar (the hook pin through its cross hole). Tighten all grub screws.
4. Dial: fit the 4 mm rod through block A's upper hole and put the dial on it, flat against the plate, meshing with the pinion. Tape a pointer at the top of the plate.
5. Pawl: M4 bolt through the plate's upper right hole and the pawl, in front of the ratchet wheel. It sits on the teeth by its own weight (keep the jig upright). If it will not seat, stick a small weight near its tip.
6. Shaft B (200 mm) goes through block B's long bore with the hook collar on the skein side (slide it until the two hook pins are 250 mm apart) and the torque arm at the far end, **at least 55 mm from the block's boss end** so that it can slide in as the skein shortens. Tighten the grub screws with the arm pointing along the base, level.
7. The arm points **toward the front of the base (-y)**, horizontal. Put the kitchen scale on the base and the scale pad on top, so that the arm's rounded tip rests on the pad. Shim the scale with card until the arm is level (check with a phone level). The rest post goes beside it to hold the arm up between readings.
8. Check the arm length: measure from the centre of shaft B to the point where the tip touches the pad. It should be 100 mm; if not, tell `skein_analyse.py` the real value as its third argument.

The winding direction is counter-clockwise looking from the skein back toward block A. Wind that way; the ratchet clicks, and the torque pushes the arm down onto the scale.

## Make a skein

1. Set two pegs 250 mm apart on the loop jig (or use a 500 mm loop of cord as a gauge). Tie one end of the rubber strip to a peg with a small knot.
2. Wind the strip around both pegs, no twist, until you have 10 laps (20 strands); tie off with a reef knot and trim.
3. Weigh the skein (to 0.1 g). Record the mass. Lube it with glycerine.
4. Slip the loop ends over the two hook pins.

A 10-lap, 250 mm skein of 3 mm strip weighs about 50 g (see the table above for the other rubbers). Strands scale with mass: the trap's 30-reset skein is about six times this.

## Test 1: breaking turns (sacrificial skein, with a screen)

Wind a skein of the same batch slowly, counting dial turns, until it breaks. Record the turns, and the turns per metre of free length. This sets the safe wind: **use 60% of it** in all the other tests, and never go past 80%. Repeat on a second skein if you can.

## Test 2: torque curve

1. Wind to 60% of the breaking turns, counting turns on the dial (one mark is one turn; the long mark is zero; 10 marks is one dial revolution). Hold the crank.
2. With the arm up on the rest post, put the scale in place, tare it with the pad on, then let the arm down onto the pad. Wait 10 s. Record the grams.
3. Unwind slowly, **gripping the crank and lifting the pawl**, stopping every 25 turns to read the scale again (lift the arm off, re-tare if needed). Record turns and grams down to zero turns.
4. Save as a CSV with the header `turns,grams` and run:
   `python3 skein_analyse.py data.csv SKEIN_MASS_G`
   It prints peak torque, the energy released, J/kg, and the skein mass the trap would need for your target. Compare J/kg with the 1,000 J/kg design basis.
5. Do the same for the other rubber type, and again at 80% of the breaking turns.

## Test 3: stress relaxation (a week)

1. Wind a fresh skein to 60% of breaking turns, lube it, and hold the wind with the pawl.
2. Read the torque once at the start (as in test 2, with the arm on the scale only for the reading), then once each day at the same time for 7 days. Keep the room temperature steady.
3. Record the torque each day. A fall of more than about 20% over the week means the cartridge needs a larger margin or a different rubber. Then unwind and compare with the fresh curve.

## Test 4: weather (cheap versions)

- **Cold:** wind to 60%, put the whole skein (off the jig, in a bag) in a freezer for 24 hours, then re-measure with a quick two-point torque reading and note any stiffening.
- **Light and ozone:** hang a wound skein on a window sill (a sleeved one next to a bare one) for a month and look for cracking or stickiness.
- **Cycles:** wind and unwind 30 times and re-measure; this matches 30 resets from one winding.

## What to write down

For each skein: rubber type and supplier, strand section, number of strands, free length, mass, breaking turns, wind used, torque curve, energy and J/kg, relaxation over a week. Send me the CSVs and the results and I'll size the reduction gearing and cartridge from the measured numbers.

## Known weak points of the jig

- The 10-tooth counter pinion meshing with the 100-tooth dial is a low-load design; the overlap check shows about 7 mm³ at the worst tooth phase even with extra spacing, so it may bind. If it does, file the teeth or count turns with tally marks on the crank instead.
- The arm must be level and 100 mm long for the torque figures to be right.
- A printed bore has friction; keep the shafts greased, and repeat a reading with the crank nudged to check it is repeatable.
- The pawl relies on gravity. Use the jig upright on a level base.
