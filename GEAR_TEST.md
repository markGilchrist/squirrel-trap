# First print: gear test

> **Update (latest):** the upright-tunnel build is back at the 67.5 degree chain, so your first-print sector, idler and driver are right again. Use `stl/pawl_v.stl`, `stl/pawl_spacer.stl`, `stl/pawl_jig.stl` (new: tries the pawl without the idler in the way) and the ring. See `PAWL_RELEASE.md`.

> **Earlier update (vertical build):** the first print's pawl stuck. The sweep test in `PAWL_V2.md` found the cause: the pivot sat almost in line with the tooth radius, so the nose swung *along* the ring and caught the next tooth. `stl/pawl_v.stl`, `stl/ratchet_ring.stl`, `stl/gear_sector.stl` and `stl/gear_jig.stl` are regenerated for the vertical layout (chain at 157.5 degrees). The text below is the original procedure and still applies, but print the new files, and put the pawl pivot rod in the new jig hole (above the sector gear).

Prints: `stl/gear_sector.stl`, `stl/ratchet_ring.stl` (glue it onto the three lugs of the sector gear), `stl/gear_idler.stl`, `stl/gear_driver.stl`, `stl/pawl_v.stl` (or `legacy/stl/pawl.stl`, the earlier version with the same nose), `stl/pawl_spacer.stl` (a 6 mm tube), `stl/gear_jig.stl`.

| Part | Material | Settings |
|---|---|---|
| gear_sector, gear_idler, gear_driver | PLA | 0.2 mm layers, 4 perimeters, 30% infill, flat on the bed (gear face down) |
| pawl | PETG if you have it, else PLA | same, flat |
| gear_jig | PLA | flat, 4 mm thick |
| pawl_spacer | PLA | stand it on end or print flat; 9 mm outside, 4.6 mm hole, 6 mm tall |

Need: a 6 mm rod x 2 (about 40 mm each), a 4 mm rod x 2 (about 40 mm each), M3 grub screws if you want to fix the sector and driver (optional for this test).

## Set-up
The jig holds the real positions (hinge shaft at the bottom hole, idler axle in the middle, cam shaft at the top, pawl pivot beside the sector):
1. 6 mm rods through the bottom and top holes, a 4 mm rod through the middle hole, a 4 mm rod through the pawl hole.
2. Put the sector gear on the bottom rod, the idler on the middle rod and the driver on the top rod, all sitting directly on the jig plate. On the pawl rod, first slide on the **pawl spacer** (the 6 mm tube), then the pawl on top of it. That lifts the pawl 6 mm, to the level of the sawtooth ring on the sector gear, which is the layer above the gear teeth.
3. Pawl tip should rest on the sawtooth ring on the sector gear.

## What to check
1. Turn the driver by hand (counter-clockwise looking at the gear faces). The teeth should turn the idler, which should turn the sector gear smoothly the opposite way to the idler, with no binding.
2. The driver has 8 teeth. Past the last tooth its rim is plain, and it should clear the idler by about 2 mm with no touching.
3. Turn the sector gear by hand in the wind-up direction. The pawl should click over the ring teeth. Try to turn it back the other way: the pawl should hold.
4. Turn the driver around a full turn. Only the 8-tooth stretch should move the idler.

## If something binds
- Tooth faces rough or tight: print gears slower, or lightly file the teeth. Gears are designed with 0.25 mm backlash.
- Pawl does not hold: file the steep face of the ring teeth, or bend a rubber band over the pawl tail to press the tip down.
- Report back what you see and I'll adjust the model.
