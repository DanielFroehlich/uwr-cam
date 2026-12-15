# Mechanical Design and Engineering Sizing — Hikvision DS-2CD2086G2-IU/C Housing

*The OpenSCAD model in [`model/`](model/) is the single source of truth. This document cites the
model's values. `model/housing_params.scad` holds all dimensions and the design-rule asserts. If a
value here and the model disagree, the model wins and this document must be corrected.*

*Coordinates: Z = 0 is the front face of the PMMA window. Negative Z points to the rear.
The assembly renders use Z = 0 at the window face; `model/full_assembly.scad` rotates the model for
the diagrams.*

---

## 1. Architecture and longitudinal layout

The housing has one pressure opening. The front viewport is also the service opening (see
`design_decisions.md` D1). The parts, front to rear:

1. 8 × M10 bolt set, NBR protection washers and DIN 9021 washers
2. PMMA window Ø 220 × 8
3. Full-face EPDM gasket, EN 1514-1 Form FF DN100 (Ø 220 × Ø 120 × 3, compressed 2.5)
4. Festflansch d110 / DN100 (glued socket flange, PVC-Welt AF0704.000.110)
5. PVC-U pipe d110 × 4.2, cut length L = 204 mm (fixed by packing, §5)
6. Klebekappe d110 (flat glued cap, PVC-Welt AF0819.000.110), tapped M16 × 1.5
7. Brass IP68 cable gland, 4 … 8 mm clamping range
8. External strain relief: P-clip on the lifter bar plus slack loop (wall behind)

### 1.1 Z-datum table (nominal, L = 204 mm)

| Datum | Z (mm) | Note |
|---|---|---|
| Window front face | 0.0 | datum |
| Window rear face | −8.0 | |
| Flange sealing face | −10.5 | gasket compressed to 2.5 mm |
| Flange plate rear face | −32.5 | plate 22 mm |
| Pipe front end (pipe stop) | −16.5 | 6 mm flange web |
| Flange hub end | −104.5 | socket 88 mm, start of exposed pipe |
| Camera front face | −10.2 | 2.2 mm behind the window inner face |
| Camera rear face | −99.8 | core 89.56 mm |
| Cable stub end | −108.5 | total 98.3 mm |
| Keystone rear (nominal) | −169.5 | floating; camera cable run 20 mm |
| Cradle rear plate | −102.0 … −107.0 | plate 5 mm, foam 2.2 mm behind the camera |
| Pipe rear end | −220.5 | |
| Cap front edge on pipe | −159.0 | socket 61.5 mm |
| Cap inner bottom | −220.5 | flat cap, pipe bottoms out |
| Cap outer face | −231.5 | base 11 mm |
| Gland rear end | −253.5 | gland length 22 mm |
| Clamp centre | −144.0 | rear exposed pipe, 15 mm from the cap edge |
| Overall length | ≈ 254 | incl. gland (excl. bolt heads and cable loop) |

Derived quantities (echoed by `full_assembly.scad`):

| Quantity | Value |
|---|---|
| Exposed pipe length | 54.5 mm (flange hub end to cap edge) |
| Internal cavity length | 212.5 mm (window inner face to cap inner bottom) |
| Free bore behind the camera stub | 112 mm to the cap inner bottom (spec: ≥ 50 mm) |
| Termination stack | 61 mm (camera cable run 20 + exposed plug 11 + keystone 30) |
| External cable run | 51 mm (keystone rear to cap inner bottom) |
| Bolt stack, free gasket | 50.5 mm (bolt 60 mm) |

## 2. Component dimensions

