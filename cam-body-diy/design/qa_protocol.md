# Verification & Quality Assurance Protocol: DIY Underwater Camera Housing

This document establishes the testing, quality assurance, seal inspection, and field operation protocols to guarantee 100% leak integrity and reliable performance at depths up to 5.25 m without risking expensive camera hardware.

> **Related Design Documents**:
> - Step-by-Step Construction Guide: [`build_guide.md`](build_guide.md)
> - Mechanical Sizing & Torque Derivations: [`mechanical_design.md`](mechanical_design.md)
> - Metric Bill of Materials: [`bom.md`](bom.md)
> - Requirements Baseline: [`../requirements/requirements.md`](../requirements/requirements.md)

---

## 1. Pre-Deployment Watertightness Verification Protocol

Before installing the Dahua camera, the fully assembled housing must pass a two-stage qualification test to prove hydrostatic integrity.

### Stage 1: Benchtop Immersion Verification (Low Risk)
* **Objective:** Detect macro-leaks, missing gaskets, or improperly torqued bolts at zero risk.
* **Preparation:**
  1. Assemble the housing with the front PMMA disc, EPDM gaskets, rear cap, and cable gland.
  2. Insert **3 dry colored paper towels** (e.g. blue shop towels) loosely inside the housing cavity.
  3. Close and torque the 8× M10 flange bolts crosswise in 3 passes to **8 N·m** (never above 10 N·m).
  4. Ensure the cable gland dome nut is tightened onto a test length of the $\Phi 6.2\text{ mm}$ cable.
* **Test Procedure:**
  1. Submerge the housing in a water tank, deep sink, or barrel ($0.5\text{–}1.0\text{ m}$ depth).
  2. Weight the housing down so it remains fully submerged.
  3. Inspect visually for continuous streams of air bubbles (especially around the flange perimeter and cable gland threads).
  4. Leave submerged for **2 hours**.
* **Pass Criteria:**
  - Remove housing, thoroughly dry the exterior with a towel, unbolt the front flange, and inspect the paper towels.
  - The paper towels must be **100% bone dry** with zero moisture spotting or discoloration.

---

### Stage 2: Full Pool Depth Hydrostatic Endurance Test (5.25 m / 0.55 bar)
* **Objective:** Qualify the housing against real continuous hydrostatic pressure (≥ 0.55 bar) and chlorinated water exposure for > 12 hours.
* **Preparation:**
  1. Place dry paper towels inside the housing and strap a **≥ 2.5 kg** dive weight to the outside. The empty housing (no camera, cradle or clamp) has ≈ +1.9 kg of net lift.
  2. Seal the front flange at 8 N·m (crosswise, 3 passes).
* **Test Procedure:**
  1. Lower the dummy-weighted housing to the deepest section of the pool bottom (**$5.25\text{ m}$ depth**).
  2. Secure the retrieval line to the poolside lane anchor.
  3. Maintain continuous immersion for **12 to 14 hours** (matching or exceeding full game day deployment).
* **Pass Criteria:**
  - Retrieve the housing, dry the exterior, and open the front flange.
  - Complete interior dryness must be verified. No water droplets, condensation, or dampness on paper towels.

---

### Stage 3: Thermal & Optical Burn-In Test (Dry Run)
* **Objective:** Verify thermal steady-state and condensation prevention under real electrical PoE dissipation ($7\text{–}12\text{ W}$).
* **Procedure:**
  1. Install the Dahua camera (IR illumination disabled), cradle, and a fresh **10 g** silica gel pouch inside the housing.
  2. Seal the housing in a dry, air-conditioned room ($< 45\%\text{ RH}$).
  3. Connect PoE power and initiate continuous 4K RTSP video streaming into OBS for **6 hours** while submerged in a $26\text{–}28\text{ }^\circ\text{C}$ test tub or pool.
  4. Continuously monitor internal Dahua core temperature via camera web GUI / SNMP.
* **Pass Criteria:**
  - Internal camera core temperature stabilizes $< 55\text{ }^\circ\text{C}$ (well below the $+60\text{ }^\circ\text{C}$ limit).
  - Zero internal fogging or condensation on the inside face of the PMMA window throughout the entire test.

---

## 2. Maintenance & Seal Inspection Schedule

### 2.1 EPDM Flange Gasket Inspection (Every Opening)
- **Visual Check:** Inspect the DN 125 EPDM gasket for signs of permanent compression set, surface cracking, pinholes, or debris.
- **Cleaning:** Wipe both faces with a clean microfiber cloth. Never apply petroleum jelly or mineral oil (which degrades elastomers); if lubrication is desired, use only pure high-viscosity silicone grease (e.g., Dow Corning Molykote 111).
- **Replacement Interval:** Replace primary EPDM gasket every **12 months** or after 50 compression cycles.

### 2.2 Acrylic Viewport Care
- **Chlorine Residue:** Chlorinated water leaves micro-crystalline deposits when drying. Immediately rinse the outer optical face with fresh tap water after every pool session.
- **Cleaning:** Wash only with mild dish soap and clean water. No alcohol or solvents on the clamped PMMA (stress crazing).
- **CAUTION:** NEVER use ammonia, glass cleaners (e.g., Windex), acetone, or rough paper towels on PMMA, as they cause micro-crazing and scratch optical surfaces.
- **Scratch Removal:** Minor external scratches can be polished out using acrylic polishing paste (e.g., Polywatch or Novus 2).

### 2.3 Desiccant Regeneration
- The 10 g indicating silica gel beads change color from orange (active/dry) to dark green (saturated).
- If beads show green tint, regenerate before deployment by heating the pouch on an oven tray at **$110\text{–}120\text{ }^\circ\text{C}$ for 1.5 hours** until beads return to vibrant orange.

---

## 3. Field Operation Checklist (Game Day Deployment)

### 3.1 Pre-Game Setup (Poo-side / Staging Area)
1. [ ] Inspect cable gland outer dome nut for tightness and check external cable ties on mounting bracket.
2. [ ] Confirm silica gel pouch inside cradle is active orange.
3. [ ] Check camera lens and PMMA inside face for dust or smudges.
4. [ ] Check torque of the 8× M10 flange bolts at 8 N·m in star pattern (do not exceed 10 N·m).
5. [ ] Connect PoE switch; verify live video stream and RTSP latency in OBS.

### 3.2 Underwater Mounting by Snorkeling Operator
1. [ ] Wipe target ceramic pool wall tiles with a neoprene glove or clean rag to remove algae/biofilm.
2. [ ] Wet both suction pads; press the dual-pad lifter firmly against the tiles and flip both red vacuum levers into the locked position.
3. [ ] Test suction security with a firm two-handed pull (> 30 kg force).
4. [ ] Loosen the scuba clamp arm T-handle knob with one hand.
5. [ ] Aim camera framing (Left Goal, Midfield Center, or Right Goal according to camera sector assignment).
6. [ ] Tighten the scuba clamp T-handle knob firmly. The EPDM O-rings will lock pointing against water turbulence.
7. [ ] Route the network cable along the pool gutter or wall edge, anchoring with small dive weights or tile clips to prevent swimmer snagging.

### 3.3 Post-Game Retrieval & Storage
1. [ ] Snorkeler flips suction release levers; housing floats gently upward (≈ +300…+370 g net lift) and is caught at the surface.
2. [ ] Rinse the entire assembly thoroughly with fresh tap water.
3. [ ] Towel dry the exterior before opening the front flange for storage or SD card removal.
4. [ ] Store in a cool, dark, dry storage crate away from direct sunlight.
