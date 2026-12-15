# Diagrams — Hikvision DS-2CD2086G2-IU/C Housing

All images in this document are PNG renders of the OpenSCAD models in [`model/`](model/). The models
are the single source of truth. To regenerate the complete set after changing a parameter:

```bash
cd cam-body-diy/design_Hikvision_DS-2CD2086G2/model
bash render_views.sh
```

The script uses `--viewall --autocenter`, so each image is framed from the model itself. Close-ups
are defined by an axial clip band in `full_assembly.scad` (`clip_axial`, `clip_z_min`, `clip_z_max`).
The 3D views use `--projection=o` (orthographic) except the exploded and cradle views, which use
perspective.

---

## 1. Overall system — top view

![Top view: wall mount, articulation joint and housing orientation](model/renders/assembly_top.png)

The camera looks along the housing axis (window to the right), **away from the wall into the
pool**. The tiled wall is the vertical line at the left, behind the cap. The two suction pads sit on
the wall. The aluminium lifter bar stands off the wall, and the 150 mm double-ball arm runs along
the axis to the housing ball on the rear pipe clamp. The cable gland is at the cap; the cable loops
to the P-clip on the lifter bar.

| Item | Value |
|---|---|
| Window face to wall face | 354.0 mm |
| Cap to wall clearance | 122.5 mm |
| Double-ball arm | 150 mm |
| Pad centres | 140 mm |
| Window face to cap rear face | 231.5 mm |
| Clamp centre, Z | −144.0 mm |

## 2. Side cutaway — internal layout

![Side cutaway: camera behind the window, cradle, pins, cable routing, desiccant, rear closure](model/renders/assembly_cutaway.png)

Half section, near half removed (`cut_angle = 180`).

| Feature | Position / value |
|---|---|
| Camera front face | 2.2 mm behind the window inner face |
| Camera barrel | Ø 68 → Ø 70 → Ø 68, core 89.56 mm |
| Front foam ring | none: the optical path to the window is open (zero vignetting) |
| Cradle front collar | Ø 99.6, aperture Ø 78 |
| Axial shoulder stop | Ø 78 / Ø 69.2 × 4, on the camera Ø68 → Ø70 step (22 mm behind the face) |
| Centring ring | Ø 70.4 × 16 on the Ø 70.0 mid band |
| Rear plate + foam | Ø 80 × 5 plate, Ø 80 / Ø 22 × 2.2 foam |
| Retention pins | 3 × Ø 6.2, engagement 4.0 mm |
| Cradle legs | 3 × 8 × 3.5 mm, 107 mm, tie ring at 65 % |
| Desiccant | 10 g, tied to the rear plate, off-axis |
| Termination | DIGITUS Cat 6A shielded keystone + standard RJ45 plug, behind the stub (T568B, no splice) |
| Free bore behind the stub (to the cap inner bottom) | 112 mm |
| Gland | brass M16 × 1.5 in the cap base |

## 2b. Internal termination — keystone and RJ45 plug

![Internal termination: camera stub, RJ45 plug, DIGITUS keystone and external cable](model/renders/internal_termination.png)

Side section of the rear bore. The camera cable leaves the Ø 17.5 stub, passes through the Ø 22
cradle-plate hole, and ends in a standard 8P8C plug. The plug mates with the DIGITUS Cat 6A shielded
tool-free keystone, which is punched onto the external cable. The keystone and plug float inline;
there is no holder and no cable tie. The external cable foil/drain is bonded to the module shield
clamp; shielding ends at the keystone.

| Feature | Value |
|---|---|
| Keystone | DIGITUS Cat 6A shielded tool-free, ≈ 14.5 × 19.5 × 30 mm ⚠ |
| RJ45 plug | 8P8C, ≈ 11.7 × 8.6 × 23 mm, T568B ⚠ |
| Insertion depth | 12 mm |
| Camera cable run | 15 … 25 mm (20 nominal) |
| Termination stack | ≈ 61 mm |
| Keystone rear | ≈ −169.5 mm |
| External cable run | ≈ 51 mm |
| Free bore | 112 mm (≈ 51 mm spare) |
| Shield | external foil/drain bonded at the keystone; no camera-side shield |
| Mounting | floating inline; no holder, no cable ties |

## 3. Exploded assembly

![Exploded assembly: cap and gland, cradle, camera, flange, gasket, window, bolts](model/renders/assembly_exploded.png)

The pipe is hidden in this view to show the internal stack. Explode distance 45 mm per level.

| Order (front to rear) | Part |
|---|---|
| 1 | Bolt set: NBR protection washers, DIN 9021 washers, M10 × 60 bolts, nuts |
| 2 | PMMA window Ø 220 × 8 |
| 3 | Full-face EPDM gasket 220 / 120 × 3 |
| 4 | Festflansch d110 / DN100 |
| 5 | Camera (stepped barrel) |
| 6 | Camera cable RJ45 plug + DIGITUS keystone (inside the rear bore) |
| 7 | Camera retention cradle, rear plate foam, desiccant |
| 8 | Klebekappe + brass gland |

The bowl at the far left is the glued rear cap. The gland screws into its base. The keystone and
plug are inside the rear bore, behind the cradle plate.