| Component | Dimensions | Status |
|---|---|---|
| Pipe PVC-U d110 PN10, SDR 26 | OD 110, wall 4.2 (minimum), ID 101.6; published bore band 100.2 … 101.6 | PVC-Welt AR0110.P10 |
| Festflansch d110 / DN100 | OD 220, plate 22, overall 94, web 6, socket 88, PCD 180, 8 × Ø18, hub OD 131, bore ≈Ø105.8 | PVC-Welt AF0704; web bore ⚠ |
| Gasket EN 1514-1 FF DN100 | 220 × 120 × 3, 8 × Ø 18 on PCD 180 | diconfa DCK-231, DN100 PN10; hole pattern confirmed |
| PMMA window | Ø 220 × 8, 8 × Ø 18 on PCD 180, polished edges | |
| Bolts | M10 × 60 DIN 933 A4-70; washers DIN 9021 10.5 × 30 × 2.5; nuts DIN 985 | |
| NBR protection washers | 30 × 10.5 × 2.5 under each front A4 washer (protection only, not the main seal) | |
| Klebekappe d110 | flat cap, socket 61.5, base ≈11, gap 0, OD 125 | PVC-Welt AF0819; dimensions ⚠ |
| Cable gland | brass nickel-plated, M16 × 1.5, IP68, clamp 4 … 8 mm, O-ring on the outer face | product ⚠ |
| Camera | Ø 68.0 front/rear, Ø 70.0 mid, core 89.56, total 98.3, stub Ø 17.5 × 8, 365 g | measured spec |
| Camera rear holes | 3 × Ø 6.5, depth > 8, on PCD unknown, angles unknown, not threaded | ⚠ |
| Cradle | cage Ø 99.6, front collar Ø 99.6 / aperture Ø 78, shoulder stop Ø 78 / Ø 69.2 × 4, centring ring Ø 70.4 × 16, plate Ø 80 × 5, Ø 22 centre hole, pins Ø 6.2 × 4 | modeled |
| Keystone module | DIGITUS Cat 6A shielded tool-free, ≈ 14.5 × 19.5 × 30, with shield/strain-relief clamp | product ⚠ |
| RJ45 plug | 8P8C, ≈ 11.7 × 8.6 × 23; boot ≤ 20 mm to pass the Ø 22 plate hole | product ⚠ |
| Clamp | V4A/AISI 316 Ø107…112, EPDM-lined, width 20, M6 screw, M8/M10 mounting boss; 1" ball stud in the boss | product ⚠ |
| Suction lifter | 2 × Ø 118 pads at 140 mm centres, lever-actuated, aluminium body | product ⚠ |
| Wall position | behind the cap, face at Z = −354.0 (122.5 mm clearance) | modeled |
| Double-ball arm | 150 mm, 1" system | stock |

## 3. Front closure: stack, preload and strength

### 3.1 Bolt preload and gasket stress

| Quantity | Value |
|---|---|
| Gasket net area (Ø 220 / Ø 120, less bolt holes) | 24 670 mm² |
| Design pressure | 0.055 MPa (0.55 bar) |
| Required gasket seating stress | ≈ 1.3 MPa |
| Total preload | ≈ 32 kN, 4.0 kN per bolt |
| Bolt stress at 8 N·m (M10, K = 0.2) | ≈ 69 MPa, 5 % of A4-70 yield |
| PMMA bearing stress under the washer | ≈ 6.4 MPa |
| Torque | 8 N·m, range 6 … 10, three crosswise passes |

The joint is self-energising. The external pressure acts on the window and pushes it onto the
gasket. The bolts only keep the parts together and set the gasket thickness.

### 3.2 Window stress

| Case | Span | Bending stress at 0.55 bar | Deflection |
|---|---|---|---|
| Supported at the web bore | Ø 101.6 mm | 2.8 MPa | 0.15 mm |
| Conservative: supported at the gasket ID | Ø 120 mm | 3.9 MPa | 0.35 mm |
| Long-term allowable, cast PMMA in water | — | 7 … 10 MPa | — |

The impact requirement sets the 8 mm thickness, not the pressure. A swimmer's hand or the ball can
deliver a short high load. 8 mm cast PMMA distributes that load over the full flange face.

### 3.3 Hull checks

| Check | Value | Limit |
|---|---|---|
| Circumferential stress at 0.55 bar (SDR 26, s = 4.2) | 0.69 MPa | PN10 pipe, ≈ 14 % of nominal |
| Long-tube buckling pressure | ≈ 4.0 bar | safety factor ≈ 7 on 0.55 bar |
| DI / t ratio | 101.6 / 4.2 = 24 | long-tube range is 20 … 100 |
| Cap base stress at 0.55 bar | ≈ 3 MPa | PVC-U allowable ≈ 10 MPa |

## 4. Internal packaging, clearances and assembly path

### 4.1 Radial envelope

| Item | Diameter | Clearance to the bore |
|---|---|---|
| Pipe bore (minimum) | 100.2 | — |
| Cradle cage | 99.6 | 0.3 per side, leaf bumps at Ø 102.7 preload the bore |
| Camera mid band | 70.0 | cage centring ring Ø 70.4 |
| Flange web bore | 101.6 | cage passes with 1.0 per side |
| Gasket inner diameter | 120 | front collar Ø 99.6 passes with 10.2 per side |

### 4.2 Camera position and retention

