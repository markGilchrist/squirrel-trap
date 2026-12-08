# Squirrel trap project notes for Claude

- Whenever you export or mention STL files for the user to print, send them as downloadable files with the SendUserFile tool (display "attach"), not just as paths or repo links. Re-send a file only when it has changed.
- Print files are in `stl/`. Current latch test parts: `vl_floor_lever.stl`, `vl_arm_lo.stl`. Full hammer: `vh_arm.stl`, `vh_bar.stl`, `vh_pin.stl`.
- The printer is a Prusa MK3S (about 250 x 210 mm bed).
- Self-setting snap trap (two mouldings): `stl/vs_base.stl` (prints upside down, floor face on bed, no supports, PETG) and `stl/vs_hammer.stl`. Source `vertical_snap.scad`, export with `export_vs.sh`.
- ALL-STEEL trap (current): `vertical_steel.scad`, `export_vm.sh`, notes `STEEL_TRAP.md`; reference STLs `vm_*.stl`, flat patterns `vm_plate_flat.dxf`, `vm_base_flat.dxf`, `vk_strap_flat.dxf`. The trap is built in metal, so DXFs matter more than STLs.
- Lift-to-release trap (earlier, printed base): `stl/vk_base.stl` (print upside down), `vk_hammer.stl` (steel 4x25 U strap), `vk_rocker.stl`, `vk_shaft.stl`, `vk_collar.stl`, flat pattern `vk_strap_flat.dxf`. The trap is to be built in metal. Source `vertical_lift.scad`, export `export_vk.sh`. Notes in `LIFT_TRAP.md`.
