# Mechanical Design Review: DIY Underwater Camera Housing (`cam-body-diy`)

**Reviewer role:** mechanical engineering review (waterproof enclosures, metric PVC-U pressure systems)
**Date:** 2026-12-03
**Scope:** everything in `cam-body-diy/design/` (docs, BOM, SCAD, SVG diagrams), checked against `cam-body-diy/requirements/`
**Status of the reviewed design:** **NOT BUILDABLE AS DOCUMENTED.** There are 4 blockers. The basic architecture is sound: a single front opening, a glued rear cap, and one cable gland. Most issues come from wrong catalogue dimensions and wrong mass assumptions. With the simplification in §6.1, the corrected design gets *simpler*, not more complex.

Severity scale: **BLOCKER** means it will leak, can't be assembled, or misses a MUST requirement. **MAJOR** means a likely failure or a large error in a key number. **MINOR** means it's wrong but has a small effect. **OBS** is an observation or improvement.

---

## 1. Executive summary

| # | Sev. | Finding | Where |
|---|---|---|---|
| F1 | **BLOCKER** | The real Bundbuchse collar is **14 mm** with the pipe stop **5 mm** behind the face, not "18 mm forward of the socket stop". Spacer 17 + rear buffer 3 = 20 mm against collar 14 + gasket 3 = 17 mm means the PMMA disc rests on the spacer stack **≈3 mm clear of the gasket. There is no seal.** | mechanical_design.md:36–37, 97; flange_spacer_ring.scad:17 |
| F2 | **BLOCKER** | **Buoyancy is about −1.6 kg (it sinks), not +455 g.** The table gives solid PVC-U parts (ρ≈1.4) positive lift, which is physically impossible. It also takes 8 M16×80 A4 bolt sets as 820 g instead of about 1.69 kg, and leaves out the pipe clamp. | mechanical_design.md:135–160 |
| F3 | **BLOCKER** | Only **8 mm** of bare Ø140 pipe is exposed (160 − 76 − 76). The Ø140 pipe clamp, the strain relief and the articulation all hang on a clamp "85 mm behind the shoulder", which lands on the Bundbuchse hub (Ø165) or the cap. **No seat exists.** | mechanical_design.md:124; build_guide.md:164 |
| F4 | **BLOCKER** | The design depends on PMMA cantilevered between the collar edge (R≈94) and the bolt circle (R105). If the spacer height is off by a fraction of a mm, the bolt preload bends the disc over the collar edge. That gives **≈60 MPa** bending stress at 14 N·m, about 6× the crazing limit, so the **window cracks**. Seal integrity depends on the tolerance of a 3D print. | design_decisions.md:40; §3.2 below |
| F5 | MAJOR | The BOM's MCM article numbers are partly wrong: gasket **0110935 = DN15**, and the DN125 gasket is **0110945 in EVA, not EPDM**. The cap is **040712 at €29.96**, not 0110923 at €16.90. **pvc-welt.de stocks no d140 parts at all**, so MCM is the only source. | bom.md:11–16 |
| F6 | MAJOR | The anti-rotation tab is **6 mm long but the web in front of the pipe end is only 5 mm**, so the tab hits the pipe end face. In the SCAD the notch sits at R67–72 and never touches the tab. The ball joint allows roll anyway, so the "horizon error = 0°" claim is false. | camera_cradle.scad:55–56,138; full_assembly.scad:238 |
| F7 | MAJOR | The M16 gland thread (10–12 mm) passes through a 10 mm cap wall plus a sealing washer, which leaves **no thread for the internal locknut**. PA66 is also chosen against the requirements record's own "no nylon (cold flow)" decision. | mechanical_design.md:110; requirements_decision.md:125–126 |
| F8 | MAJOR | The articulation moment is **≈1–1.5 N·m** at the base ball, not "<0.25 N·m". The "> 3.5 N·m holding torque" has no source. The safety margin is ≤ 2–3×, not 14×. | design_decisions.md:124; wall_mount_detail.svg |
| F9 | MAJOR | The build guide and QA protocol prescribe **99 % IPA on the clamped, drilled PMMA disc**. Alcohol on stressed acrylic is the classic crazing trigger. | build_guide.md:140; qa_protocol.md:72 |
| F10 | MAJOR | There's no leak check after the flange is re-closed with the camera inside. The only tests are 2 h / 12 h wet soaks on an empty housing. | qa_protocol.md |
| F11 | MINOR | The PMMA deflection is 10× off. The docs' own formula gives 0.14 mm, not 0.012 mm. A simply-supported disc gives about 0.55 mm and 5.3 MPa, which is still acceptable. | mechanical_design.md:82 |
| F12 | MINOR | The torque derivation is moot. With a rigid parallel spacer, gasket compression is set by **geometry, not torque**. The gasket area also uses Ø188 while the gasket is Ø192. | design_decisions.md:61–98 |
| F13 | MINOR | The pipe is labelled "PN10, **SDR 21**, s = 5.4". 140/5.4 = **SDR 26**. MCM's 03092361 really is 5.4 mm, but a generic EN 1452 "d140 PN10" pipe (s = 6.7, ID 126.6) **will not accept the Ø128.2 cradle**. | design_decisions.md:24 |
| F14 | MINOR | Thermal: internal air reaches **≈40 °C at 7 W and ≈49 °C at 12 W**, against the claimed 38–43 °C. That's still under the +60 °C ambient limit, but the margin is thin at 12 W. | design_decisions.md:131–137 |
| F15 | MINOR | Several SCAD and SVG geometry errors: the ballast "pocket" and desiccant "tray" are through-cuts rather than pockets, the camera and lip overlap, there's no rear camera retention, and the cradle wall is given as 2.5, 2.8 and 3.1 mm in different places. | §3.4 |
| F16 | OBS | IR LEDs behind a flat port reflect into the lens. Disable IR, which also cuts heat (F14), and add a foam ring between the camera face and the window. | — |