## 4. Front optical port — seal and clamping stack

![Front port section: window, gasket, flange, bolt stack and camera front](model/renders/front_port_seal.png)

Side section through the front closure. From the outside in: bolt head, A4 washer, NBR protection
washer, PMMA
window, gasket, flange plate, then the camera front with the cradle collar and the shoulder stop.

| Layer | Thickness |
|---|---|
| Washer DIN 9021 | 2.5 mm |
| NBR protection washer | 2.5 mm |
| PMMA window | 8.0 mm |
| Gasket, compressed | 2.5 mm (free 3.0) |
| Flange plate | 22 mm |
| Washer + nut | 2.5 + 10 mm |
| Bolt | M10 × 60 A4-70 at 8 N·m |

## 5. Rear cable gland and external strain relief

![Rear view: brass gland at the cap, cable, slack loop, P-clip and clamp](model/renders/rear_gland_strain_relief.png)

The cable leaves the gland, turns around the cap edge, and runs forward along the pipe underside.
The P-clip on the lifter bar (wall-fixed) takes the axial pull. The slack loop between the gland and
the clip absorbs pan and tilt. The view is a side profile in the 122.5 mm gap between the cap and the
wall; the near part of the housing is cut away.

| Feature | Value |
|---|---|
| Gland thread | M16 × 1.5, tapped in the cap base |
| Gland torque | 4 … 6 N·m |
| Cable | 6.2 mm S/FTP, clamp range 4 … 8 mm |
| Slack loop | 60 … 80 mm |
| P-clip | A4, rubber-lined, on the lifter bar |

## 5b. Gland sealing interface — section

![Gland section: tapped M16x1.5 in the cap base, hex body and dome nut](model/renders/rear_gland_section.png)

Tight section at the cap base. The brass thread engages the tapped PVC-U hole. The sealing O-ring
sits on the flat outer face of the cap. The cable passes through the elastomer insert and the dome
nut. The keystone sits inside the rear bore and is not visible in this view.

| Feature | Value |
|---|---|
| Tap drill | Ø 14.5 |
| Thread engagement | ≥ 8 mm of cap base (11 mm nominal) |
| O-ring seal face | flat outer cap face |
| Pull-off path | P-clip to the lifter, not the gland |

## 6. Wall mount — suction pads, lever, adapter and ball joint

![Wall mount: wall behind the housing, two suction pads on tiles with grout lines under them, lifter bar, arm and clamp](model/renders/wall_mount_detail.png)

The wall is **behind the housing**: the lens faces away from the wall into the pool, and the cap
faces the wall. Two Ø 118 suction pads sit flat on the tiled wall, side by side. One grout line
passes under each pad; the QA protocol tests this case. The aluminium lifter bar stands off the wall
and carries the lever handles. Its bridge holds the 1" base ball, and the 150 mm double-ball arm
runs along the axis to the 1" housing ball on the rear pipe clamp.

| Item | Value |
|---|---|
| Wall position | behind the housing, perpendicular to the axis |
| Pad diameter | 118 mm |
| Pad centres | 140 mm |
| Pad area, two pads | 219 cm² |
| Estimated hold, two pads | ≈ 438 N at 0.2 bar |
| Constant pull-off | 10.3 N downward |
| M8 adapter | A4 with nylon isolation washers |
| Ball system | 1" scuba, double-ball clamp arm |

## 7. Camera retention cradle — printed part

![Camera retention cradle: front collar, centring ring, integral pins, legs and tie ring](model/renders/camera_cradle.png)

| Feature | Value |
|---|---|
| Cage diameter | 99.6 mm (bore 100.2 … 101.6) |
| Front collar | Ø 99.6, aperture Ø 78, finger notches at 3 and 9 o'clock |
| Axial shoulder stop | Ø 78 / Ø 69.2 × 4 mm at the camera Ø68 → Ø70 step, on 3 struts |
| Centring ring | Ø 70.4 × 16 mm on the Ø 70.0 camera mid band |
| Retention pins | 3 × Ø 6.2 × 4.0 mm, integral, chamfered tips |
| Rear plate | Ø 80 × 5 mm, central Ø 22 (clears the Ø 17.5 stub and the RJ45 plug), three Ø 3 desiccant holes |
| Legs | 3 × 8 × 3.5 mm, 107 mm, tie ring at 65 % |
| Centring leaves | 3, tip Ø 102.7, 90 / 210 / 330° |
| Material | PETG (ASA or PA12 SLS alternatives) |
| Mass | ≈ 110 g |

## Force and moment summary

The renders show geometry. The force and moment numbers come from `mechanical_design.md` §5 and §7
and are repeated here for quick reference:

| Quantity | Value |
|---|---|
| Net lift, complete system | −1.05 kg (10.3 N downward); sinks |
| Centre of gravity, Z | ≈ −79 mm |
| Centre of buoyancy, Z | ≈ −88 mm |
| Net static moment at the housing ball | ≈ 0.9 N·m |
| Ball clamp design target | ≥ 3 N·m |
| Holding force, two pads | ≈ 438 N at 0.2 bar |
