# FLOW PCB — All files untested but available for access #

**Status: PRELIMINARY / NOT HARDWARE VALIDATED. Do not treat this revision as manufacturing-approved.**

These files were exported from EasyEDA Standard for the FLOW Raspberry Pi 3B+ HAT. The original export was dated 2 December 2026.

## Available in this repository

- [FLOW-BOM.csv](Manufacturing/2026-12-02/FLOW-BOM.csv) — normalized UTF-8 CSV based on the original EasyEDA BOM export.
- [FLOW-PickAndPlace.csv](Manufacturing/2026-12-02/FLOW-PickAndPlace.csv) — normalized UTF-8 CSV based on the original EasyEDA component placement export.

The [Gerber ZIP](Manufacturing/2026-12-02/FLOW-Gerber.zip) and [PCB layout PDF](Manufacturing/2026-12-02/FLOW-PCB-Layout.pdf) are also available.

**Editable EasyEDA source files (exported 4 December 2026):**
- [FLOW-Schematic-2026-12-04.json](Source/FLOW-Schematic-2026-12-04.json)
- [FLOW-PCB-2026-12-04.json](Source/FLOW-PCB-2026-12-04.json)

These source exports are two days later than the manufacturing exports. Component designators match, but complete artwork/electrical equivalence to the 2 December Gerbers is not established. Re-export manufacturing outputs from the final reviewed source if any changes were made.

## Preliminary file review

- BOM: 12 line items covering 17 individually placed components.
- Placement: 17 designators; all match the BOM, with no missing or duplicate placement designators.
- Placement sides: 16 top-side components and the 40-pin GPIO connector (J1) indicated on the bottom side.
- Gerber ZIP (reviewed separately): ZIP integrity passes; expected top/bottom copper, silkscreen, solder mask, top paste, drill, and outline files are present.
- Board outline from Gerber: approximately 65 × 56 mm. Drill output contains four corner non-plated holes, two other 3 mm non-plated holes, plated vias, and through-hole header/connector drill positions.
- The SGP40 (U5) is present in BOM and placement; its BOM unit price is blank.

## GPIO connector orientation — corrected review

**Correction to earlier review:** J1 is a **bottom-mounted** 2×20 socket with the pin sequence reversed along the connector compared with the Raspberry Pi top-side pin numbers. It is incorrect to compare equal pad numbers directly. Mapping the actual PCB footprint positions to the intended Pi header orientation gives:

| J1 PCB pad | Pi physical pin | PCB net | Expected Pi signal |
| --- | --- | --- | --- |
| 39 | 1 | 3V3 | 3V3 |
| 40 | 2 | 5V | 5V |
| 37 | 3 | SDA | I²C SDA |
| 38 | 4 | 5V | 5V |
| 35 | 5 | SCL | I²C SCL |
| 36 | 6 | GND | GND |
| 23 | 17 | 3V3 | 3V3 |
| 1 | 39 | GND | GND |
| 2 | 40 | U3_1 | GPIO21 (user signal) |

The inspected electrical assignments are **consistent with the reversed physical header mapping**. The previous critical mismatch warning was incorrect and has been withdrawn. Before plugging into a Raspberry Pi, still verify pin-1 position and the real mating face/height in the physical assembly, and complete ERC/DRC and circuit-level validation.

## BLOCKER — disconnected ground networks (source review 2026-12-04)

The editable PCB JSON assigns **three different nets** where common GND is required:

- Raspberry Pi J1 GND pins: `GND`.
- MAX98357A U3 pins **3, 11, 15 and exposed pad 17**: `U3_3`.
- SGP40 U5 pin **2 (VSS)**, pin **4 (n/a, connect to GND)** and exposed pad **7**, plus relevant decoupling returns: `U3_3`.
- VEML7700 U2 pin **3 (GND)**: `U2_3`.

In the exported design, `U3_3` and `U2_3` are **not assigned to `GND`**. This is a likely electrical design error despite apparently correct visual wire paths. Correct the schematic net names/connections, update PCB connectivity/routing and ground fill, run ERC and DRC, and **regenerate Gerber/BOM/CPL**. Do not treat the currently committed manufacturing exports as production-ready.

## Checks required before fabrication/assembly

1. **Verify Raspberry Pi 3B+ GPIO alignment and J1 socket mounting orientation.** The placement file specifies bottom-side assembly, which can be intentional, but must agree with physical stacking and the enclosure. Confirm that the female 2×20 connector mates with the correct Pi pins and is the correct board-side orientation.
2. **Complete full schematic audit against every device datasheet.** The SGP40's 4.7 Ω series VDD resistor and supply decoupling are consistent with Sensirion's reference circuit. MAX98357A, SHT40, VEML7700 and full GPIO mapping still require validation.
3. **Run EasyEDA ERC/DRC on the final source design**, verify no unconnected nets, proper power and ground connectivity, trace/clearance, silkscreen and hole-to-copper constraints.
4. **Confirm solder assembly scope and polarity/rotation in PCBWay preview** (through-hole J1/CN1 versus SMD parts). PCBWay may require manual assembly or different data for through-hole parts.
5. **Check U1 manufacturer and exact part identity**: BOM labels SHT40-N-NF as Nyfea, which must be checked against the part listing and performance expectations.
6. **Check BOM supplier availability and price**: SGP40 price is blank, and cost/stock data can change.
7. **Confirm board outline, mounting hole locations, cutouts and Z-clearance with Onshape CAD** before manufacture.
8. Compare PCBWay's parsed Gerber, BOM and CPL previews with the physical layout, including layer orientation and component footprint/pad-1 markings.

This is a **file-level consistency inspection**, not a schematic sign-off, electrical validation, manufacturing certification, or confirmation of fit.
