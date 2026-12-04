# FLOW PCB — revision 1.2 files (4 December 2026)

**Status: latest uploaded export set; pending validation and PCBWay acceptance.**

## Latest revision 1.2

- [Schematic EasyEDA JSON](Source/2026-12-04-r1.2/FLOW-Schematic.json) — uploaded
- [BOM CSV](Manufacturing/2026-12-04-r1.2/FLOW-BOM.csv) — uploaded
- [Pick-and-place CSV](Manufacturing/2026-12-04-r1.2/FLOW-PickAndPlace.csv) — uploaded
- `Manufacturing/2026-12-04-r1.2/FLOW-Gerber.zip` — **manual binary upload required**
- `Manufacturing/2026-12-04-r1.2/FLOW-PCB-Layout.pdf` — **manual binary upload required**

The Gerber ZIP was opened and its internal ZIP CRC verified; it contains 13 files. The new BOM has 12 line items totaling 17 components, and the CPL includes 17 placements. BOM/CPL were converted from UTF-16 tab-separated EasyEDA exports to UTF-8 CSV for repository readability. This consistency check does **not** establish electrical correctness or fabrication readiness.

**No revised editable PCB JSON was supplied with this upload.** The latest editable PCB source still available is [revision 1.1](Source/2026-12-04-r1.1/FLOW-PCB.json). Do not assume it matches the revision 1.2 Gerbers. Upload the actual final PCB JSON from EasyEDA to finish archiving this release.

Before authorizing production, confirm the earlier VEML7700 U2 GND / `U2_3` net concern has been resolved, run ERC/DRC, verify the Gerber layers and positions, and ask PCBWay to confirm the new revision replaces all older order files.

## Earlier notes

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
