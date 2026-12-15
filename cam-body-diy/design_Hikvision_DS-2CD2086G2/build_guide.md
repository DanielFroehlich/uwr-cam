# Step-by-Step Construction Guide — Hikvision DS-2CD2086G2-IU/C Housing

Hand tools only. Read the complete guide before you buy or cut anything. The numbers come from
`model/housing_params.scad`; if a measurement differs, change the parameter and re-run
`bash model/render_views.sh`.

⚠ = measure or verify before you continue. See the list in step 1.

---

## 1. Tools, PPE and consumables

### 1.1 Hand tools

| Tool | Use |
|---|---|
| Fine-tooth saw (24 TPI) or PVC pipe cutter | cut the d110 pipe |
| Hand drill and bits: Ø 3, Ø 6.8, Ø 14.5, Ø 18 | pilot holes, pin-hole check, gland tap drill, window holes |
| M16 × 1.5 taper tap and plug tap | cable-gland thread in the cap |
| Tap wrench | turn the taps |
| Torque wrench 0 … 20 N·m with a 17 mm socket | window bolts, gland |
| Calipers 0 … 150 mm | all dimensions |
| Kitchen scale, 1 g resolution | weigh the finished housing (check) |
| Flush cutters / small side cutters | trim the cable jacket, conductors and heat-shrink |
| RJ45 crimper (8P8C) | crimp the camera plug; practice on spare plugs |
| Cable tester / continuity tester | verify T568B, all 8 conductors and the shield |
| Heat gun | adhesive-lined heat-shrink (DC branch, thin-jacket build-up) |
| Multimeter (continuity) | identify the pigtail conductors and the DC branch |
| Deburring tool, half-round file, sandpaper 240 and 400 | pipe and hole edges |
| Marker, masking tape, soft rule | witness marks and alignment |
| Utility knife | foam disc (plate) |

### 1.2 PPE and consumables

| Item | Use |
|---|---|
| Safety glasses | drilling, solvent weld |
| Nitrile gloves | solvent weld, silicone grease |
| PVC-U adhesive and cleaner (PVC-Welt/HTC THF-free, 250 ml each) | flange and cap weld |
| Silicone grease (a thin film, O-ring only) | gland O-ring |
| Clean water and soft cloth | PMMA cleaning only |
| Dry paper towels | immersion test (QA) |

**Do not** use alcohol, acetone, ammonia or window cleaner on the PMMA. Use water only.

## 2. Measure-on-delivery (do this first)

Measure each item and write the value in `model/housing_params.scad`. Then open the model: the
`assert()` rules stop the render if a dimension is not safe.

| Item | Parameter | Expectation |
|---|---|---|
| Pipe bore at both ends, several angles | `pipe_id_min`, `pipe_id_max` | 100.2 … 101.6 mm |
| Flange web bore, hub OD, plate thickness, overall height, socket depth, web thickness | `ff_web_bore`, `ff_hub_od`, `ff_thick`, `ff_overall`, `ff_socket_depth`, `ff_z` | web bore ≥ camera 70 + clearance; PVC-Welt nominal 105.8 / 131 / 22 / 94 / 88 / 6 |
| Cap socket depth, base thickness, closed-end wall, OD, mass | `cap_socket_depth`, `cap_base`, `cap_gap`, `cap_od` | flat cap; base ≥ 8 mm; nominal 61.5 / 11 / 0 / 125 |
| Clamp width and ball-boss interface | `clamp_width`, `ball_x` | PVC-Welt V4A clamp: 20 mm wide, M8/M10 boss |
| Camera rear-hole PCD, angles, hole depth, chassis-screw depth | `cam_rear_hole_pcd`, `cam_rear_hole_angles`, `cam_hole_depth`, `cam_screw_depth` | depth > 8 mm |
| Camera front glass OD | `cam_glass_od` | about 60 mm |
| Camera mid-band position and length | `cam_mid_band_ctr`, `cam_mid_band_len` | — |
| Pigtail connector type and length | — | before any cut |
| Pigtail conductor count, gauge and jacket OD | — | 8 Ethernet wires + DC branch expected; the plug choice depends on it |
| Pigtail colour code and pinout | — | map with continuity; do not trust the colours |
| DC branch colours and location | — | usually red/black to a Ø 5.5 barrel jack |
| Camera cable length, stub to connector | — | leaves 15 … 25 mm after the cut |
| DIGITUS keystone face/body/snap-in dimensions | `ks_w`, `ks_h`, `ks_len`, `ks_jack_depth` | 14.5 × 19.5 × 30 nominal ⚠ |
| RJ45 plug body and boot dimensions | `rj45_plug_w/h/len`, `rj45_boot_d` | 11.7 × 8.6 × 23 nominal ⚠ |
| Gland insert and dome fit over the cut cable | — | must pass over the bare cable, not the keystone |