**Simplification headline (§6.1).** Replace the Bundbuchse + Losflansch + printed spacer ring + 8 trimmed D-washers with **one standard part: a PVC-U Festflansch mit Klebemuffe d140/DN125**, MCM Art. **02230** (Cepex), €30.95. It has a flat Ø250 face with Ø210 PCD × 8. The disc bolts face-to-face onto it, which deletes F1, F4 and the D-washer work (10 parts removed). Combined with smaller bolts and a longer pipe, it also fixes F2 and F3.

---

## 2. Dimension ground truth

Sources: mcm-systeme.de product pages (accessed 2026-12-03) and the Cepex flanges technical datasheet (`cepex.com/wp-content/uploads/2017/07/9-Cepex-flanges.pdf`). Cepex is the Spanish manufacturer of MCM's Bundbuchse, Festflansch and gasket. pvc-welt.de (HTC range) **does not offer d140** pipe, Bundbuchse, Losflansch, Festflansch or cap.

| Part | Docs / SCAD | Verified | Status |
|---|---|---|---|
| Pipe d140 PN10, MCM **03092361** | s 5.4, ID 129.2, "SDR 21", €14.50/0.5 m | s **5.4**, ID **129.2** (MCM drawing table), €**20.53 / 1 m**. 5.4 mm is SDR 26 | OK dims / F13 |
| Bundbuchse d140, MCM **0110908** (Cepex 05 10 140) | collar Ø188 × **18**, socket 76, socket OD **154** | collar Ø**188** × **14** (B), socket depth **76** (L, = DIN 8063 0.5·d+6), pipe end **5 mm** behind face (Z), hub OD **165** (MCM "Außendurchmesser 165"), €14.08 | **F1, F3** |
| Losflansch DN125, MCM **0110928** (Astore) | OD 250, bore 140/146 (SCAD), thk 24 | PCD 210, 8 holes, €11.38. **Bore and thickness not published.** Cepex equivalent: OD 250, bore 167, thk **28** | ⚠ measure. Must clear the Ø165 hub. A 28 mm flange makes M16×80 too short (§3.3) |
| Flange gasket DN125 | MCM 0110935, EPDM 140×192×3, Shore 65, IBC | 0110935 = **DN15**. DN125 = **0110945, EVA** (85–90 Sh A per pvc-welt), 2 locating holes, €3.67. Cepex EVA D140: OD 186 × 4. Cepex EPDM full-face D140: Ø250 × 2.5, 8×Ø20 holes | **F5** |
| Klebekappe d140 | MCM 0110923, OD 154, base 10, ext. 16, €16.90 | MCM **040712**, PN16, €**29.96**. **Dims not published** | ⚠ measure (base thickness drives F7) |
| Festflansch d140 (alternative) | — | MCM **02230** (Cepex 05 25 140), €30.95. Cepex: overall H 81, flange H1 **28**, Z 5, OD **250**, PCD **210**, 8×Ø18, grooved face | §6.1 |
| Max. bolt torque PVC flange DN125 | 12–15 N·m derived | Cepex: **35 N·m max** for D125–140 | context for F12 |
| Dahua IPC-HDW5842TM-ASE-S3 | Ø121.9 × 99, eyeball Ø95, 500 g | not verified | ⚠ measure on arrival (requirement already says so) |

