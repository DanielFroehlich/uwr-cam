# Engineering Design Decisions Record: DIY Underwater Camera Housing (rev. B)

This record logs the mechanical design decisions. It builds on [`requirements_decision.md`](../requirements/requirements_decision.md). **Rev. B** replaces the rev. A front closure, fasteners, pipe length, gland and cradle decisions, following [`design_review.md`](design_review.md) fixes 2–7. Each section marks what changed.

---

## 1. Structural architecture: single front opening (unchanged)
- **Concepts evaluated:** a dual-opening cylinder, a rear-access tube with a glued window, and a single front opening with a glued rear cap.
- **Selected: single front opening.** The window doubles as the only re-openable service opening. The rear is a solvent-welded cap with one cable gland. That gives the minimum number of sealed openings (requirements.md, *Mechanical & Functional*): one bolted face seal and one gland.
- The review confirmed this architecture as correct. Rev. B changes *how* the front is closed, not the architecture.

---

## 2. Catalogue parts (metric DIN, EU suppliers)

### 2.1 Pipe d140, PN10, wall 5.4 mm (label corrected)
- MCM Systeme **03092361**: d140, wall 5.4, ID **129.2**. 140/5.4 = **SDR 26**. Rev. A wrongly called it "SDR 21".
- **Constraint:** the 5.4 mm wall is a *minimum* (+0.8 tolerance, OD 0/+0.4), so the real bore is 127.6–129.6 mm. The Ø126.6 cradle with flexible centering leaves covers that whole band (§7). A generic EN 1452 PN10 (SDR 21) d140 pipe has a 6.7 mm minimum wall and a bore of ≈ 125–126.6 mm, and the cradle won't fit.
- **Sourcing:** pvc-welt.de stocks no d140 parts. MCM Systeme is the single EU source for the pipe, flange and cap.

### 2.2 Front closure: Festflansch + full-face EPDM gasket *(rev. B, replaces the Bundbuchse/Losflansch/spacer ring)*
- **Problem with rev. A.**
  - A stub flange (Bundbuchse, 14 mm collar, Ø188) with a loose backing flange is designed to clamp against a *second stub*, not a flat plate. The bolts at PCD 210 sit outside the collar, so the window had to be propped up by a 17 mm printed spacer ring and 8 trimmed rubber "D-washers".
  - With the real collar height (14 mm, not 18) the window rested on the spacer, 3 mm clear of the gasket, which means no seal.
  - Any spacer error bends the PMMA over the collar edge at about 60 MPa, which cracks it.
- **Decision.** Use a **PVC-U Festflansch mit Klebemuffe d140/DN125**, MCM **02230** (Cepex 05 25 140), €30.95. It's solvent-welded to the pipe and has a flat, grooved Ø250 face, 28 mm thick, with 8×Ø18 holes on PCD 210, which matches the window 1:1.
- **Gasket.** EN 1514-1 **Form FF (full-face)** DN125 PN10, **EPDM/SBR**, 3 mm, **Ø250/Ø146** with 8×Ø18 holes on PCD 210, from diconfa.de (bom.md item 5). One gasket covers both the seal and the bolt circle. MCM and pvc-welt only sell harder EVA ring gaskets. The EPDM/SBR blend is acceptable for pool water; pure EPDM can be custom-cut if wanted (bom.md).
- **Result.**
  - The window is supported over its full face.
  - One elastomer in one load path, so torque controls compression again.
  - **10 parts deleted:** the Bundbuchse, the Losflansch, the 377 g printed spacer ring and 8 hand-trimmed D-washers.
  - The "slide the Losflansch on before gluing" trap disappears.
  - The flange mass (≤ 1.7 kg solid estimate) is about equal to the three parts it replaces.
- **To verify on delivery:** the web bore in front of the pipe stop (must be ≥ 127.1 mm = cradle OD + 0.5, for front insertion of the cradle), the hub OD and the mass.

### 2.3 Rear closure: Klebekappe d140 (article number corrected)
- MCM **040712** (PN16, €29.96). Rev. A cited a wrong number (0110923) and price. It's permanently solvent-welded with Tangit.
- The base must measure **≥ 8 mm** for the tapped gland (§3.3).

---

## 3. Sealing & fasteners

