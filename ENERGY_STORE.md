# Energy store: a drill-wound rubber skein cartridge

Target: **30 resets per winding (60 if possible)**, at an assumed 5 J strike energy (not yet known for a grey squirrel; see `KILL_SPEC.md`). Everything below is an estimate from published rubber-motor figures and needs a bench test. Run `python3 elastomer_calc.py [STRIKE_J] [RESETS]` to change the inputs.

## Why a twisted skein

A skein of rubber strands, twisted by turning one end, is the "rubber motor" of model aircraft. Premium model rubber returns more than 4,000 ft·lb per lb near its breaking stretch, about 12,000 J/kg ([Model Aviation, rubber](https://library.modelaviation.com/article/rubber-all-you-need-know)). We need about 300 J. At a design basis of **1,000 J/kg**, a tenth of that, the store is about 0.3 kg of rubber, far lighter than a steel spring for the same energy (2 to 3 kg). The 10% basis leaves margin for the ageing and stress relaxation that rubber suffers while it sits wound for weeks. Both are unmeasured for this use.

It also winds the way you want: a drill on a hex socket turns one end of the skein while a ratchet holds it.

## Sizing (30 resets, 5 J strike, 50% drive efficiency)

| Quantity | Value |
|---|---|
| Energy stored | 300 J |
| Rubber | about 0.3 kg (about 130 strands of 3.2 mm strip, 250 mm free length) |
| Wind | about 590 turns, 60% of the roughly 980 breaking turns |
| Skein torque | about 80 mN·m average, about twice that fully wound, falling toward zero |
| Reduction to the hinge | about 76:1 (16 skein turns per reset) |
| Winding time, 500 rpm drill | 71 s direct, 24 s with a 3:1 step-up in the winder |

For **60 resets**: about 0.6 kg of rubber, about 160 mN·m average, and the reduction halves to about 38:1. The store is twice as big, so the cartridge is too.

## The cartridge

1. **Skein** between two printed end caps, inside a **tube** (PETG or a standard plastic pipe) that contains the skein if a strand breaks. Wound rubber that fails whips violently, so the containment is not optional.
2. **Fixed end:** a hook or pin in one cap. **Winding end:** a shaft with a hex socket (drill) and an output gear.
3. **Ratchet and pawl** hold the wind. Release is the lift trigger described in `COMPACT.md` and the split-role drive: the timer latch lets the skein run, and a governor keeps the lift smooth.
4. **Turn limit:** a nut travelling on a threaded rod, or a counting stop, stops the winding at about 60% of the breaking turns, so a farmer with a strong drill can't overwind it.
5. **Lubricant:** glycerine or silicone rubber lube on the skein, which also helps it last.
6. **Replaceable:** unclip two caps, drop in a new skein.

## What the cartridge costs

I have no supplier quotes, so these are rough, with their basis:

| Part | Estimate | Basis |
|---|---|---|
| Rubber, 0.3 kg | about £10 | One US listing for pure gum rubber sheet (Rubber-Cal 1/8 in x 3 ft x 16 ft at $585.99 on Zoro) works out near $40 per kg by my arithmetic. A UK supplier will differ. |
| Rubber, 0.6 kg | about £20 | Same |
| Tube, end caps, hex drive, ratchet | about £5 to 10 printed, or a few pounds from a mould in volume | My guess |
| Hardware (pin, pawl, turn stop) | about £3 to 5 | My guess |
| **Cartridge, prototype** | **about £15 to 30 for 30 resets** | |

The rubber is the cheap part. At volume, the cost would sit in tooling and quality control, which I can't estimate. Model aircraft rubber (a better energy store than gum sheet) is also unpriced here: I could not find a price for it.

A generic filled black natural rubber sheet is cheaper (about £13 per kg ex VAT at RS) but stores less energy, so it would need testing before use.

## Unknowns to test first (cheap, on the bench)

1. **Energy and torque of a real skein:** twist a known mass on a torque arm with a luggage scale and record torque against turns. Compare with the table. This sets the real J/kg.
2. **Stress relaxation:** wind it to the working turns and hold it for a week, then measure again. If torque falls by more than about 20%, the cartridge needs a bigger margin or a different rubber.
3. **Weather:** ozone, UV and cold make rubber crack. Test with a sleeve and antiozonant, or a material such as silicone or polyurethane.
4. **Strand break:** wind one past its limit in a bucket, behind a screen, to learn how it fails.
5. **Real strike energy:** the whole table scales with it.

## What changes in the trap

- The weight, spring barrel and escapement-driven lift go. The clockwork stays only as a **timer** for the 60 s dwell, released by the trip.
- The skein output drives the lift through a reduction of about 76:1 (for 30 resets). The lift parts already printed (sector, idler, driver, ratchet) are the right layout but need to carry far more torque (about 4 N·m at the hinge, against about 0.1 N·m today).
- A governor (a fan or friction brake) paces the lift.