**Open items to measure before cutting or ordering:** Losflansch bore/thickness, cap socket depth/base thickness/OD, Bundbuchse web bore (the bore between the face and the pipe stop), and the camera envelope and mass. The findings below show how sensitive each result is to these values.

---

## 3. Geometry, stack-ups and clearances

### 3.1 Front flange axial stack (F1)
Both load paths run from the Losflansch front face to the disc rear face:

| | Gasket path (collar + gasket) | Spacer path (ring + rear buffer, uncompressed) | Result |
|---|---|---|---|
| Docs (collar 18) | 18 + 3.0 = 21.0 → 20.3 at the claimed 2.3 mm | 17 + 3 = 20.0 | Buffers only engage after the gasket is crushed to 2.0 mm (33 %). The "both at 2.3 mm" claim (build_guide.md:156) is geometrically impossible |
| **Real (collar 14)** | 14 + 3.0 = **17.0** | **20.0** | **The disc stands 3.0 mm off the gasket. The 3 mm buffers would have to crush to zero. Leak.** |

Even with matching heights, two elastomers in parallel with a rigid printed ring make the gasket compression depend on the print tolerance (±0.2–0.3 mm on a 3 mm gasket is ±10 % compression) plus PMMA thickness (±0.4) plus collar tolerance. This is a stack-up problem with no adjustment.

### 3.2 PMMA cantilever over the collar edge (F4)
The bolts sit at R105, outside the collar (R94). Any gap between the disc and the spacer stack turns the bolt load into bending over the collar edge. Per bolt, the arc width is about 2π·94/8 ≈ 74 mm and the lever is 11 mm. At 14 N·m (≈4.4 kN): m ≈ 4.4 kN·11/74 ≈ 650 N·mm/mm, so σ = 6m/t² ≈ **61 MPa** for t = 8 mm. Cast PMMA crazes at about 10–15 MPa sustained, especially in water. The spacer ring was added to fix this, but it brought the stack-up problem in F1 with it. **Root cause: a stub flange (Bundbuchse) is the wrong closure type for a flat plate.** It is designed to clamp against a *second, identical* stub, not against a plate. See §6.1.

### 3.3 Bolt length
Docs stack: washer 3 + EPDM 1.5 + PMMA 8 + buffer 3 + spacer 17 + Losflansch 24 + washer 3 + DIN 985 nut 16 + 2 threads protruding (≈3) = **78.5 mm**, so M16×80 just works. With a 28 mm Losflansch (Cepex) it needs ≈82.5, and **M16×80 is too short**. With the Festflansch (§6.1) the stack is ≈62 mm, so M16×65/70 works, or smaller bolts (§6.3).