Probe the rear holes with a soft plastic pin. Do not push a hard tool onto the screws. If the
chassis screws sit less than 7 mm below the rear face, stop: the pins cannot engage safely without
contact. Report this case before you print the cradle.

Test the selected RJ45 plug and its boot through the printed Ø 22 cradle-plate hole before you cut
the camera cable. The plug must pass with light force; the keystone must not pass.

## 3. Cut the pipe to the fixed length

The hull length is fixed by packing. The housing sinks by design (`design_decisions.md` D9); the
length is not set by buoyancy.

1. The cut length is **L = 204 mm**. This gives 112 mm of free bore behind the camera and
   ≈54.5 mm of exposed pipe for the clamp. The net lift is about −1.05 kg with the original parts;
   re-weigh the PVC-Welt flange/cap (see `mechanical_design.md` §5).
2. If your camera or your termination stack needs more space, you may cut up to 220 mm. The lower
   limit is about 190 mm (40 mm clamp seat); 172 mm no longer leaves room for the clamp with the
   PVC-Welt flange/cap.
3. Mark 204 mm on the pipe from one square-cut end. Cut it.
4. Deburr both ends inside and outside. Chamfer the outside edge about 1 mm. The socket weld needs a
   clean, dry surface.
5. After assembly, weigh the complete housing (dry). The expected mass is about 4.24 kg. Record it.

## 4. Drill and tap the cap

1. Find the centre of the cap base. Mark it. Check with calipers from the rim.
2. Drill a pilot hole Ø 3, then Ø 14.5 through the cap base. Keep the drill square to the base.
3. Blow out the chips.
4. Start the M16 × 1.5 taper tap. Keep it square. Turn a quarter turn, then back a half turn. Use a
   drop of water as a lubricant. Do not use oil.
5. Finish with the plug tap until the thread is full depth (cap base ≥ 8 mm).
6. Blow out the chips again. Check the gland: it must turn in by hand and seat on the outer face.
7. Remove the gland for the weld step.

## 5. Prepare the PMMA window

1. If the window is pre-drilled, check the 8 × Ø 18 holes on PCD 180. Deburr both faces. The holes
   must not chip.
2. If you drill: clamp the PMMA on a wooden backer, use a sharp Ø 18 bit at low speed, and increase
   the size slowly. PMMA cracks from heat and from an unsupported exit.
3. Clean the window with water and a soft cloth. Dry it.

## 6. Solvent-weld the flange and the cap

1. Check the dry fit. The pipe must enter the flange socket and the cap socket with a light push.
2. Clean both sockets and the pipe ends with the cleaner. Wait until they are dry.
3. Mark the bolt-hole clock position on the flange: put the bolt holes so that no hole sits at
   12 o'clock (the bolt circle straddles it). Mark the same line on the pipe.
4. Apply adhesive to the inside of the flange socket and to the pipe end. Insert the pipe fully and
   hold it for 30 s. Turn it to the witness mark. Wipe the excess.
5. Repeat at the cap end. Keep the cap square.
6. Put the assembly on a flat surface. Leave it for 24 h before you load it.

## 7. Witness marks

1. Draw a line across the flange, pipe and cap at 12 o'clock.
2. Draw the camera horizon reference on the cap.
3. These marks let you reassemble the same orientation after service.

## 8. Assemble the gland and the strain relief

1. Fit the gland O-ring on its seat on the gland body. Apply a thin film of silicone grease to the
   O-ring only.
2. Fit the gland **body** into the tapped hole. Tighten by hand, then a quarter turn with a wrench,
   4 … 6 N·m. Never above 8 N·m. Leave the dome nut and the elastomer insert off: they must be slid
   onto the external cable before the keystone is punched, and they cannot pass over it.
3. Fit the rubber liner into the rear pipe clamp. Put the clamp on the rear exposed pipe at Z =
   −144 mm (15 mm from the cap edge; 5 mm clamp-edge gap). Do not tighten it fully yet.
4. Fit the P-clip on the lower edge of the lifter bar.
5. Check the ball on the clamp boss. Tighten the clamp screw by hand.

## 9. Terminate the external cable (keystone) and the camera cable (RJ45 plug)

