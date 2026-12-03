# Mechanical Design & Engineering Sizing: DIY Underwater Camera Housing (rev. B)

This document gives the dimensions, stack-ups, clearances, forces and the mass and buoyancy balance for the housing. **Rev. B** implements fixes 2–7 of [`design_review.md`](design_review.md). The front closure is now a **PVC-U Festflansch with a full-face EPDM gasket**, the bolts are M10, the pipe is 250 mm long, the cable gland screws into a tapped cap, and the camera cradle is revised.

> **Single source of truth for geometry:** [`housing_params.scad`](housing_params.scad). [`full_assembly.scad`](full_assembly.scad) and [`camera_cradle.scad`](camera_cradle.scad) include it, and its `assert()` design-rule checks run on every render.
>
> **⚠ Measure on delivery.** No parts have been ordered yet. The values marked ⚠ come from the Cepex manufacturer datasheet or are estimates, because MCM does not publish them. Measure each part when it arrives, update `housing_params.scad`, and re-check §5 before cutting the pipe.

Related: [`design_decisions.md`](design_decisions.md) · [`bom.md`](bom.md) · [`build_guide.md`](build_guide.md) · [`diagrams.md`](diagrams.md) · [`qa_protocol.md`](qa_protocol.md) · [`../requirements/requirements.md`](../requirements/requirements.md)

---

## 1. Architecture & longitudinal layout

The housing is a single front-opening pressure cylinder built from standard metric PVC-U pressure parts, all from MCM Systeme. pvc-welt.de stocks no d140 parts.

```
 [FRONT / water]                                                        [REAR]
  PMMA 8 ─┐ FF-gasket 3 ─┐                                       ┌─ Klebekappe + tapped PA gland
  M10 x8 ═╪══════════════╪═ Festflansch d140/DN125 (28 plate, 81 overall) ─ pipe d140x5.4, L 250 ─┤
          │              │   └ 5 mm web (no machining)        └ 98 mm exposed pipe: A4 clamp ┘
```

| Datum (Z, mm; 0 = window front face, − = rearward) | Z |
|---|---|
| Window rear face | −8.0 |
| Festflansch sealing face (gasket compressed 3.0 → 2.5) | −10.5 |
| Festflansch plate rear face | −38.5 |
| Pipe front end (pipe stop, 5 mm web) | −15.5 |
| Festflansch hub end (start of exposed pipe) | −91.5 |
| Cap front edge (end of exposed pipe) | −189.5 |
| Pipe rear end | −265.5 |
| Cap inner bottom (cap gap 3 ⚠) | −268.5 |
| Cap outer face (base 10 ⚠) | −278.5 |

**Key lengths**

| Quantity | Value |
|---|---|
| Pipe cut length L | **250 mm nominal** (±0.5; final value from §5.3 after weighing, ≈ 244 mm with the current estimates) |
| Exposed pipe between sockets (clamp seat) | 250 − 76 − 76 = **98 mm** |
| Internal cavity (window inner face → cap bottom) | **260.5 mm** |
| Overall length (window face → cap face) | **278.5 mm** (+10.4 mm bolt heads at the front, +20 mm gland at the rear) |
| Max. outer diameter | Ø250 (flange, window) · Ø165 hub ⚠ · Ø160 cap ⚠ |

## 2. Component dimensions

| Part | Dimensions used | Source / status |
|---|---|---|
| Pipe d140 PN10, MCM **03092361** | OD 140, wall **5.4**, ID **129.2** (this is **SDR 26**) | MCM drawing table. 5.4 is the *minimum* wall (tolerance +0.8, OD 0/+0.4), so the **real bore is 127.6–129.6** (⚠ measure). ⚠ **Don't substitute** a generic EN 1452 "d140 PN10/SDR 21" pipe (wall 6.7, ID ≈ 125–126.6): the cradle won't fit |
| Festflansch mit Klebemuffe d140/DN125, MCM **02230** (Cepex 05 25 140) | OD 250, plate 28, overall 81, Z (face → pipe stop) 5, socket 76, PCD 210, 8×Ø18, grooved face | MCM + Cepex datasheet. ⚠ hub OD (165 assumed), web bore (129.2 assumed, **must be ≥ 127.1** = cradle OD + 0.5), mass (1.2–1.7 kg) |
| Full-face gasket EN 1514-1 Form FF DN125 PN10, EPDM/SBR | OD 250, **ID 146**, 3.0 mm thick, 8×Ø18 on PCD 210 | diconfa.de "EPDM/SBR Flanschdichtung mit Löchern 3 mm", DN125 PN10 (bom.md item 5). ID 146 clears the pipe (140) and the web bore (≈ 129) |
| PMMA window, cast (Plexiglas GS) | Ø250 × 8.0 (±0.4), 8×Ø18 on PCD 210 | Cut-to-size service |
| Klebekappe d140, MCM **040712** | socket 76 ⚠, gap 3 ⚠, base 10 ⚠ (must be **≥ 8** for the tapped gland), OD 160 ⚠ | MCM (no dims published) |
| Camera Dahua IPC-HDW5842TM-ASE-S3 | Ø121.9 × 99, eyeball Ø95, 500 g | ⚠ measure on arrival |