### 3.4 Internal packaging
- **Cavity length.** From the disc rear face to the cap bottom it is ≈ gasket 2.5 + Z 5 + pipe 160 + cap clearance ~3 ≈ **170 mm**, not 184 mm (the docs add the non-existent 18 mm collar extension). Cradle front at 2.5 + cradle 145 leaves **≈23 mm** behind the cradle for the gland nut (5–8 mm), the cable entry jog (min. bend radius 4×6.2 ≈ 25 mm) and any stored service loop. The RJ45 coupling must sit inside the cradle's top slot. **Verify with a cardboard mock-up**, including the Dahua multi-connector pigtail (power, alarm and audio leads). The "10–12 cm service loop to slide the camera out" (design_decisions.md:154) won't fit as a loose loop. It has to be one planar coil, about Ø100, in the 23 mm gap.
- **Radial fit.** Cradle Ø128.2 in bore 129.2 gives 0.5 mm per side. That's fine over 145 mm *only* with MCM's 5.4 mm-wall pipe (F13). The Bundbuchse web bore (0–5 mm behind the face) is unknown. **If it is < 128.5 the cradle can't be inserted from the front.** Measure it.
- **Anti-rotation tab (F6).** The tab spans R62.6–66.6 and Z 0–6 (camera_cradle.scad:138), and the pipe bore is R64.6. The only place it can live is the 5 mm web between the collar face and the pipe end. A 6 mm tab hits the pipe end face, which is inside a glued joint and can't be filed. **Reduce the tab length to ≤4 mm.** In full_assembly.scad:238 the notch is cut at R67–72, which is outside the tab and partly into the socket wall. The model shows no engagement.
- **Camera retention (F15).** The cavity is open at the rear (camera_cradle.scad:75–76) and only 4 friction ribs (0.75 mm interference) hold the camera. When the camera points down 45° it can creep back from the window, and flare increases. Add a printed rear stop or clip.
- **SCAD errors (F15).**
  - The ballast "pocket" (camera_cradle.scad:88) cuts *through* the 2.8 mm sleeve wall, so there's no floor for the strips. They'd stick to the pipe wall, which actually works but isn't what's documented.
  - The desiccant "tray" (camera_cradle.scad:96) removes nothing, so no tray exists.
  - In full_assembly.scad:516–534 the camera face and the 2.5 mm lip occupy the same Z.
  - The SCAD Bundbuchse has no web or pipe stop, so the pipe starts at the back of the collar.
  - The cradle wall is given as 2.5, 2.8 and 3.1 mm across the docs, SCAD and SVG.
- **Washer/gasket overlap.** The D-washer trimming is real work only because the rear buffers and the Ø192 gasket would otherwise overlap at R96. The Festflansch with a full-face gasket removes the issue (§6.1).
- **Assembly order.** The Losflansch must be put on the pipe before *both* fittings are glued unless its bore clears the cap OD. That's fine either way once the bore (expected ≥167 to clear the 165 hub) is measured.

---

## 4. Forces, stresses and materials

| Item | Calculation | Result | Verdict |
|---|---|---|---|
| Hydrostatic load on disc | 0.055 MPa × A(Ø192) | 1.6 kN (2.7 kN over Ø250) | External pressure **pushes the disc onto the gasket**, so the joint is self-energising. Preload only needs to seat the gasket. |
| Bolt preload at 14 N·m, K = 0.2 | T/(K·d) | 4.4 kN/bolt, 35 kN total | M16 A4-70 stress 28 MPa (Rp0.2 = 450). **M16 is about 15× oversized.** It's dictated by the Ø18 hole pattern, not by load (§6.3). |
| PMMA disc, 0.55 bar | Clamped R70 / simply supported R70 | w = 0.14 / 0.55 mm, σ = 3.2 / 5.3 MPa | OK (allowable ~7–10 MPa long term). The docs' 0.012 mm is an arithmetic slip (F11). |
| PMMA under washers | 4.4 kN / 480 mm² | 9.1 MPa (22.8 MPa at Cepex 35 N·m) | OK at ≤15 N·m. **Never use the 35 N·m PVC catalogue torque on PMMA.** |
| PMMA cantilever (spacer gap) | §3.2 | ≈ 61 MPa | **Cracks (F4)** |
| PVC-U under nut washers (Losflansch) | 4.4 kN / 480 mm² | 9.1 MPa sustained | Marginal for PVC-U creep at 28 °C, causing preload relaxation. Use DIN 9021 / DIN 7349 large washers. |
| Pipe, external 0.55 bar | Hoop / long-tube buckling | 0.66 MPa / p_cr ≈ 4.5 bar | SF ≈ 8, OK. |
| Cap bottom (flat, t≈10?) | 1.24·p·(a/t)² | ≈ 3 MPa | OK if t ≥ 10 (measure). |
| Gasket area (docs) | Ø188/140 used, gasket is Ø192/140 | 12,365 vs 13,559 mm² | Minor (F12). Irrelevant once geometry sets compression. |
| Cable strain relief, 200 N | 2 PA ties on a round PUR jacket | Ties slip at ≈50–100 N on smooth jacket | MINOR. Use a rubber-lined P-clip or a clove hitch around the clamp ear. |
| Articulation moment | Housing-side net force × arm (90–150 mm) | ≈ 0.8–1.4 N·m now, ≈1–1.5 N·m after the buoyancy fix | MAJOR (F8). The "L ≈ 0" claim only holds at the housing ball; the **base ball always sees F × arm**. The 3.5 N·m holding torque must be measured. |