**Ordering rule.** Push the external cable through the M16 gland **first**. Punch the keystone down
only afterwards, when the cable end is at the front opening. The keystone cannot pass through the
gland or the Ø 22 cradle-plate hole. If you punch it down too early, you cannot install the cable.

1. Prepare the external cable. If it is a patch cable, cut the factory plug off the housing end;
   keep the plug at the switch end. Slide the gland dome nut and the elastomer insert onto the cut
   end and move them at least 1.5 m toward the switch end, so they stay outside the housing when the
   cable is pushed through the gland. They must pass over the bare cable, not over the keystone.
2. Push the cut end through the gland from outside into the cap, then forward through the pipe until
   it comes out at the front opening. Keep 300 … 500 mm accessible. Do not punch down yet.
3. Measure the camera pigtail before you cut it: connector type and length, conductor count and
   gauge, jacket OD, colour code, and the DC branch. Record the values in
   `model/housing_params.scad` and in the build log. Identify the eight Ethernet conductors by
   continuity. Do not trust the colours.
4. Cut off the factory pigtail connector. Strip the jacket 25 … 30 mm. Cut the DC branch short.
   Seal each DC conductor with adhesive-lined heat-shrink, fold it back and cover it with a larger
   sleeve. Isolate any alarm or audio conductors the same way. Do not shorten the Ethernet
   conductors.
5. Crimp the RJ45 plug on the camera cable: T568B, all eight wires. Leave 15 … 25 mm of cable
   between the stub end and the plug cable entry (20 mm nominal). Insert the wires fully, crimp,
   and pull-test each conductor. Check that the plug clamps the jacket. If the jacket is thinner
   than 4.5 mm, add heat-shrink at the plug entry or use a plug rated for the measured gauge. Keep
   the boot or heat-shrink OD at 20 mm or less so it passes the Ø 22 plate hole.
6. Punch down the external cable into the DIGITUS keystone at the front opening. Follow the DIGITUS
   instruction sheet: T568B, trim the wires, fold the foil back, land the drain wire under the
   shield/strain-relief clamp, and close the cover. Use the module's own strain relief. Do not add
   copper foil or a cable tie around the module.
7. Plug the camera RJ45 plug into the keystone jack for the bench test. Check that the latch
   engages.
8. Bench electrical test. Connect the switch-end plug to a PoE injector or switch and a laptop. The
   link is camera -> plug -> keystone -> external cable -> switch. Check a 100 Mbit link, the camera
   web interface, and a 4K stream. Check T568B with a cable tester. Check the shield bond from the
   external cable drain/foil to the module clamp. If there is no link, check the pinout and the
   crimp before assembly. **Disable the IR illuminator.** Set the main stream to 3840 × 2160 at
   25 fps. Set the lens focus to hyperfocal for 1 … 12 m.
9. After the test, unplug the camera plug. The keystone cannot pass the Ø 22 cradle-plate hole, so
   it must stay outside the cradle while the camera is inserted. Measure the finished termination
   stack: camera cable run + plug + keystone. Record the keystone rear position. The stack is about
   61 mm at the default settings and must leave 30 mm or more of bend/slack in the 112 mm free bore.

## 10. Install the camera, cradle and termination

1. Check the printed cradle. The cage must pass the pipe bore. Test the three pins in the camera
   rear holes: they must enter 4 mm with light finger pressure and must not touch the screws.
2. Check the axial shoulder ring (Ø 69.2). The camera front cap (Ø 68) must pass it, and the Ø 70
   mid tube must stop on it.
3. Glue the plate foam disc to the front face of the cradle rear plate. Align the three pin holes
   and the central Ø 22 hole.
4. Slide the camera into the cradle from the front. The rear stub and the camera cable pass through
   the Ø 22 foam/plate hole; the cable trails behind the plate. Rotate to align the three pins and
   press the last 4 mm. The Ø 70 step must touch the shoulder ring. The camera front must sit
   2 … 3 mm behind the window plane. Check with calipers through the bore.
5. Crimp the camera plug with the chosen 15 … 25 mm camera cable run if it is not already crimped.
   The plug has passed through the Ø 22 plate hole with the camera. Now mate the plug to the
   keystone. The camera, cradle, plug and keystone are one unit.
6. Insert the unit into the pipe from the front, keystone first. The external cable trails through
   the gland. As the unit goes in, pull the extra external cable back out through the gland from
   outside until the internal run is about 51 mm with a gentle bow. Do not pull the camera by the
   cable, and do not pull against the camera.
