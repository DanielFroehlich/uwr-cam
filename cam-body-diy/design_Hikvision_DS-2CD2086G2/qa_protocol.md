# Verification and Quality Assurance Protocol — Hikvision DS-2CD2086G2-IU/C Housing

Do not put the camera in the housing until stage 1 and stage 1.5 pass. The camera must never be the
first thing that gets wet inside the housing.

Order of tests: 1 → 1.5 → 2.5 (dry) → 2 → 3 → 4. Repeat stage 1.5 after every re-closure.

---

## 1. Stage 1 — Bench immersion with dry paper towel

**Goal:** prove the window seal and the cap weld before the camera is at risk.

1. Remove the camera and the cradle. Put a folded dry paper towel inside the empty housing.
2. Fit the window, the gasket and the bolts at 8 N·m. Fit the gland with a dummy cable or a plug.
3. The empty housing floats (about +0.6 kg net lift). Attach about 1 kg of external weight, or hold
   it under. Put it at 1 m depth. Keep it there for 2 h.
4. Take it out. Dry the outside. Open the window. Check the paper towel.
5. **Pass:** the towel is completely dry. **Fail:** any damp spot — find the leak, dry, and repeat.

Check three leak paths: window gasket, flange/pipe weld, cap weld. A wet spot near a weld means the
weld is open. A wet spot near the gasket means low torque, a dirty seal face, or a damaged gasket.

## 2. Stage 1.5 — Vacuum decay (after every closure)

**Goal:** find small leaks before the pool. This also covers the re-openable joint after each service.

1. Close the housing fully. Fit a sealed test plug in the gland, or a dummy cable with the gland tight.
2. Connect a hand vacuum pump to the test port. Draw the pressure to −0.3 bar.
3. Close the valve. Wait 15 min. Read the pressure again.
4. **Pass:** the pressure rises by less than 0.02 bar. **Fail:** a larger rise — find the leak.
5. Release the vacuum slowly. Do not open the window while there is vacuum.

Run this test on the empty housing first. Then run it after every re-closure with the camera inside.
A normal short drop on opening and closing is acceptable; a monotonic rise is not.

## 2b. Stage 2.5 — Termination and link electrical test (dry)

**Goal:** prove the camera plug, keystone, shield and link before the housing is immersed.

1. Camera and termination dry, window open. Connect the external cable's switch-end plug to a PoE
   injector or PoE switch.
2. **Link:** the port must train at 100 Mbit (not 10 Mbit). Open the camera web UI and run the 4K
   main stream for 30 min. **Pass:** no stream errors and no CRC/error-counter increase.
3. **Pinout:** cable tester on the external cable + keystone: T568B, all 8 conductors, no opens or
   shorts. Check the camera plug pinout by continuity before mating.
4. **Shield:** continuity from the external cable foil/drain to the module shield clamp; open
   circuit from the shield to each signal pin and to the camera body or cradle.
5. **Pull/wiggle:** gently pull and flex the camera cable and the external cable. The plug latch and
   the keystone strain relief must hold; the link must not drop.
6. **PoE:** confirm 802.3af power (Mode A; Mode B if available).
7. Record the pinout, link speed, shield continuity and module/plug mass.

## 3. Stage 2 — Full-depth endurance

**Goal:** prove the housing at the rated depth and duration.

1. Put the complete assembly in the pool at 5.25 m depth.
2. The complete system sinks (about −1.05 kg net lift). No external weight is needed. Use the
   recovery lanyard to hold it at the station and to recover it.
3. Leave it for 12 … 14 h. That is longer than one match day.
4. Take it out. Open the housing. Check for water, and check the paper towel or the desiccant.
5. **Pass:** no water inside, no fog on the window inner face.
6. Repeat with the housing in all three station positions if the cable length allows.

Do this test before the first real game. Repeat once per season.

## 4. Stage 3 — Thermal and optical burn-in

**Goal:** prove the thermal margin and the image quality.

1. Put the complete housing in 28 °C water. Connect PoE. Stream the main stream.
2. Run for 6 h. The link must stay at 100 Mbit with no stream errors.
3. Read the camera core temperature in the web interface. **Pass:** below +55 °C.
4. Check the window inner face. **Pass:** no fog, no condensation.
5. Check the image: no flare, no IR glow, sharp from 1 m to 12 m at the hyperfocal setting.
6. Check the field of view: about 76° horizontal, no vignetting at the corners.

