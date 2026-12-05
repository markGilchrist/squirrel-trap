# Strike energy and energy store: what is known

Target from the design discussion: **at least 30 and ideally 60 resets per winding**, wound with a drill.

## What I found on strike energy

**No strike energy has been published for the approved grey squirrel traps** (DOC 200, KORO, Kania, Fenn, Perdix, Goodnature A18). Nothing I found gives joules for any of them. What exists:

- A 2024 study ([Walther et al., Pest Management Science](https://scijournals.onlinelibrary.wiley.com/doi/10.1002/ps.8011)) reports the **stored spring energy of rat traps: mean 4.12 J, from 0.71 J to 9.36 J** across models. That is stored energy, not what reaches the animal, and it is for rats.
- The older NZ work rates traps by **impact momentum** and **clamping force**, not energy ([Baker and Ellwood, PLOS ONE](https://journals.plos.org/plosone/article?id=10.1371%2Fjournal.pone.0039334); [Modifying the Victor Easy Set rat trap](https://journals.plos.org/plosone/article?id=10.1371%2Fjournal.pone.0086760): about 0.32 to 0.34 kg·m/s for a Victor). Neck strikes with little clamping force did not kill stoats quickly.
- NZ tests pass the DOC 200 for ship rat, Norway rat, stoat and hedgehog ([DOC trap summary, Nov 2023](https://www.bionet.nz/assets/Trap-summary-table-DOC-3174743-21-Nov-2023-update.pdf)). A 2025 trappers' guide says it does **not** meet the standard for ferrets, because the kill bar is often too weak for a big skull ([Save the Kiwi](https://savethekiwi.nz/wp-content/uploads/2025/04/STK-Operations-Manuals-Ferret-Trappers-Guidelines.pdf)). I found no squirrel tests.
- The Goodnature A18 gives about 18 strikes per CO2 cartridge, and the A24 about 24 ([GWCT](https://www.gwct.org.uk/game/research/predation-control/goodnature-a18-grey-squirrel-trap/)). No energy figure.
- The welfare standard: kill traps must produce irreversible unconsciousness within a set time. Sources disagree on the limit (3 minutes in the NZ pen tests; one UK blog quotes 45 seconds from an FOI reply). I have not seen the AIHTS text itself, so treat the limits as unconfirmed.

**So the strike energy for a grey squirrel is unknown.** The honest working range is about 3 to 10 J, taking rat traps as a floor. A squirrel is bigger than a rat, so the real need is probably in the upper half. Measuring a DOC 200 or Fenn Mk6 spring would give a real reference.

## What 30 and 60 resets cost in stored energy

Each reset must put at least the strike energy back into the kill spring, so the store holds at least resets x strike energy, plus losses. With 50% drive efficiency (the placeholder figure in `spring_budget.py`):

| Strike energy | Resets | Energy stored | Steel spring (100-150 J/kg) | Gas spring (~200 J/kg) | Elastomer (~500 J/kg) |
|---|---|---|---|---|---|
| 3 J | 30 | 180 J | 1.2-1.8 kg | 0.9 kg | 0.4 kg |
| 3 J | 60 | 360 J | 2.4-3.6 kg | 1.8 kg | 0.7 kg |
| 5 J | 30 | 300 J | 2.0-3.0 kg | 1.5 kg | 0.6 kg |
| 5 J | 60 | 600 J | 4-6 kg | 3.0 kg | 1.2 kg |
| 9 J | 30 | 540 J | 3.6-5.4 kg | 2.7 kg | 1.1 kg |
| 9 J | 60 | 1080 J | 7-11 kg | 5.4 kg | 2.2 kg |

The energy densities for the three spring types are my rough working figures, not checked against data sheets. Elastomer (rubber or polyurethane cord) stores several times more energy per kg than steel, but it ages in sunlight, ozone and cold, so it would need to be a replaceable cartridge. A gas spring is compact but needs a way to recompress it by drill.

**Reading the table:** 30 to 60 resets from a steel spring is heavy (2 to 11 kg) for a tree mount. It looks practical only with a low strike energy, or with elastomer or gas as the store, or with a smaller reset count.

Not yet done: the strike energy target, the AIHTS wording, and a measured DOC 200 or Fenn Mk6 spring. See `DOC200_RECOCKER.md` for the measurement list.