- The camera front face sits 2.2 mm behind the window inner face. There is **no foam or ring in
  front of the camera face**. The 111° air FOV expands by about 1.46 mm radius per mm of distance;
  at the window plane the cone reaches about Ø 66. Any part smaller than that would cut the image
  corners. The optical path to the window is therefore completely open (zero vignetting).
- The axial datum is a **printed hard shoulder**: a ring Ø 78 / Ø 69.2 × 4 mm, linked to the front
  collar by three struts. It bears on the camera's Ø 68 → Ø 70 step, 22 mm behind the front face.
  The step is hidden behind the opaque front cap, so the shoulder cannot reach the light cone. The
  camera face position is set by this shoulder, not by foam compression.
- Three integral printed pins, Ø 6.2, engage the camera rear holes 4.0 mm. They give the angular
  register. They do not touch the chassis screws: the hole has more than 8 mm depth and the pins
  stay 4 mm or more away from the screw heads (assert-enforced, `pin_engage ≤ screw_depth − 3`).
- A foam disc (Ø 80 / Ø 22 × 3, compressed to 2.2) sits on the cradle rear plate, between the plate
  and the camera rear face. The plate foam gives the axial preload (about 30 … 80 N) and presses the
  camera forward onto the shoulder stop.
- The cradle is a spider cage: 3 rails (20° arcs), 3 legs 8 × 3.5 mm reaching the cap bottom, a
  front collar Ø 99.6 with a Ø 78 aperture, the shoulder stop, and a stiffening tie ring at 65 % of
  the leg length. The cage is captured between the window and the cap. The camera cannot move
  forward because of the shoulder stop; it cannot move rearward because of the plate foam, plate,
  legs and cap.
- The desiccant pouch (10 g) is tied to the two Ø 3 mm holes in the cradle rear plate, **off the
  axis**, so it does not share the central space with the keystone/plug. Keep it out of the floating
  stack's sag path (upper or side position).

### 4.3 Service loop and cable

- Free bore behind the stub: **112 mm** to the cap inner bottom (the real back wall; the pipe bore is
  open through the cap). The camera spec asks for ≥ 50 mm.
- Termination: the external S/FTP cable is punched down to a **DIGITUS Cat 6A shielded tool-free
  keystone** behind the stub. A standard 8P8C RJ45 plug is crimped onto the camera cable (T568B) and
  mates with the keystone. The keystone and plug float inline; nominal stack 61 mm (camera cable run
  20 + exposed plug 11 + keystone 30), external cable run 51 mm, axial spare 51 mm. The plug passes
  the Ø 22 plate hole; the keystone stays behind it. The external cable foil/drain is bonded to the
  module shield clamp; shielding ends at the keystone.
- The keystone and plug are not mounted: they settle on the two cable runs. Keep the desiccant out
  of the sag path and check the stack for chafe against the legs and bore.
- The gland clamps the cable jacket at 4 … 8 mm range (Ø 6.2 cable sits at 1.1 mm compression).
- Outside: 60 … 80 mm slack loop from the gland to a P-clip on the lifter bar; then down the wall.

### 4.4 Insertion path

The camera, cradle and plug are one unit for insertion. The builder slides the camera into the bare
cradle from the front; the rear stub and camera cable pass through the Ø 22 plate hole. The plug is
crimped behind the plate and mated to the keystone, which is already punched onto the external cable.
The camera, cradle, plug and keystone are then inserted into the pipe from the front, keystone first,
until the three cradle legs touch the cap inner bottom. The external cable is pulled back through the
gland from outside to set the internal run. To remove the camera, the builder opens the window, presses
the plug latch with a small flat tool reached behind the cradle plate through the annular gap or the
Ø 22 hole, unloads the plate foam, rotates the camera off the pins and pulls it forward; the plug
passes the Ø 22 hole and the keystone stays behind. The cradle comes out with a gentle pull on the
front collar. No tool touches the camera holes.

## 5. Mass, buoyancy and moments

### 5.1 Method

Every part contributes two numbers: its mass in grams, and the water it displaces. The parts that
are submerged and closed (window, gasket, bolts, flange, pipe, cap, gland, clamp) displace their own
material volume. The **internal air** is one positive term: the enclosed cavity volume minus the
external volume of the objects inside it (camera envelope, cradle material, cable, desiccant).

Net lift = total displacement (cm³) − total mass (g), with water density 1.00 g/cm³.

### 5.2 Pipe lift per millimetre

| Term | Value per mm |
|---|---|
| Enclosed air | 8.107 cm³ |
| Wall material displacement | 1.396 cm³ |
| Wall mass (PVC-U 1.42 g/cm³) | 1.982 g |
| **Net lift** | **+7.52 g/mm** |

