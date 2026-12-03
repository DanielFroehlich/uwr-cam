# Step-by-Step Construction Guide: DIY Underwater Camera Housing (rev. B)

Chronological hand-tool instructions for the rev. B housing: Festflansch front closure, full-face EPDM gasket, M10 A4 bolts, tapped-cap nylon gland.

> Related: [`bom.md`](bom.md) · [`mechanical_design.md`](mechanical_design.md) · [`diagrams.md`](diagrams.md) · [`camera_cradle.scad`](camera_cradle.scad) · [`qa_protocol.md`](qa_protocol.md)

---

## 1. Tools, PPE & consumables

### 1.1 Hand tools
- Fine-tooth hand saw (Japanese pull saw or 300 mm hacksaw), plus a paper strip for marking a square cut line.
- Cordless drill. HSS bits Ø3 and Ø14.5 mm. Step drill 4–20 mm (for the PMMA holes if not pre-drilled).
- **M16×1.5 hand tap + tap wrench** (gland thread in the cap).
- Half-round file, deburring knife, 120/240 grit paper. Paint marker (witness marks).
- 2× 17 mm wrenches or sockets (M10 bolts/nuts). 22–24 mm wrench for the gland hex. 13 mm socket (M8 lifter bolt).
- **Torque wrench covering 4–10 N·m** (e.g. a 2–25 N·m model).
- **Kitchen scale (±1 g)** for the weigh-then-cut step.
- Calliper. Cable stripper and RJ45 crimper or pliers (toolless plug). Hot-air gun or lighter for heat-shrinking the unused pigtail leads.

### 1.2 Consumables & PPE
- Safety glasses and nitrile gloves for solvent welding.
- Tangit PVC-U cement + Tangit cleaner.
- Lint-free microfibre cloths. Mild dish soap for cleaning the PMMA window. **Don't use alcohol or solvents on the clamped PMMA** (risk of stress crazing).

---

## 2. Fabrication steps

### Step 1: Measure the parts and fix the pipe length (before cutting!)
1. Measure and note:
   - Pipe: **bore at several angles and both ends** (expected 127.6–129.6). Enter the smallest value as `pipe_id_min`.
   - Festflansch: web bore in front of the pipe stop (**must be ≥ cradle OD + 0.5 = 127.1 mm**), socket depth, hub OD.
   - Klebekappe: socket depth, inner gap, base thickness (**must be ≥ 8 mm** for the tapped gland).
   - Camera: envelope.
   Update `housing_params.scad`, then re-render to re-run the asserts.
2. **Weigh every part dry** and compute the pipe length with the rule in [mechanical_design.md §5.3](mechanical_design.md):
   **L = (300 g − net_fixed − 138 g) / 12.2 g/mm.** The nominal result is ≈ 250 mm. Don't go below 202 mm (clamp seat).

### Step 2: Cut and prepare the pipe
1. Mark length L on the 1 m pipe (MCM 03092361). Wrap a paper strip with its edge overlapping itself to get a square line.
2. Saw along the line, rotating the pipe every quarter turn.
3. Deburr inside and outside. File a **15° chamfer about 3 mm wide** on the outside of both ends, so the solvent cement isn't scraped off when the socket slides on.

### Step 3: Drill and tap the cap for the gland (the only hull penetration)
1. Centre-punch the centre of the Klebekappe base. Drill a Ø3 pilot, then **Ø14.5**.
2. **Tap M16×1.5** by hand, square to the face. Use cutting fluid or soapy water, and back off half a turn every turn.
3. Deburr. The outer face around the hole must be flat and smooth, because the gland O-ring seals there.

### Step 4: PMMA window (skip if ordered pre-drilled)
1. Lay the Festflansch on the film-covered Ø250×8 disc, align the ODs, clamp with padded clamps, and centre-punch the 8 holes through the flange holes.
2. Drill a Ø4 pilot at about 300 RPM with water as coolant, then step up to **Ø18**. Don't force the bit.
3. Smooth and polish the hole bores with fine paper. Notches start cracks. Keep the protective film on.

