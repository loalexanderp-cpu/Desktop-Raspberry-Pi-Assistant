# FLOW PCB

This folder holds the **current PCB design exports** for FLOW, a Raspberry Pi 3 B+ desktop companion with onboard sensors and an audio amplifier.

> **Prototype — not electrically validated.** Do not treat these files as production-approved. Confirm the design in EasyEDA and PCBWay's previews before fabrication or assembly.

## Current files — r1.2 (4 December 2026)

| File | Purpose |
| --- | --- |
| [Editable schematic](Revisions/r1.2-2026-12-04/Source/FLOW-Schematic.json) | EasyEDA schematic JSON |
| [Editable PCB layout](Revisions/r1.2-2026-12-04/Source/FLOW-PCB.json) | EasyEDA PCB design JSON |
| [Gerber files](Revisions/r1.2-2026-12-04/Manufacturing/FLOW-Gerber.zip) | Board fabrication layers and drill files |
| [Bill of materials](Revisions/r1.2-2026-12-04/Manufacturing/FLOW-BOM.csv) | Component list for assembly |
| [Pick-and-place](Revisions/r1.2-2026-12-04/Manufacturing/FLOW-PickAndPlace.csv) | Component locations, orientations and sides |
| [PCB layout drawing](Revisions/r1.2-2026-12-04/Documentation/FLOW-PCB-Layout.pdf) | Visual reference for the layout |

All currently published files are grouped in **[Revisions/r1.2-2026-12-04](Revisions/r1.2-2026-12-04)**. Older exports were removed from the active repository tree to avoid accidental manufacturing with outdated files; they remain accessible in earlier Git commits.

**Editable source files complete:** the schematic and PCB layout JSON are both included. The PCB source has been parsed successfully, but agreement with the committed Gerbers and fabrication readiness still require final checking.

## PCB hardware

- Raspberry Pi 3 B+ HAT connection via a **bottom-mounted 2×20 female GPIO socket (J1)**
- **SHT40** temperature/humidity sensor
- **VEML7700** ambient light sensor
- **SGP40** VOC air-quality sensor
- **MAX98357A** I²S audio amplifier
- Through-hole **JST-PH 2-pin speaker connector (CN1)**

The BOM and pick-and-place files contain 17 components across 12 BOM line items. This file-level match does not prove electrical correctness.

## Before placing a PCBWay order

1. **Ground-net review:** The new PCB JSON assigns VEML7700 U2 pad 3, SGP40 U5 ground pads, and MAX98357A U3 ground pads to `GND`, resolving the earlier source net-name concern. Confirm their actual routed electrical continuity in EasyEDA; assigned net names alone do not prove the board has no opens.
2. Verify that the bottom-mounted J1 connector mates correctly with the Pi, especially physical pin 1 and all power pins.
3. Run **ERC and DRC**, check all connections and repour ground copper in EasyEDA.
4. Compare the current PCB JSON with the committed Gerbers; re-export Gerbers/BOM/CPL if any PCB changes were made after those manufacturing files were generated.
5. Review PCBWay's Gerber and assembly previews and confirm this revision supersedes every earlier order upload.

## Assembly guidance

Install the **J1 female header on the underside** of the PCB. Confirm whether PCBWay will assemble the through-hole J1 and CN1 connectors. Observe IC orientation and manufacturer handling requirements; keep the SHT40 and SGP40 sensor openings free of flux and contamination. Do not substitute parts without approval.

[Back to the FLOW project README](../../README.md)
