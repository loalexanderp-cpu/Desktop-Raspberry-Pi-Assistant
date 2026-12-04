# FLOW PCB — Revision 1.1 (4 December 2026)

**Status: corrected-ground prototype, pending final verification. Not production-approved.**

This directory contains the latest EasyEDA exports provided for the FLOW Raspberry Pi 3B+ HAT. Earlier revision files remain in the dated 2026-12-02 and 2026-12-04 paths and Git history.

## Revised editable sources
- [FLOW Schematic JSON](Source/2026-12-04-r1.1/FLOW-Schematic.json)
- [FLOW PCB JSON](Source/2026-12-04-r1.1/FLOW-PCB.json)

## Revised manufacturing data
- [BOM CSV](Manufacturing/2026-12-04-r1.1/FLOW-BOM.csv)
- [Pick-and-place CSV](Manufacturing/2026-12-04-r1.1/FLOW-PickAndPlace.csv)

**Gerber ZIP is not yet uploaded for revision 1.1**: the original `Flow_Gerber_File.zip` attachment was inspected but the GitHub connection could not transfer its raw binary contents. The user must manually add it as `Manufacturing/2026-12-04-r1.1/FLOW-Gerber.zip`. Do not use the earlier December 2 Gerber for revision 1.1.

## Review summary
- Corrected source files are valid EasyEDA JSON.
- The updated Gerber ZIP was readable and passed ZIP archive integrity checking; it contains 13 Gerber/drill/document entries.
- Revised BOM lists 17 placed components in 12 line items; CPL lists 17 placements. Both were exported as UTF-16 tab-separated files and normalized to UTF-8 comma-separated CSV for GitHub.
- Revised PCB source: U3 amplifier GND pads 3, 11, 15 and 17, and U5 SGP40 ground pads 2, 4 and 7 now belong to `GND`, fixing the earlier separate `U3_3` net.
- **Remaining concern: VEML7700 U2 pad 3 (GND) is still named `U2_3`, not `GND`.** A connected copper path between these nets is not demonstrated in the source. Confirm and correct this in EasyEDA before manufacturing.
- Raspberry Pi J1 40-way socket uses a bottom-mounted reversed positional mapping; do not compare its pad numbering directly to Pi physical pin numbers. Physically verify mating direction/pin 1.
- A successful ZIP integrity check and component consistency check do not constitute an electrical/ERC/DRC sign-off.

## Before PCBWay production
1. Resolve/check the `U2_3` versus `GND` connection.
2. Run EasyEDA ERC/DRC, check unconnected ratsnest, and repour GND polygons.
3. Re-export Gerbers/BOM/CPL **from the same final revision**.
4. Inspect PCBWay layer, drill, orientation, assembly and component preview.
5. Request explicit confirmation from PCBWay that the latest revised files supersede the previous quote/order files.