### Step 5: Solvent-weld the Festflansch and the cap
1. **Dry fit** both fittings onto the pipe and check that the pipe reaches both socket stops. **Rotate the Festflansch so that two bolt holes straddle 12 o'clock** (holes off the vertical centre line). Draw a witness line across both joints.
2. Clean both pipe ends (about 80 mm) and both sockets with Tangit cleaner and let it flash off for 2 min.
3. Apply cement thinly inside the socket and generously on the pipe end. Push home straight, without twisting, and align the witness line. Hold for 30 s and wipe off the excess. Do the cap first, then the Festflansch.
4. **Cure for at least 24 h** before any pressure or water contact.

### Step 6: Witness marks (no machining of the flange)
1. With a paint marker, mark 12 o'clock on the Festflansch **outer rim** (midway between the two top bolt holes) and on the cradle's front lip, matching the upright camera.
2. Don't file or scratch anything near the sealing face. Roll of the cradle is held by the axial foam preload, and the horizon is levelled at the ball joint.

### Step 7: Gland & strain relief
1. Fit the gland's O-ring under its hex and screw the **nylon M16×1.5 gland (4–8 mm)** into the tapped cap from outside. Tighten firmly by hand plus about ¼ turn with a wrench (nylon: don't overtighten). **No locknut inside.**
2. Slide the dome nut onto the clean, undamaged cable. Push the cable through, leaving **≈ 40 cm inside** (RJ45 + coil for pulling the cradle forward).
3. Tighten the dome nut until the insert grips the jacket firmly (the cable must not slide when pulled by hand). There's no build-up sleeve; the insert seals directly on the jacket.
4. Run the outside cable forward along the pipe in a **60–80 mm slack loop** and fix it with the **rubber-lined A4 P-clip** on the pipe clamp's ear bolt, after Step 9. The gland must see no tension when you tug the cable.

### Step 8: Wiring, cradle & camera
1. Strip 35 mm of jacket and terminate the RJ45 field plug (T568B). Test continuity.
2. Glue the **3 mm closed-cell foam ring** onto the cradle's front lip face.
3. Slide the camera into the cradle **from the rear** until it sits against the front lip. The two snap fingers click behind the camera base.
4. Connect the RJ45 to the camera pigtail. Heat-shrink and stow the unused 12 V / alarm leads. Tie the **10 g desiccant pouch** to the 6 o'clock leg through its slots.
5. In the camera web GUI, **disable IR illumination** (flare behind the flat port, plus extra heat).
6. Coil the internal cable flat (bend radius ≥ 25 mm) behind the cradle. With the **witness marks aligned at 12 o'clock**, slide the cradle in from the front, legs first. The 3 flexible leaves centre it in the bore and should give light, even resistance (if it jams, check the measured bore against `pipe_id_min`). The legs then touch the cap bottom and the foam ring stands ≈ 4 mm proud of the flange face. The window compresses it by ≈ 1 mm, which preloads the cradle axially and locks it against roll.

### Step 9: Window, gasket & bolting
1. Clean the inner window face with mild soapy water and dry it with microfibre. **No IPA.** Peel the inner film.
2. Lay the **full-face EPDM gasket** on the Festflansch face with its holes aligned. Lay the window on top with its holes aligned.
3. Each bolt gets: M10×60 → DIN 9021 washer → EPDM pad (pad against the PMMA). Insert through the window, gasket and flange. At the rear add a DIN 9021 washer and a DIN 985 nut, finger-tight.
4. **Crosswise (star pattern), 3 passes:** hand-tight → **4 N·m** → **8 N·m** (permitted range 6–10 N·m). **Never exceed 10 N·m**, and never use PVC-flange catalogue torques (35 N·m), because they crack the PMMA.
5. Check that the gasket bulges evenly all round (≈ 2.5 mm compressed). Peel the outer film.

### Step 10: Mount
1. Drill Ø8.5 through the centre of the suction lifter bridge. Bolt on the 1" base ball with an M8×45 A4 screw, **nylon isolation washers** and a locknut.
2. Fit the **A4** Ø140 lined pipe clamp at the **rear end of the exposed pipe**, 5 mm ahead of the cap edge (rearmost position, see mechanical_design.md §5.4). Bolt the second 1" ball to its nut.
3. Connect both balls with the double-ball arm. Fix the cable with the P-clip (Step 7.4).
4. Continue with [`qa_protocol.md`](qa_protocol.md) before risking the camera underwater.