**Materials in chlorinated water**

| Material | Use | Verdict |
|---|---|---|
| EPDM | Gaskets, buffers | ✓ Correct choice. Note that MCM's gasket is EVA, which is harder (85–90 Sh A). It's fine for PVC-PVC but needs more seating stress. Buy a separate EPDM gasket (EN 1514-1 DN125, IBC 141×194×3 or FF Ø250 with 8×18 on PCD 210; Cepex EPDM FF D140 = code 66943). |
| PMMA cast | Window | ✓ No alcohol, no ammonia (F9). Polish the drilled holes. Polycarbonate is tougher but scratches; PMMA is acceptable. |
| PVC-U, PETG, PA12 | Hull, prints | ✓ |
| PA66 | Gland | ✗ Creep plus 2.5–8 % water uptake, against requirements_decision.md:125. Use A4 or PVDF, or tap the cap (§6.4). |
| A4 / 316 | Fasteners, clamp | ✓ The BOM allows a **galvanised** clamp (bom.md:26), which **rusts in pool water**. Make it A4 only. |
| Aluminium with A4 bolts | Suction lifter, scuba balls | Galvanic pair in an electrolyte. Isolate with nylon washers and rinse after use. |
| NBR suction pads | Lifter | Hardens in chlorine. Prefer EPDM or silicone pads. Pads across **tile grout lines** leak vacuum, so holding force on tiles ≪ the 70 kg glass rating. Test on the actual wall for 12 h. |

---

## 5. Buoyancy, thermal and humidity

### 5.1 Buoyancy recompute (F2)
Method: displacement = Σ (volume of each wetted solid) + **enclosed air volume**. Solid PVC-U, PMMA and steel parts *always* have negative net lift. Only the enclosed air lifts.

| Item | Mass g | Displ. cm³ | Net g |
|---|---|---|---|
| PMMA disc Ø250×8 | 448 | 376 | −72 |
| Pipe 160 mm | 511 | 365 | −146 |
| Bundbuchse (Cepex geometry, solid estimate) | ~819 | 585 | −234 |
| Losflansch (docs mass) | 420 | 300 | −120 |
| Spacer ring PETG | 378 | 297 | −80 |
| Gasket | 47 | 41 | −6 |
| **8× M16×80 A4 + DIN985 + 2× DIN125A + EPDM** (catalogue ≈ 154 + 32 + 23 + 3 g) | **1,693** | 207 | **−1,486** |
| Klebekappe (docs mass) | 260 | 186 | −74 |
| Gland | 15 | 12 | −3 |
| Cradle, desiccant, camera (internal) | 640 | 0 | −640 |
| **Ø140 pipe clamp (missing in docs)**, est. | ~300 | 58 | −242 |
| Suction lifter, ball set (docs) | 1,015 | 295 | −720 |
| Enclosed air Ø129.2 × 170.5 | 0 | 2,235 | +2,235 |
| **Total** | **≈ 6.55 kg** | **≈ 4.96 L** | **≈ −1.6 kg** |

Sensitivity: with the docs' 380 g Bundbuchse the result is still **−1.46 kg**. The docs' +455 g comes from three things: envelope volumes counted for ribbed/solid PVC parts (Losflansch "808 cm³" at 420 g implies ρ = 0.52), bolt mass halved, and the clamp omitted. The planned 200 g of *added* ballast makes it worse. **Requirement violated:** +200…+400 g (requirements.md:43).

Useful lever: each extra 10 mm of pipe adds ≈ +124 g (13.1 cm³ air + 1.8 cm³ PVC − 2.6 g PVC). See §6.5.

### 5.2 Thermal (F14)
Model: camera → internal air (convection + radiation) → PVC wall ∥ cap ∥ PMMA → water film (h ≈ 300 W/m²K). Internal air is **≈40 °C at 7 W and ≈49 °C at 12 W**. The camera case runs 15–30 K above that (worse with the PETG sleeve). The camera's +60 °C rating is ambient, so it passes, but with only about 11 K margin at 12 W. Disable the IR LEDs (F16) to cut power, and confirm on the Stage 3 burn-in by reading the camera's internal temperature.