### 3.1 Face seal: full-face EPDM *(rev. B)*
- **EPDM** for chlorine, ozone and UV resistance, Shore A 60–70. Not NBR (hardens in chloramine) and not EVA (85–90 Shore A, needs higher seating stress than PMMA tolerates).
- External pressure pushes the window onto the gasket, so the joint is self-energising. Soft elastomers need essentially no seating stress (ASME y ≈ 0, m = 0.5).

### 3.2 Fasteners and torque: 8× M10 A4 at 8 N·m *(rev. B, replaces 8× M16×80 at 14 N·m)*
- **Why not M16.**
  - The flange's Ø18 holes suggested M16, but at the needed preload an M16 runs at only about 28 MPa, about 15× oversized.
  - The 8 M16×80 sets also weighed about **1.69 kg**. Rev. A's buoyancy table counted them as 820 g, one reason it showed +455 g instead of the real −1.6 kg.
- **Decision.** Use **M10×60 A4-70 DIN 933 + DIN 9021 A4 10.5×30×2.5 washers both sides + DIN 985 A4 locknut**, plus an EPDM pad 10.5×30×1.5 under each front washer. A set weighs about 80 g, **saving about 1.05 kg** of sinking mass.
- **Torque derivation.** The target gasket stress is ≈ 1 MPa on the 30,300 mm² net area, which is about 30 kN in total or 3.8–4 kN per bolt. With T = K·d·F and K = 0.20, d = 0.010 m, that gives **8 N·m** (range 6–10). The checks:
  - The bolt runs at 69 MPa, far below 450 MPa.
  - The PMMA bearing under the washers is 6.4 MPa, below the ~10 MPa crazing guideline.
  - The gasket compresses about 17 %.
- **Assembly:** crosswise in 3 passes (hand-tight, 4 N·m, 8 N·m). **Never apply PVC-flange catalogue torques (Cepex 35 N·m) to the PMMA window.**
- **No centering sleeves:** M10 sits in the Ø18 holes with clearance, but a Ø30 washer covers the hole at any offset.

### 3.3 Cable penetration: nylon gland in a tapped cap *(rev. B)*
- **Problems with rev. A.** A 10–12 mm gland thread through a 10 mm cap base plus a sealing washer leaves no thread for the internal locknut. The PA66 gland's 5–10 mm clamping range also had the 6.2 mm cable near its lower limit.
- **Decision.**
  - Drill Ø14.5 and **hand-tap M16×1.5 into the cap base**. The gland screws in from outside, with its O-ring sealing on the flat outer face. There's **no locknut**.
  - Gland: **polyamide (PA), M16×1.5, IP68, clamping range 4–8 mm**, so the Ø6.2 cable sits mid-range and the insert seals directly on the jacket. Example: Schneider Electric ISM71502 (Reichelt, €1.20). Buy spares and replace yearly.
- **Why nylon after all.** The review first preferred A4 stainless, following requirements_decision.md §5.1. On reflection, the **clamping-range fit matters more than the body material**:
  - The only A4 M16 glands available at EU retail clamp Ø6.0–10.5, which puts the 6.2 mm cable at the limit.
  - Building the cable up with adhesive heat-shrink would create a second leak path along the sleeve/jacket bond. LSZH jackets bond poorly to hot-melt.
  - The sealing is done by the elastomer insert, not the nylon body.
  - At 0.55 bar (IP68 nylon glands are rated 5–10 bar) and 12 h sessions with rinsing, nylon's creep and ~0.5–1 % water swelling don't matter.
  - Creep is handled by checking the dome nut before each deployment (QA checklist) and replacing the gland yearly.
  - A TPE/CR insert is preferred over NBR in chlorinated water, where specified.
- **Fallback.** If the measured cap base is < 8 mm, use a long-thread (≥ 15 mm) PA gland with a PA locknut inside.
- **Rejected:** brass (dezincification in chlorinated water); A4 with a heat-shrink build-up (extra leak path); any gland where 6.2 mm sits at the edge of its clamping range.

---

## 4. Strain relief, mounting & moments

### 4.1 External strain relief (no extra hull holes)
- The cable runs forward from the gland in a 60–80 mm slack loop to the pipe clamp. It's fixed with a **rubber-lined A4 P-clip on the clamp ear bolt** *(rev. B)*; cable ties alone slip on a round jacket at roughly 50–100 N.
- Pulls up to the 200 N design case go clamp → arm → suction base and bypass the gland.