## 5. Suction lifter hold test on the real tiles

**Goal:** prove the wall attachment for the full deployment time, including a grout line under a pad.

1. Clean the tile area. Use a soft pad and water. No algae film.
2. Attach the lifter with one pad deliberately across a grout line. Set both levers.
3. Hang the complete assembly on the lifter for the full 12 h deployment time.
4. Look for pad creep: a mark on the wall, a gap at the pad edge.
5. **Pull-off test:** pull the housing by hand with about 100 N at the ball. The pads must hold.
6. **Shear test:** push the housing sideways with about 50 N. The pads must hold.
7. **Single-pad test:** release one lever. The remaining pad must hold the assembly for at least
   10 min. If the second pad releases, the housing sinks — keep the recovery lanyard rigged during
   this test.
8. **Release test:** at 5 m depth, a snorkelling operator releases both levers with one hand. The
   housing must come free.
9. **Pass:** the pads hold for the deployment time, survive the pull and shear tests, and release
   with one hand.
10. If a pad over a grout line fails, move both pads to full-tile positions. Record the result.

If both pads release in service, the complete system **sinks** (about −1.05 kg). The recovery lanyard
is therefore part of the design. It must be attached before the housing goes in the water. Do not
rely on flotation.

## 6. Maintenance and wear parts

| Item | Interval | Action |
|---|---|---|
| Gasket | every opening: inspect; replace at 12 months or 50 cycles | clean, check for cuts; replace |
| Window bolts | every opening | 8 N·m crosswise; check the torque stripes |
| Brass gland | every deployment: check the dome nut; replace at 12 months | hand-tight; replace as a wear part |
| Gland O-ring | every opening | thin silicone film; replace if flat or cut |
| Suction pads | every deployment: inspect; replace when hard, cracked or slow | EPDM or silicone pads; keep two spare sets |
| PMMA window | every deployment | water and soft cloth only; no alcohol, acetone, ammonia |
| Silica gel | every opening | regenerate at 110 … 120 °C for 1.5 h, or replace (cheap) |
| Cradle pins | every opening | check for wear; the pins must engage 4 mm |
| Keystone + RJ45 plug | every opening | inspect the latch, shield clamp and strain relief; replace the plug if the latch is weak; re-terminate if the link is unstable |
| Camera pigtail DC branch | every opening | check the heat-shrink seal; re-seal if damaged |
| Torque stripes | after each closure | mark the bolt heads and the gland nut |

The suction pads and the gasket are wear parts. Keep one spare gasket and two spare pad sets per
camera.

## 7. Field operation

### 7.1 Before the game

1. Check the torque stripes on the window bolts and the gland.
2. Run the vacuum decay test (stage 1.5).
3. Check the desiccant (dry, soft).
4. Check the camera image, the IR-off setting and the 100 Mbit link. Check that the keystone and plug
   are clear of the desiccant, the 270° leg and the bore; the plug latch is engaged; the shield
   clamp is closed.
5. Check that the pins engage and the camera face is 2 … 3 mm behind the window.
6. Check the cable slack loop, the P-clip, the keystone strain relief and the plug latch.
7. Check the pads: no cracks, clean face.
8. **Attach the recovery lanyard** to the housing and to the pool side.

### 7.2 Underwater mounting

1. Clean the tile area with a gloved hand or a soft pad.
2. Set both pad levers. Pull each pad by hand.
3. Attach the housing and the recovery lanyard. Point the camera. Tighten the ball clamps.
4. Check the cable route and the floating keystone/plug. No sharp bend at the gland.
5. Give a hand signal to the surface when the camera is live.

### 7.3 After the game

1. Retrieve the housing. Release the levers with one hand.
2. Dry the outside. Open the window only if service is needed.
3. Rinse the housing and the pads with fresh water.
4. Check for water inside, fog, or a loose cable or connector.
5. Store the housing with the window closed and the desiccant removed (or regenerated).

## 8. Record sheet

Keep one sheet per camera. Record: date, stage results, leak found/fixed, pad result, gasket and
gland replacement dates, desiccant date, termination pinout, link speed and shield continuity.