7. Push the unit until the three cradle legs touch the cap inner bottom. The front collar must clear
   the flange web bore. The keystone floats behind the cradle plate in the free bore.
8. Fit the elastomer insert and the dome nut onto the external cable. Thread the dome nut onto the
   gland body. Tighten hand-tight plus a quarter turn. Check the jacket clamp and the O-ring seal.
9. Check the axial position: the camera must not move forward when you push it toward the window.
   The plate foam must be compressed between the plate and the camera rear face.
10. Tie the desiccant pouch to the two holes in the rear plate, on the upper or side position and
    clear of the keystone, plug and cable. Keep it out of the floating stack's sag path. Use the
    pouch as the last item.
11. Re-check the link with the camera in the housing and the window open. Then close the window per
    § 11.

**Service removal.** Open the window. Reach behind the cradle plate through the annular gap (or the
Ø 22 hole alongside the camera cable) with a small flat tool and press the plug latch. Then press
the camera slightly rearward to unload the plate foam, rotate it off the pins and pull it forward;
the plug passes the Ø 22 hole and the keystone stays behind on the external cable. Do not pull the
camera with the latch engaged.

## 11. Close the front window

1. Put the gasket on the flange face. Check the hole pattern.
2. Put the window on the gasket.
3. Put the NBR protection washers and the A4 washers on the bolts: NBR washer against the PMMA,
   A4 washer on top. Insert the bolts from the outside. Put the washers and the nuts on the
   inside.
4. Tighten by hand in a crosswise pattern. Then use the torque wrench in three passes: 4, 6, then
   8 N·m. Always crosswise. Never above 10 N·m.
5. Check the gasket line. A small even bulge at the outer edge is correct. No gap, no cut.

## 12. Assemble the wall mount

1. Install the 1" base ball on the lifter bridge with the M8 A4 bolt and the two nylon isolation
   washers.
2. Install the 1" housing ball on the clamp's M8/M10 boss.
3. Connect the balls with the **150 mm** double-ball arm. The wall stays behind the housing; the
   lens points into the pool. Set a medium clamp force to start.
4. Attach the suction lifter to the wall: clean the tile area first, set each lever, pull each pad
   by hand.
5. Point the housing. Tighten the ball clamps. Check that the camera horizon is level.
6. Route the cable from the gland out into the gap and to the P-clip on the lifter bar. Put the
   slack loop between the gland and the clip. Clip the cable into the P-clip.
7. Do the QA protocol before the first deployment.

## 13. 3D print materials and settings

### 13.1 Parts to print

| Part | File | Material | Print settings | Notes |
|---|---|---|---|---|
| Camera retention cradle | `model/camera_cradle.scad` | PETG | 0.2 mm layers, 4 perimeters, 30 % gyroid, pins 100 % | 212 mm long; SLS (PA12) recommended; FDM needs supports under the legs |
| Flange spacer ring | — | — | — | **Not used.** The full-face gasket backs the whole window. |

### 13.2 Material selection for chlorinated pool water

| Material | Verdict | Reason |
|---|---|---|
| PETG | Recommended (FDM) | Good chlorine resistance, low moisture uptake, strong layer bonds, low cost |
| ASA | Acceptable | Better UV resistance, not needed indoors; good chlorine resistance |
| PA12 (SLS) | Recommended for the long cage | Isotropic, no supports, tight tolerances; higher cost |
| PLA | Rejected | Hydrolyses and becomes brittle in warm water |
| ABS | Rejected | Poor layer bonding in water, warping |

### 13.3 Print orientation and tolerance

1. Print the cage lying on one rail side. This puts the rails and legs in the strong direction.
2. Print the pins vertical if your printer allows; if not, orient the pin layers perpendicular to
   the pin axis and use 100 % infill on the pins and their bosses.
3. After printing, test the three pins in the camera holes. The pins must fit with light pressure
   and about 0.3 mm clearance. Sand lightly if tight. Reprint if loose.
4. Test the cage in the pipe. The cage must slide with light force; the leaves must just touch the
   bore.
5. Check the rear plate and the tie ring for warping. A warped plate misaligns the pins.

### 13.4 Print-service notes

If you order from a service, send `model/camera_cradle.scad` plus `model/housing_params.scad` (the
cradle includes the second file). Ask for PETG FDM with the settings above, or PA12 SLS. Ask the
service to keep the pins within ± 0.1 mm. The cradle is the only printed part in this design.