### 5.3 Formal balance table (nominal values, L = 204 mm)

Values marked ⚠ must be replaced by weighed values. The housing is **negative** by design
(`design_decisions.md` D9): the length is fixed by packing.

| Item | Mass (g) | Displacement (cm³) | Net (g) |
|---|---:|---:|---:|
| PMMA window Ø 220 × 8 | 362 | 304 | −58 |
| Gasket 220 / 120 × 3 | 80 | 67 | −13 |
| 8 × M10 bolt sets (bolt, 2 washers, nut, NBR washer) | 478 | 60 | −418 |
| Festflansch d110 / DN100 (PVC-Welt) ⚠ | 1050 | 740 | −310 |
| PVC-U pipe d110 × 4.2, L = 204 | 404 | 285 | −119 |
| Klebekappe d110 (PVC-Welt, flat) ⚠ | 140 | 99 | −41 |
| Brass gland + O-ring ⚠ | 30 | 4 | −26 |
| A4 clamp + P-clip ⚠ | 170 | 30 | −140 |
| Camera (external envelope 315 cm³ ⚠) | 365 | — | −365 |
| Cradle PETG ⚠ | 110 | — | −110 |
| Foam disc + internal cable + keystone + plug ⚠ | 25 | — | −25 |
| Desiccant 10 g | 10 | — | −10 |
| Enclosed air (cavity 1 739 cm³ − internal 437 cm³) | — | 1 302 | +1 302 |
| **Housing assembly** | **3 224** | **2 891** | **−333** |
| Suction lifter 2 × Ø 118 ⚠ | 820 | 250 | −570 |
| Ball arm + base ball ⚠ | 195 | 45 | −150 |
| **Complete system** | **4 239** | **3 186** | **−1 053** |

The complete system sinks with about 1.05 kg negative lift. This is the accepted deviation from the
+200 … +400 g requirement. A **recovery lanyard is mandatory** at every deployment.

⚠ Weigh the DIGITUS module + RJ45 plug. They replace the old splice/foil allowance; update the 25 g
row if needed. A ±10 g change shifts the complete-system net lift by ±10 g; if the row changes,
update the exact figures in §5.3, D9 and the README.

⚠ The PVC-Welt flange (94/88) and flat cap (125/61.5/11) are dimensionally different from the Cepex
estimates in the table. Weigh both parts and update the flange/cap rows and the net-lift figures
before relying on the −1.05 kg value.

### 5.4 Length is fixed; buoyancy is a recorded result

The hull length is set by packing (D9), not by a trim rule:

- Camera service space: ≥ 50 mm (spec), 112 mm actual.
- Clamp seat: the 20 mm clamp plus 20 mm margin must sit on the exposed pipe (54.5 mm).
- Lower bound: L ≈ 190 mm (40 mm clamp seat). L = 204 mm keeps 54.5 mm exposed pipe.

After assembly, weigh the complete housing (dry) on a kitchen scale and record the result. The
expected mass is about 4.24 kg. A large difference (more than ± 200 g) means a part is missing or
the pipe length is wrong; check the build.

### 5.5 Centroids (first pass ⚠)

| Quantity | Value |
|---|---|
| Centre of gravity, Z | ≈ −79 mm |
| Centre of buoyancy, Z | ≈ −88 mm |
| Net force | 10.3 N downward |
| Net static moment about the housing ball | ≈ 0.9 N·m, nose-down |

The weight now dominates because the buoyancy is small. The ball clamp must hold about 0.9 N·m
static plus about 0.4 N·m from a 0.2 m/s current on 0.10 m² of frontal area, plus the transient from
a swimmer's touch. The design target is 3 N·m at the clamp. Measure it on the real part.

### 5.6 Three identical units

All three cameras (goal left, centre, goal right) use this one design. The only differences are the
cable lengths and the pigtail lengths. One metre of pipe makes three housings (3 × 204 mm plus kerf).

## 6. Rear closure, gland and strain relief

| Item | Value |
|---|---|
| Drill for the gland thread | Ø 14.5, hand-tapped M16 × 1.5 |
| Cap base thickness at the tapped hole | ≥ 8 mm (≈11 mm nominal for PVC-Welt AF0819) ⚠ must measure |
| Gland torque | 4 … 6 N·m; never above 8 N·m into PVC |
| Gland seal | O-ring on the flat outer cap face; elastomer insert on the jacket |
| Cable compression | Ø 6.2 in a 4 … 8 mm clamp range, about 1.1 mm compression |
| Strain relief | P-clip on the lifter bar, 60 … 80 mm slack loop between the gland and the clip |
| Pull-off load path | cable → P-clip → lifter (wall-fixed). The gland carries no axial load |