### 4.2 Pipe clamp position & articulation moments *(rev. B)*
- **Rev. A had no clamp seat:** only 8 mm of pipe was exposed between two 76 mm sockets. Rev. B's 250 mm pipe exposes **98 mm**.
- **Clamp:** **A4 only**, rubber-lined Ø140 with an M8/M10 nut. Galvanised steel corrodes quickly in pool water.
- **Position.**
  - The housing is nose-heavy because the flange, bolts, window and camera are at the front: CoG −72 mm, CoB −109 mm from the window face.
  - The resulting lift acts behind the cap, so no clamp position gives zero moment. The clamp therefore sits at the **rearmost** point of the exposed pipe (centre 5 mm ahead of the cap, Z = −169.5).
- **Moments.**
  - Housing ball: about **1.1 N·m** nose-down.
  - Base ball: lift (10.7 N) × arm reach gives **1.0–1.6 N·m**.
  - Rev. A's "L ≈ 0, < 0.25 N·m" claim was wrong.
- **Open item:** measure the real holding torque of the 1" ball clamp. It needs ≥ 3 N·m.
- **Suction lifter:** pads must avoid grout lines. Prefer EPDM or silicone pads. Use nylon washers to isolate the A4 bolt from the aluminium bridge.

---

## 5. Thermal & condensation

### 5.1 Thermal
- The camera dissipates 7–12 W.
- Rev. A's estimate was recalculated in the review: with conduction through the PVC wall, cap and PMMA in parallel, plus internal convection and radiation, internal air reaches about 40 °C at 7 W and **about 49 °C at 12 W** for the short housing. The rev. B housing has about 50 % more wall area and air volume, so it runs slightly cooler.
- The camera's +60 °C ambient limit is met with a thin margin at full power. **Disable the IR LEDs**: they aren't needed in a lit pool, they cut power, and they would flare behind the flat port.
- QA Stage 3 confirms by reading the camera's internal temperature.

### 5.2 Condensation
- **10 g** of indicating silica gel *(rev. B; 20 g was oversized)* in a breathable pouch, tied to the cradle's 6 o'clock leg, away from the optical path.
- Capacity ≈ 2 g of water, against ≈ 35 mg of vapour in 3.4 L of air at 25 °C / 45 % RH.
- Close the housing in dry indoor air.

---

## 6. Wiring & in-housing termination
- The S/FTP cable enters through the gland and gets an RJ45 plug inside, which mates with the Dahua pigtail jack.
- The ≈150 mm free space behind the cradle sleeve holds the RJ45 coupling, the stowed (heat-shrunk) auxiliary pigtail leads, and a planar cable coil (min. bend radius 25 mm). That coil gives enough slack to pull the cradle forward out of the front opening.

---

## 7. Camera retention, fit & horizon *(rev. B, tab/notch removed)*
- **Radial fit, tolerance-proof.** The pipe wall of 5.4 mm is a *minimum* (tolerance +0.8, OD 0/+0.4), so the real bore is 127.6–129.6 mm. A rigid Ø128.2 sleeve could bind or not go in.
  - The sleeve is now **Ø126.6** (smallest bore − 1.0).
  - **3 integrated flexible leaves** with ramped bumps (to Ø130.6) centre it and stop rattle across the whole band, flexing 0.5–1.5 mm.
  - The leaves are part of the print, so there's no extra part.
- **Axial capture and preload.** Three integrated rear legs reach the cap bottom. A **3 mm** closed-cell foam ring on the lip is compressed by 1 mm against the window. That gives ≈ 50–120 N of axial preload and absorbs ±1 mm of cavity-length tolerance (the old 1.5 mm ring only absorbed ±0.5 mm).
- **Roll.** It's held by friction from that preload, ≈ 2.5–6 N·m, against roll loads below 0.15 N·m.
  - **The anti-rotation tab and notch were removed.** They carried no load, and the notch had to be hand-filed ~3 mm from the gasket bore next to the sealing face, which is a leak and contamination risk. Its geometry also depended on an unmeasured web bore.
  - Repeatable orientation comes from a **paint witness mark** on the flange face and the cradle lip.
- **Camera in cradle.** Two integrated snap fingers catch behind the camera base. They can only flex outward while the cradle is outside the pipe, so retention is positive once inserted.
- **Horizon.** The double-ball arm allows roll, so the operator levels the horizon at the ball joint on the live image. The turret's own roll adjustment is available too. Rev. A's "horizon error = 0°" claim was wrong.
- **Flare.** The foam ring between the cradle lip and the window also blocks internal reflection paths (IR/status LEDs). The lens-to-window gap is ≈ 4.5 mm.
