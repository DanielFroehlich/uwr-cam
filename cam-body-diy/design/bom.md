# Metric Bill of Materials (BOM): DIY Underwater Camera Housing (rev. B)

All parts are metric/DIN catalogue items from EU suppliers. Prices were checked on 2026-12-03 where a supplier article is given; "≈" marks estimates. **No parts have been ordered yet.** Dimensions marked ⚠ in [`mechanical_design.md`](mechanical_design.md) must be measured on delivery before cutting the pipe.

> **Sourcing note:** pvc-welt.de doesn't stock d140 PVC-U parts, so MCM Systeme is the only EU source for items 1–3.

## 1. Housing & mount

| # | Item | Specification | Material | Supplier / article | € |
|:-:|---|---|---|---|--:|
| 1 | PVC-U pressure pipe | d140 × **5.4** (ID 129.2, SDR 26), PN10, 1 m length → cut to **≈250 mm** (final length per mechanical_design.md §5.3). ⚠ Not an SDR 21 pipe | PVC-U | [MCM Systeme](https://www.mcm-systeme.de/PVC-U-Druckrohr-grau) **03092361** | 20.53 |
| 2 | **Festflansch mit Klebemuffe** d140 / DN125 | OD 250, plate 28, overall 81, PCD 210, 8×Ø18, grooved face, 16 bar (Cepex 05 25 140) | PVC-U | [MCM Systeme](https://www.mcm-systeme.de/PVC-Festflansch-mit-Klebemuffe) **02230** | 30.95 |
| 3 | Klebekappe d140 | Solvent-socket end cap, PN16. Base drilled Ø14.5 and tapped M16×1.5 | PVC-U | [MCM Systeme](https://www.mcm-systeme.de/PVC-Klebekappe) **040712** | 29.96 |
| 4 | Optical window | Cast PMMA (Plexiglas GS) Ø250 × 8.0, 8×Ø18 on PCD 210, polished holes | Cast PMMA | Cut-to-size service, e.g. [expresszuschnitt.de](https://www.expresszuschnitt.de/) | ≈ 29.50 |
| 5 | **Full-face flange gasket** | EN 1514-1 Form FF, DN125 PN10/16: Ø250 × 3 mm, 8×Ø18 on PCD 210, Shore A 60–70. Catalogue item matches: Ø250 × Ø146 × 3 mm (ID 146 clears the d140 pipe) | **EPDM/SBR** | [diconfa.de](https://diconfa.de/epdm-sbr-flanschdichtung-mit-loechern-3-mm-stark/) — "EPDM/SBR Flanschdichtung mit Löchern 3 mm", variant **DN125 PN10 (250 × 146 × 3 mm, 8×Ø18, Lochkreis 210)**. Not stocked by MCM or pvc-welt (both EVA rings only); also listed via idealo. Note: EPDM/SBR blend, not pure EPDM — acceptable for pool water, but for a pure-EPDM part order custom-cut from WST-Winkel ([dichtungen-online.de](https://www.dichtungen-online.de/), Langenhagen). Cepex reference code 66943 | 7.95 |
| 6 | Flange bolts | 8× M10×60 DIN 933 / ISO 4017 | A4-70 | Hornbach / Schrauben-Expert | ≈ 8.00 |
| 7 | Large washers | 16× DIN 9021 / ISO 7093 M10 (10.5×30×2.5) | A4 | Hornbach / Schrauben-Expert | ≈ 5.00 |
| 8 | Locknuts | 8× DIN 985 M10 | A4 | Hornbach / Schrauben-Expert | ≈ 3.00 |
| 9 | Window protection pads | 8× EPDM washers 10.5×30×1.5 under the front washers | EPDM | Bauhaus / Amazon.de | ≈ 4.00 |
| 10 | **Cable gland** (3 pcs: 1 fitted + 2 spares) | M16×1.5, IP68, **clamping range 4–8 mm** (Ø6.2 cable mid-range), screws into the tapped cap with its O-ring (no locknut). Prefer a TPE/CR insert over NBR if the listing says. Replace yearly | **Polyamide (PA)** | [Reichelt](https://www.reichelt.de/) **Schneider Electric ISM71502** (M16, 4–8 mm, IP68). Confirm the M16×1.5 pitch before ordering. Alternative: AGRO Syntec 1555.17.10 (M16×1.5, 5–10 mm, €0.79) | 3.60 |
| 11 | Housing pipe clamp | Ø140, rubber-lined, welded M8/M10 nut. **A4 only** (galvanised rusts in pool water) | A4 + EPDM | Hornbach / Würth / Amazon.de | ≈ 15.00 |
| 12 | Strain-relief P-clip | Rubber-lined P-clip for Ø6–8 cable + M6 A4 screw on the clamp ear | A4 + EPDM | Hornbach / Würth | ≈ 3.00 |
| 13 | Dual-pad suction lifter | 2× Ø118 pads, lever actuation, aluminium body. Prefer EPDM/silicone pads | Al + EPDM | Bauhaus / Hornbach / Amazon.de | 22.90 |
| 14 | 1" scuba ball adapters (pair) | Ø25.4 balls: one with M8 stud (lifter), one for the clamp nut. Plus nylon isolation washers | Anodised Al 6061 | Dive shop / Amazon.de | 17.50 |
| 15 | Double-ball clamp arm | 90 mm, spring, T-knob | Anodised Al + A4 | Dive shop / Amazon.de | 14.90 |
| 16 | Camera cradle (3D print) | [`camera_cradle.scad`](camera_cradle.scad), rev. B (Ø126.6 sleeve + 3 flexible centering leaves + 3 legs + snap fingers) | PETG or PA12 (SLS) | Craftcloud / Treatstock / local | ≈ 18.00 |
| 17 | Front foam ring | Closed-cell EPDM sponge tape **10 × 3 mm** (soft), ~400 mm, glued on the cradle lip: axial preload + flare seal | EPDM sponge | Amazon.de / Bauhaus | ≈ 5.00 |
| 18 | Desiccant | Indicating silica gel pouches, **10 g**, pack of 5 | Silica gel | Amazon.de | 3.20 |
| 19 | Solvent cement + cleaner | Tangit PVC-U 125 g + Tangit cleaner 125 ml | — | Bauhaus / Hornbach / MCM | 11.80 |
| 20 | Network cable + field plug | S/FTP Cat 7 PIMF Ø6.2, AWG 26/7 + toolless Cat 6A RJ45 field plug | PUR / Cu | Reichelt / Amazon.de | 8.50 |
| — | **Total housing & mount hardware** | *(excluding camera and tools)* | | | **≈ 264** |

**Removed in rev. B:**
- Bundbuchse 0110908, Losflansch 0110928 and the printed 17 mm spacer ring (`flange_spacer_ring.scad`), replaced by item 2
- EPDM IBC gasket (wrong article number 0110935, which is DN15) and the 8 trimmed D-washers, replaced by item 5
- M16×80 bolts, washers and nuts, replaced by items 6–8
- Rev. A PA66 gland with locknut (clamping 5–10 mm, too short a thread for the locknut), replaced by item 10 (nylon, 4–8 mm, tapped cap)
- Interim A4 stainless gland AGRO Progress (Ø6.0–10.5: 6.2 mm cable at its lower limit) and the adhesive heat-shrink build-up sleeve: dropped. The sleeve/jacket bond is an extra leak path, and LSZH jackets bond poorly to hot-melt
- Adhesive ballast strips (the system is buoyancy-trimmed by pipe length instead)

**Additional tools** (beyond build_guide.md §1): M16×1.5 hand tap with tap wrench and a Ø14.5 mm drill for the gland thread; a 0–10 N·m torque wrench (or a 2–25 N·m one) for the M10 flange bolts; a kitchen scale (±1 g) for the weigh-then-cut procedure.

## 2. Core electronics (reference)

| Item | Specification | Source | ≈ € |
|---|---|---|--:|
| Dahua IPC-HDW5842TM-ASE-S3 | 8 MP 4K WizMind turret, 2.8 mm fixed lens, PoE 802.3af. ⚠ Measure envelope and mass on arrival | Dahua distributor | 185.00 |
