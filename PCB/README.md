# FLOW PCB

This folder contains the editable EasyEDA designs, manufacturing exports and PCB drawings for the FLOW Raspberry Pi 3B+ HAT.

> **Prototype status:** These files are provided for documentation and review. They have **not** been fully electrically validated or approved for production. Use the same revision's files together; do not mix exports between revisions.

## Start here — latest revision

**[Revision 1.2 — 4 December 2026](Revisions/r1.2-2026-12-04)**

| File | Purpose |
| --- | --- |
| [Schematic JSON](Revisions/r1.2-2026-12-04/Source/FLOW-Schematic.json) | Editable EasyEDA schematic |
| [Gerber ZIP](Revisions/r1.2-2026-12-04/Manufacturing/FLOW-Gerber.zip) | PCB fabrication layers and drill files |
| [BOM CSV](Revisions/r1.2-2026-12-04/Manufacturing/FLOW-BOM.csv) | Component list for assembly |
| [Pick-and-place CSV](Revisions/r1.2-2026-12-04/Manufacturing/FLOW-PickAndPlace.csv) | Component coordinates, rotations and sides |
| [PCB layout PDF](Revisions/r1.2-2026-12-04/Documentation/FLOW-PCB-Layout.pdf) | Visual layout reference |

**Missing from revision 1.2:** a matching *editable PCB layout JSON* was not supplied. The latest editable PCB JSON in the repository is from **revision 1.1**, and **must not be assumed to match revision 1.2 manufacturing outputs**.

The December 4 Gerber ZIP and drawing were originally uploaded into the root of `PCB/` and are now filed with r1.2 by filename/date. **Their exact match to the r1.2 BOM and schematic has not been verified.** Confirm in EasyEDA/PCBWay previews before use.

## Revision history

| Revision | Contents | Notes |
| --- | --- | --- |
| [r1.2 — 2026-12-04](Revisions/r1.2-2026-12-04) | Schematic, Gerbers, BOM, CPL, layout PDF | Most recent uploaded export set; editable PCB JSON missing |
| [r1.1 — 2026-12-04](Revisions/r1.1-2026-12-04) | Schematic, PCB JSON, BOM, CPL | Ground corrections reported; no matching Gerber ZIP archived |
| [Early source — 2026-12-04](Revisions/early-source-2026-12-04) | Schematic and PCB JSON | Initial editable source snapshot |
| [r1.0 — 2026-12-02](Revisions/r1.0-2026-12-02) | Gerbers, BOM, CPL, layout PDF | Earlier manufacturing export; **obsolete** |

All previous filenames and revisions remain recoverable through Git history. The folder paths have been reorganized for easier browsing.

## Before ordering or assembling

1. Open the **latest schematic and matching PCB design in EasyEDA**, check every power/ground net, and run the electrical and design-rule checks (ERC/DRC).
2. **Verify the VEML7700 (U2) ground connection.** An earlier PCB source assigned its ground pad to `U2_3` rather than `GND`. It has not been demonstrated that this is corrected in r1.2.
3. Confirm the **bottom-mounted J1 40-pin socket** mates with the Raspberry Pi in the intended orientation, with pin 1, 3.3 V, 5 V and ground correctly aligned.
4. Repour copper fills and export a **fresh, consistent** set of Gerbers/BOM/pick-and-place data from the final design. Check PCBWay's fabrication and assembly previews.
5. Ensure PCBWay has acknowledged that the new manufacturing files **replace the previous version** before approving production.

The BOM and pick-and-place exports in r1.2 contain 17 placements across 12 BOM line items. This is a file consistency check, **not** confirmation that the board will work or is safe to power.

## Assembly notes

- The ICs and sensors are on the top side; the **J1 2×20 female GPIO socket is bottom-mounted**.
- **CN1** is a through-hole JST-PH 2-pin connector for the speaker; check whether through-hole installation is included in the assembly quote.
- Sensitive devices include **SHT40, VEML7700, MAX98357A and SGP40**. Ask the assembler to observe correct orientation and device-specific handling requirements, especially keeping sensor ports free of flux and contamination.
- Do not approve substitutions or unusual component orientations without checking the manufacturer part numbers and footprints.

For the overall project, see the [main README](../../README.md).