## 3. Front closure: flange stack, forces & stresses

### 3.1 Stack (front → rear)
1. 8× M10×60 A4-70 hex bolts DIN 933 (head 6.4)
2. 8× DIN 9021 A4 washers 10.5×30×2.5
3. 8× EPDM pads 10.5×30×1.5 (protect the PMMA)
4. PMMA window 8.0
5. Full-face EPDM/SBR gasket 3.0 (Ø250/Ø146), compressed to about 2.5
6. Festflansch plate 28.0 (flat, grooved face, fully backs the window to OD 250)
7. 8× DIN 9021 A4 washers + 8× DIN 985 A4 M10 locknuts (10)

Clamped length with the gasket uncompressed (worst case) is **55.5 mm**. M10×60 leaves 4.5 mm, which is 3 threads past the nut. This is checked by `assert` in `housing_params.scad`.

**Why this stack works where rev. A failed.** There's one elastomer in one load path. The window is supported over its full face by the flat flange, so there's no cantilever and no parallel rigid spacer. Gasket compression is set by torque, not by a print tolerance (review F1, F4, F12).

### 3.2 Torque & preload (8 N·m, range 6–10 N·m)
| | 6 N·m | **8 N·m** | 10 N·m |
|---|---|---|---|
| Preload/bolt (K = 0.20) | 3.0 kN | **4.0 kN** | 5.0 kN |
| Gasket stress (net area 30,300 mm²) | 0.79 MPa | **1.06 MPa** | 1.32 MPa |
| Bolt stress (A_s 58 mm², A4-70 Rp0.2 450 MPa) | 52 MPa | **69 MPa** | 86 MPa |
| PMMA bearing under Ø30 washer (620 mm²) | 4.8 MPa | **6.4 MPa** | 8.1 MPa |

- External water pressure (0.055 MPa) pushes the window *onto* the gasket, so the joint is self-energising. The hydrostatic load over the gasket ID is only 0.92 kN in total. Soft EPDM/SBR (< 75 Shore A) needs essentially no seating stress (ASME y ≈ 0, m = 0.5). About 1 MPa gives ~17 % compression on a 3 mm Shore-65 gasket (≈ 2.5 mm), with a wide margin.
- **Never use the Cepex PVC-flange catalogue torque (35 N·m) on PMMA.** Keep the PMMA bearing stress under about 10 MPa to avoid crazing.
- The Ø18 holes are oversize for M10. The Ø30 washer still covers the hole at any offset (≥ 6 mm overlap), so no centering sleeves are needed. Align the window to the flange OD by eye.

### 3.3 Window under pressure
Unsupported span = gasket ID 146 (R = 73 mm), t = 8, E = 3,000 MPa, p = 0.055 MPa:
- Clamped edge: w = 0.17 mm, σ = 3.4 MPa
- Simply supported (conservative): w = 0.65 mm, σ = 5.8 MPa

Both are below the ~7–10 MPa long-term allowable for cast PMMA, and optically irrelevant behind a flat port.

### 3.4 Hull
- Pipe under external 0.55 bar: hoop stress 0.66 MPa. Long-tube buckling pressure ≈ 4.5 bar, so the safety factor is about 8.
- Cap base (flat, t ≈ 10 ⚠): σ ≈ 3 MPa. OK.
- PVC-U under the rear nut washers: 6.4 MPa at 8 N·m. Acceptable for creep (DIN 9021 large washers).

## 4. Internal packaging & clearances