### 5.3 Condensation
2.2 L of air at 25 °C / 45 % RH holds about 23 mg of water. 20 g of silica gel holds about 2–4 g, so the margin is about 90×. ✓ The desiccant is sufficient, even generous (5 g would do). Note that the docs' "tray" doesn't exist in the SCAD (F15).

---

## 6. Simplification ("best part is no part"), concept level

### 6.1 Festflansch replaces the four-part flange (headline)
**Delete:** Bundbuchse, Losflansch, the printed 17 mm spacer ring (≈377 g, the biggest print and the €12 line), 8 rear D-washers, and the scissor-trimming step.
**Add:** 1× PVC-U Festflansch mit Klebemuffe d140/DN125 (MCM 02230, Cepex 05 25 140). It's solvent-welded to the pipe like the Bundbuchse, and has a flat Ø250 × 28 mm face with 8×Ø18 holes on PCD 210, matching the disc 1:1.
**Stack:** bolt head → washer → (EPDM pad) → PMMA → full-face EPDM gasket (Ø250, 2.5–3 mm, with holes) → Festflansch → large washer → nut.
**Why it's better:**
- The disc is supported over its full face, so there's no cantilever (fixes F4).
- There's one elastomer in one load path, so torque controls compression again (fixes F1 and F12).
- The parts count drops by 10.
- The Losflansch-before-gluing trap disappears.
**Check:**
- Festflansch mass, since a solid estimate is ≤1.7 kg. Compare it with the Bundbuchse (~0.8 kg) + Losflansch (0.42 kg) + spacer (0.38 kg) it replaces, which is about equal.
- The bore between the face and the pipe stop, for front cradle insertion.
- The face is grooved, which suits EPDM.

### 6.2 Full-face gasket replaces 16 buffer washers
A full-face EN 1514-1 FF EPDM gasket DN125 covers the bolt circle and the seal in one piece, which deletes the 8 rear buffers. The 8 front 1.5 mm pads could become one printed or EPDM front ring (Ø250 / Ø190) under the washers. That's 2 parts instead of 16.

### 6.3 Right-size the fasteners (largest single buoyancy gain)
M16 runs at 28 MPa. **M10 A4 with DIN 9021 washers (10.5×30) through the Ø18 holes** at ≈6–8 N·m gives ample seating for a soft EPDM gasket (≈1 MPa on ~12,000 mm² ≈ 12 kN). Each set weighs about 75 g instead of about 210 g, so **≈ +1.1 kg of lift** for 8 bolts. Keep 8 bolts for even gasket stress on an 8 mm plate. Center the bolts in the oversize holes with printed sleeves or top-hat washers.

### 6.4 Gland: tap the cap instead of using a locknut
If the cap base is ≥ 12 mm, tap M16×1.5 directly into it and seal outside with the gland's O-ring. That deletes the internal locknut and its thread-length problem (F7), and assembly becomes outside-only. If the base is thinner, use a long-thread (15 mm) A4 or PVDF gland.

### 6.5 Fix buoyancy with geometry, not ballast
- Delete the 200–240 g of ballast strips and the ballast pocket. The system is already 1.6 kg heavy.
- Lengthen the pipe. The Festflansch and §6.3 recover about 1.2 kg. Another ≈+60–80 mm of pipe then gives the required +300 g. It also creates a real **Ø140 seat for the pipe clamp** (fixes F3) and more room for the service loop (§3.4).
- Re-check the buoyancy with *weighed* parts. The first build is the measurement: weigh everything, then cut the pipe to length.

### 6.6 Cradle
- Shorten the tab to ≤4 mm, or delete it and the filed notch entirely. Roll is set at the ball joint regardless (F6), and the cradle only needs friction against roll because no torque acts on it.
- Delete the side vent windows. They add little with 0.5 mm radial gaps, and the walls block convection anyway.
- Add a rear camera stop (F15).
- Remove the spurious "tray" and "pocket" features.

### 6.7 What not to simplify
- Keep the single front opening, the glued rear cap and the single gland. That's the right architecture.
- Keep EPDM.
- Keep the flat PMMA port. The optics derivation (74° underwater HFOV) is correct.

---

## 7. Requirements traceability