Tapping note: cut the thread with a taper tap, then a plug tap. Blow out the chips. Do **not** use
PTFE tape on the gland thread; the O-ring on the outer face is the seal.

## 7. Wall mount and articulation

### 7.0 Geometry

The wall is **behind the housing and perpendicular to the optical axis**. The camera looks away from
the wall into the pool; the cap faces the wall.

| Quantity | Value |
|---|---|
| Wall face, Z | −354.0 mm |
| Window face to wall face | 354.0 mm |
| Cap rear face to wall face (clearance) | 122.5 mm |
| Housing ball, Z / radial | −144.0 / 83 mm |
| Base ball on the lifter, Z | −294.0 mm |
| Double-ball arm | 150 mm, along the axis at x = 83 mm |
| Pads | Ø 118 mm, side by side at x = 83 ± 70 mm, on the wall |
| Furthest housing point from the ball | ≈ 180 mm |

The 150 mm arm keeps the wall 210 mm behind the ball. The housing therefore clears the wall through
the full ± 45° pan and tilt (174 mm < 210 mm). A 90 mm arm would put the wall 150 mm behind the ball
and block the rearward pan.

### 7.1 Load case

| Load | Value |
|---|---|
| Complete system, in air | 4.24 kg (41.6 N) |
| Complete system, net lift | −1.05 kg (10.3 N downward) |
| Constant pull-off at the pads | 10.3 N downward |
| Current load, 0.2 m/s on 0.10 m² | ≈ 2.0 N steady, turbulence peaks 20 … 50 N |
| Swimmer contact transient | 100 … 200 N, short |
| Moment at the base ball | ≈ 1 … 2 N·m |
| Moment at the housing ball | ≈ 0.9 … 1.3 N·m |

### 7.2 Suction pad capacity

| Quantity | Value |
|---|---|
| Pad area, each | 109 cm² |
| Two pads | 219 cm² |
| Holding pressure, good pad on smooth tile | ≈ 2 N/cm² at 0.2 bar residual vacuum |
| Hold force, one pad | ≈ 219 N |
| Hold force, two pads | ≈ 438 N |
| Safety factor on the swimmer transient | > 2 with both pads, > 1 with one pad |

### 7.3 Verification (see also qa_protocol.md §2)

1. Clean the tile area with a soft pad. No algae film.
2. Set the lever of each pad. Pull each pad by hand (about 50 N) before the housing is attached.
3. One pad must be tested over a grout line for the full 12 h deployment. If the hold time is
   below the deployment time, move both pads to full-tile positions.
4. Test the one-hand lever release at 5 m depth with the housing attached.
5. Measure the ball clamp torque with a spring scale or a torque wrench: target ≥ 3 N·m at the
   clamp screw.

### 7.4 Position for minimum moment

The clamp sits at Z = −144.0 mm, as close to the cap as the exposed pipe allows. The weight centre
is at −79 mm. Every millimetre of rearward movement of the ball reduces the pitch moment on the
ball by the matching share of the vertical force.

## 8. Thermal and condensation

### 8.1 Thermal budget

| Path | Estimate |
|---|---|
| Camera dissipation (PoE) | 7.2 W maximum |
| Internal surface: PVC pipe 0.07 m², window 0.038 m², flange | about 0.14 m² |
| Water temperature | 26 … 28 °C |
| Internal air, steady state | 38 … 44 °C |
| Camera limit | +60 °C |
| Margin | > 16 K |

The aluminium camera body is the main heat spreader. It touches the air and radiates to the pipe
wall. IR off prevents the extra 1 … 2 W of the illuminator and stops internal flare.

### 8.2 Condensation

| Quantity | Value |
|---|---|
| Internal air volume | ≈ 1.3 L |
| Water vapour at 25 °C, 45 % RH | ≈ 12 mg |
| Silica gel 10 g capacity at 45 % RH | 1 … 2 g |
| Margin | > 100 × |

Procedure: assemble on a dry day. Insert the freshly regenerated pouch last. Close the cap and the
window within a few minutes. Do not put wet parts inside.

### 8.3 Verification

QA stage 3 (§qa_protocol.md) streams for 6 h in 28 °C water and checks two things: no fog on the
window inner face, and the camera core temperature below +55 °C in the camera web interface.