| Item | Value |
|---|---|
| Pipe bore (tolerance band) | **127.6 … 129.6 mm** (wall 5.4 +0.8, OD 140 +0.4). The nominal 129.2 is the best case, not the typical one |
| Cradle sleeve OD | **126.6** = smallest bore − 1.0, so it always slides in (also through the web bore ⚠). `assert`: OD ≤ bore_min − 0.5 and ≤ web bore − 0.5 |
| Radial centering | **3 integrated flexible leaves** (90°/210°/330°, 12 mm wide, 35 mm long, in the eyeball zone of the sleeve) with ramped bumps to Ø130.6. They flex 0.5 mm in the largest bore and 1.5 mm in the smallest (≈ 0.5–2.5 N each): centred, no rattle, tool-free insertion. `assert`: they touch the largest bore and never reach the eyeball |
| Cradle wall (derived) | (126.6 − 122.0) / 2 = **2.3 mm** |
| Camera cavity in cradle | Ø122.0 slip fit for Ø121.9 camera ⚠ |
| Front stack | window inner face → **3 mm closed-cell foam ring (compressed to 2.0)** → 2.5 mm cradle lip → camera face. **Lens-to-window gap ≈ 4.5 mm**. The foam blocks IR/LED flare paths |
| Clear aperture through lip | Ø117 (camera FOV cone at the lip is ≈ Ø40: no vignetting) |
| Camera retention in cradle | 2 integrated snap fingers (3 & 9 o'clock) catch behind the camera base. They can only deflect outward outside the pipe |
| Cradle axial capture | sleeve 108 mm + 3 integrated legs (150.5 mm, at 30°/150°/270°) = 258.5 mm in a 260.5 mm cavity. The 3 mm foam ring is compressed by 1 mm: **axial preload ≈ 50–120 N**, no play, **±1 mm** cavity tolerance absorbed. Legs bear on the cap bottom at R 58–63, clear of the central gland |
| Roll locking | **Friction from the axial preload**: foam on PMMA (μ ≈ 0.5) plus legs on PVC (μ ≈ 0.3) at R ≈ 61 mm gives **≈ 2.5–6 N·m**. Roll loads on the internal cradle are below 0.15 N·m (gravity on asymmetry ≈ 0.01, housing shocks ≈ 0.1), so the margin is > 20×. **No anti-rotation tab or notch** (removed: unloaded, and filing next to the sealing face is a leak risk) |
| Rear free space | ≈ 150 mm behind the sleeve (Ø129 bore) for the RJ45 coupling, the camera pigtail connectors and a planar cable coil (min. bend radius 25 mm) |
| Desiccant | 10 g indicating silica gel, tied to the 6 o'clock leg (≈ 90× the vapour content of the 3.4 L air volume at 45 % RH) |

**Roll and horizon.** The horizon is levelled at the ball joint, which has 3 rotational degrees of freedom, while watching the live image. The camera turret also has its own roll adjustment. For repeatable re-assembly, paint a **witness mark** at 12 o'clock on the flange face and the cradle lip, and align them on insertion. No parts, no machining.

## 5. Mass, buoyancy & moments

### 5.1 Method
Displacement = Σ volume of each wetted solid part **plus the enclosed air volume**. Solid PVC-U (ρ ≈ 1.40), PMMA (1.19), EPDM (1.15) and steel parts always have negative net lift on their own. Internal parts (camera, cradle, desiccant) add mass but no displacement. Pool water ρ = 1.00 g/cm³.

### 5.2 Balance at L = 250 mm
| Item | Mass g | Displ. cm³ | Net g | Z (centroid) mm |
|---|---|---|---|---|
| PMMA window Ø250×8 | 448 | 376 | −72 | −4 |
| Full-face EPDM/SBR gasket | 105 | 91 | −14 | −9 |
| 8× M10×60 A4 + DIN 985 + 2× DIN 9021 + EPDM pad (≈ 80 g/set) | 640 | 81 | −559 | −24 |
| Festflansch (solid estimate ⚠) | 1,701 | 1,215 | −486 | −35 |
| Pipe d140×5.4, 250 mm | 799 | 571 | −228 | −141 |
| Klebekappe (estimate ⚠) | 260 | 186 | −74 | −240 |
| PA cable gland | 8 | 6 | −2 | −283 |
| Camera ⚠ | 500 | 0 | −500 | −65 |
| Cradle (PETG) | 135 | 0 | −135 | −110 |
| Desiccant 10 g | 10 | 0 | −10 | −167 |
| A4 pipe clamp + housing ball (estimate) | 300 | 58 | −242 | −170 |
| Enclosed air Ø129.2 × 260.5 | 0 | 3,415 | +3,415 | −138 |
| **Housing side** | **4,907** | **5,999** | **+1,092** | CoG −72 / CoB −109 |
| Suction lifter | 820 | 250 | −570 | — |
| Clamp arm + base ball | 195 | 45 | −150 | — |
| **Complete system** | **5,922** | **6,294** | **+372 g** | requirement +200…+400 g ✓ (nominal L; the weigh-then-cut rule gives ≈ 244 mm for +300 g) |

No trim ballast is used.

### 5.3 Cut-to-length rule (do this before cutting the pipe)
Each mm of pipe adds 13.11 cm³ of air and 2.28 cm³ of PVC (3.20 g), so **+12.2 g of net lift per mm**.

1. Weigh every part (dry) once delivered. Compute `net_fixed` = Σ (displacement − mass) for all parts **except** the pipe and the cavity air. Displacement of PVC parts = mass / 1.40, steel = mass / 7.95. For the estimates above, net_fixed = −2,815 g.
2. **L = (300 g − net_fixed − 138 g) / 12.2 g/mm.** The 138 g is the air in the gasket, web and cap-gap zones.
3. Sensitivity to the unknown Festflansch mass, for a +300 g target:

| Festflansch mass | 1.20 kg | 1.45 kg | 1.70 kg |
|---|---|---|---|
| L for +300 g | 232 mm | 238 mm | 244 mm |

±10 mm of pipe = ±122 g. Keep L ≥ 152 + clamp width + 20 = 202 mm (checked by `assert`).

### 5.4 Moments on the articulation (housing horizontal)
- Housing-side net lift ≈ **10.7 N**.
- The housing is **nose-heavy**: CoG is 97 mm and CoB 60 mm ahead of the clamp. The point where the net force acts lies behind the cap, so no clamp position on the exposed pipe gives zero moment. The clamp therefore sits at the **rearmost** position (centre Z = −169.5, 5 mm ahead of the cap). The residual moment at the housing ball is **≈ 1.1 N·m nose-down** (1.5 N·m if mid-pipe).
- The base ball also sees lift × arm reach: **1.0 / 1.3 / 1.6 N·m** for 90 / 120 / 150 mm reach (wall vertical, arm horizontal).
- **⚠ Open risk:** the holding torque of the 1" ball clamp hasn't been measured. Measure it with a spring scale at a known lever. It needs ≥ 3 N·m to give a margin for turbulence.

## 6. Rear closure, gland & strain relief
- **Penetration:** one central hole in the cap base, drilled Ø14.5 and **hand-tapped M16×1.5**. That gives 6.7 threads in a 10 mm base, which is ample for 0.055 MPa. The gland's O-ring seals on the flat outer cap face. **No internal locknut**, and assembly is from outside only. Requires a measured cap base **≥ 8 mm**. If it's thinner, use a long-thread (≥ 15 mm) PA gland with a PA locknut.
- **Gland:** polyamide M16×1.5, IP68, **clamping range 4–8 mm**, for example Schneider Electric ISM71502. The Ø6.2 cable sits mid-range and the insert seals directly on the jacket, with no build-up sleeve. Check the dome nut before each deployment and replace the gland yearly (spares in the BOM).
- **Strain relief:** the cable runs forward along the pipe in a 60–80 mm slack loop to the A4 pipe clamp. It's held by a **rubber-lined A4 P-clip** on the clamp's ear bolt; plain cable ties slip on a round jacket at roughly 50–100 N. A pull of up to the 200 N design case goes into the clamp and the wall mount, not the gland.

## 7. Wall mount & articulation
- Dual-pad suction lifter (2× Ø118 pads). Pads must sit on tile faces without crossing grout lines, which leak vacuum. EPDM or silicone pads are preferred to NBR in chlorinated water.
- 1" scuba base ball, M8 A4 through-bolt in the lifter bridge, with nylon isolation washers (aluminium–stainless galvanic pair).
- 90 mm double-ball clamp arm.
- Housing: **A4-only** rubber-lined Ø140 pipe clamp with a welded M8/M10 nut, carrying the second 1" ball, at Z = −169.5 (rearmost position on the exposed pipe, see §5.4).