| Requirement (requirements.md) | Status | Note |
|---|---|---|
| 5.25 m, > 12 h, no ingress | ✗ | F1 (no seal), F4 (cracking risk) |
| Chlorine-tolerant materials | ⚠ | PA66 gland, galvanised clamp option, NBR pads, IPA cleaning |
| HFOV 70–80°, no vignetting | ✓ | 74.2° correct. The aperture is fine as long as the web bore ≥ 128.5 (verify) |
| Housing not visible in frame | ✓ | Lens 2.5 mm behind the window; the lip is far outside the cone |
| Single S/FTP cable | ✓ | |
| Tile attachment, horizontal/vertical, repositionable | ⚠ | Suction across grout lines is untested (§4) |
| Re-openable, seals replaceable | ✓ | |
| Minimise sealed openings | ✓ | 1 flange + 1 gland |
| Cable seal + re-terminable | ⚠ | F7 |
| Strain relief | ⚠ | F3 (no clamp seat), tie slip |
| Volume for camera + loop + termination + desiccant | ⚠ | Cavity ≈170 mm not 184 mm. Mock-up needed (§3.4) |
| Pointing ±45°, single-handed | ⚠ | Loosening the knob frees both balls at once while the housing pulls up or down |
| Holds pointing, no creep | ⚠ | F8 |
| Buoyancy +200…+400 g | ✗ | F2: about −1.6 kg |
| Viewport impact resistance | ✓ | 8 mm cast PMMA is fine *if* there's no cantilever stress (F4) |
| ≤ 60 °C internal | ✓ (thin) | ≈49 °C at 12 W (F14) |
| No condensation > 12 h | ✓ | Desiccant margin about 90× |
| Watertightness testable before camera | ✓ | Dry soak exists. Add a vacuum test (F10) |
| Hand tools, EU catalogue parts, no bespoke parts | ⚠ | d140 is single-source (MCM only). The 250 mm printed ring needs a large-format print service, and §6.1 deletes it |
| Printed parts: OpenSCAD, chlorine-resistant | ✓ | |

---

## 8. QA protocol (F10)
- **Add a vacuum leak-down test.** Clamp a short Ø6 tube in the cable gland instead of the cable and pull −0.3 bar with a hand brake-bleeder pump. Watch it hold for 15 min. Do this on the empty housing **and after every re-closure with the camera inside**: no water risk, 15 minutes. Then use the soak tests only for qualification.
- Stage 2 puts a **1 kg dive weight loose inside** with the window (qa_protocol.md:38). It can hit the PMMA during handling, so attach the weight outside. With the true buoyancy, it isn't needed anyway.
- Re-torquing all 8 bolts every game day (qa_protocol.md:88) ratchets the creep in the PMMA and PVC. Check torque, don't keep tightening. Use torque-stripe marks instead.
- Replace IPA cleaning with mild soap and water (F9).
- Add a pre-deployment suction-hold check *on the actual pool tiles*, at depth, for the full session length.

---

## 9. Recommended fix order
1. **Measure** the open dimensions in §2: Losflansch or Festflansch bore/thickness, Bundbuchse/Festflansch web bore, cap base thickness and socket depth, camera envelope and mass.
2. **Decide on the flange concept.** The recommendation is the Festflansch with a full-face EPDM gasket (§6.1, §6.2). This removes F1, F4 and F12 and the spacer ring.
3. **Re-size the bolts** to M10 A4 with large washers (§6.3) and **lengthen the pipe** until the weighed buoyancy is +300 g and there's a Ø140 clamp seat (§6.5). That fixes F2 and F3.
4. **Gland:** tap the cap or use a long-thread A4/PVDF gland (F7).
5. **Cradle:** tab ≤4 mm or deleted, rear stop added, SCAD features corrected, single wall-thickness value (F6, F15).
6. Correct the **BOM** article numbers and prices, choose an EPDM gasket source, make the clamp A4 only (F5).
7. Update the docs, SCAD and SVGs consistently. Today the SVGs repeat the 18 mm collar, the "L ≈ 0" lever arm and the 3.1 mm wall.
8. Update QA: vacuum test, no IPA, check torque instead of re-torquing, on-site suction test (F9, F10).
9. Build a cardboard or printed **packaging mock-up** of the rear cavity with the real camera pigtail before printing the final cradle.

---

*Calculation scripts used for this review (stack-up, stresses, buoyancy, thermal) were run as scratch files outside the repository; all inputs are stated in the tables above so the numbers can be reproduced.*

---

## 10. Resolution status (rev. B, 2026-12-03)

Rev. B implements fixes 2–7 of §9, using the **Festflansch with a full-face EPDM gasket** (§6.1, §6.2). Fixes 1 (measuring parts), 8 (QA additions) and 9 (packaging mock-up) are out of scope for rev. B. qa_protocol.md received consistency edits only.

| # | Finding | Status | How (see mechanical_design.md / design_decisions.md) |
|---|---|---|---|
| F1 | No seal: collar/spacer stack-up | **Resolved** | Festflansch + full-face gasket. One elastomer, one load path, spacer deleted |
| F2 | Buoyancy −1.6 kg | **Resolved (pending weighing)** | M10 bolts (−1.05 kg), pipe 250 mm nominal, no ballast → **+372 g** (≈ 244 mm for +300 g). Weigh-then-cut rule in §5.3 |
| F3 | No clamp seat | **Resolved** | 98 mm exposed pipe. A4 clamp at the rearmost position |
| F4 | PMMA cantilever cracking | **Resolved** | Window fully backed by the flat flange face |
| F5 | Wrong BOM article numbers, single source | **Resolved** | Corrected (03092361, 02230, 040712). FF gasket: diconfa.de EPDM/SBR DN125 PN10, 250 × 146 × 3. MCM noted as single source for the PVC parts |
| F6 | Tab too long / notch wrong / horizon claim | **Resolved (tab removed)** | Follow-up review: the tab carried no load, because roll is held by friction from the axial foam preload (≈ 2.5–6 N·m vs < 0.15 N·m). The notch filed next to the sealing face was a leak risk. **Tab and notch deleted.** Paint witness mark for orientation; horizon levelled at the ball joint |
| F7 | Gland locknut thread, PA66 | **Resolved (pending cap measurement)** | Tapped M16×1.5 cap base (≥ 8 mm), no locknut. **Nylon gland with 4–8 mm clamping range kept** (revised): the clamping-range fit matters more than the body material. An A4 gland at its 6.0 mm limit with a heat-shrink build-up would add a leak path. Creep is handled by a pre-deployment dome-nut check and yearly replacement. Long-thread fallback |
| F8 | Articulation moment underestimated | **Partly open** | Recomputed: 1.1 N·m housing ball (nose-heavy, CoG/CoB stated), 1.0–1.6 N·m base ball. **Ball clamp holding torque still to be measured** |
| F9 | IPA on PMMA | Resolved in build guide and QA cleaning text | Remaining QA rework (fix 8) out of scope |
| F10 | No re-close leak check | **Open** (fix 8, out of scope) | — |
| F11 | Deflection calc error | **Resolved** | Recomputed in §3.3 |
| F12 | Torque derivation moot | **Resolved** | New seating-based derivation, 8 N·m |
| F13 | SDR label / pipe substitution risk | **Resolved** | SDR 26 stated, substitution warning in BOM and params |
| F14 | Thermal margin thin | Documented | IR disabled. Stage 3 burn-in verifies |
| F15 | SCAD/SVG geometry errors | **Resolved** | Shared `housing_params.scad` with asserts, cradle rebuilt, geometry views rendered from SCAD, 4 hand-drawn SVGs retired |
| F16 | IR flare | **Resolved** | Foam ring on cradle lip + IR disabled |
| F17 | *(new, follow-up review)* Pipe bore tolerance vs cradle fit: wall 5.4 is a minimum (+0.8), OD +0.4 → bore 127.6–129.6. The rigid Ø128.2 sleeve could bind or not fit | **Resolved** | Sleeve Ø126.6 (bore_min − 1.0) + 3 integrated flexible centering leaves (flex 0.5–1.5 mm) + 3 mm foam ring (±1 mm axial tolerance). Asserts in `camera_cradle.scad`. ⚠ Measure the bore |

**Open measurements before cutting** (all ⚠ in `housing_params.scad`): pipe bore (127.6–129.6, enter the smallest as `pipe_id_min`); Festflansch web bore (≥ 127.1), hub OD and mass; Klebekappe socket depth, gap and base thickness (≥ 8); camera envelope and mass.
