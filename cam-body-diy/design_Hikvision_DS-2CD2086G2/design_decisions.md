# Design Decisions — Hikvision DS-2CD2086G2-IU/C Underwater Housing

*Record of the engineering choices made for this design. This document builds on
[`../requirements/requirements_decision.md`](../requirements/requirements_decision.md) and does not repeat it.
It also builds on the stopped Dahua rev. B design in
[`../design_Dahua_IPC-HDW5842/`](../design_Dahua_IPC-HDW5842/), which is the technical reference where stated.*

*Status: draft for review. Items marked ⚠ are unresolved until measured or verified (see §12).*

---

## D1 — Architecture: single front opening stays

**Decision.** One pressure opening only. The front viewport is also the service opening: a glued
socket flange carries a full-face gasket and a flat PMMA window, clamped by 8 bolts. The rear is a
solvent-welded cap with one cable gland.

**Why.** The requirements baseline already selected this architecture. Every re-openable closure is a
leak path. The window must exist for optics. Therefore the window flange is the only re-openable
joint. The alternative (a rear screw cap plus a fixed front window) adds a second seal for no gain.

**Consequence.** The camera and cradle enter and leave through the Ø 101.6 mm flange bore. All parts
behind the window must pass this bore or stay inside the pipe. The new cradle clears the bore by
1.1 mm (cage Ø 99.6 mm, see D5).

## D2 — Hull size: d110, not d140

**Decision.** PVC-U pressure pipe d110, wall 4.2 mm (PVC-Welt AR0110.P10, SDR 26). Same nominal series as the
Dahua d140 × 5.4 mm pipe.

**Why.** The Hikvision bullet barrel is Ø 68.0 mm (Ø 70.0 mm at mid-length). The d140 bore
(Ø 127.6 … 129.6 mm) would leave 57 mm of annular clearance, about 1.6 L of extra air, and a 1.7 kg
flange. The d110 bore (Ø 101.6 mm, published band 100.2 … 101.6 mm) leaves 16 mm of clearance. It fits the
cradle and the service loop with margin.

**Consequence — buoyancy.** A smaller flange removes about 560 g of sinking mass, but the d110 pipe
lifts only 7.52 g per mm instead of 12.2 g per mm. A buoyancy-driven length would be ≈ 384 mm. The
final decision (D9) waives the positive-buoyancy requirement and fixes the length by packing at
**L = 204 mm**. That gives 112 mm of free bore behind the camera and a sinking housing (≈ −1.05 kg
with the original estimates; ⚠ re-weigh the PVC-Welt flange/cap).

**Consequence — sourcing.** All d110 catalogue numbers are new. The pipe, flange, cap, clamp and
adhesive now come from PVC-Welt/HTC; the gasket remains from diconfa. The flange and pipe data were
checked against the supplier pages; the flange web bore and the cap base are still ⚠ measure items.

## D3 — Front closure and bolt set

**Decision.** DN100 flange face, EN 1514-1 Form FF full-face EPDM gasket (Ø 220 × Ø 120 × 3 mm,
compressed to 2.5 mm), cast PMMA window Ø 220 × 8 mm, 8 × M10 × 60 A4-70 bolts at 8 N·m (range
6 … 10 N·m, three crosswise passes).

**Why.** The full-face gasket is backed by the whole flange face. It cannot extrude. A flat gasket
must be compressed to roughly 30 % of its thickness; EN 1514-1 gives that with hand tools. The joint
is self-energising: external pressure pushes the window onto the gasket.

**Why M10 and not M16.** The DN100 PN10 standard bolt set is 8 × M16. At 0.55 bar design pressure
the gasket only needs about 1.3 MPa seating stress over 24 670 mm² of net gasket area, that is
31 kN in total, 3.9 kN per bolt. M10 achieves this with 69 MPa bolt stress. M16 would add about
1.5 kg of sinking stainless steel and about 15 times the needed preload, with a risk of crushing the
PMMA. The same reasoning was used and reviewed in the Dahua design.

**Window thickness.** The unsupported span is the flange web bore, Ø 101.6 mm. At 0.55 bar the PMMA
sees about 2.8 MPa bending stress and 0.15 mm deflection. With the gasket inner diameter as the
conservative span (Ø 120 mm) the values are 3.9 MPa and 0.35 mm. Long-term allowable for cast PMMA in
water is 7 … 10 MPa. 8 mm is kept because the impact requirement (swimmer and ball contact) sets the
thickness, not the pressure. 6 mm would be marginal for impact.

**Torque rule.** Never use the PVC flange catalogue torque (30 N·m for DN100). That value is for a
steel-on-steel joint. 8 N·m is the working value. Above 10 N·m the PMMA can craze at the bolt holes.

## D4 — Fastener stack

| Layer (from outside) | Thickness |
|---|---|
| Washer DIN 9021 10.5 × 30 × 2.5 | 2.5 mm |
| NBR protection washer 30 × 10.5 × 2.5, under the A4 washer (protection only) | 2.5 mm |
| PMMA window | 8.0 mm |
| Gasket, free thickness (worst case) | 3.0 mm |
| Flange plate (PVC-Welt) | 22.0 mm |
| Washer DIN 9021 | 2.5 mm |
| Nut DIN 985 M10, self-locking | 10.0 mm |
| **Total stack** | **50.5 mm** |
| Bolt DIN 933 M10 × 60 | 60 mm → 9.5 mm beyond the nut face, ≥ 6 full threads |

The assert() in `model/housing_params.scad` checks this stack against the bolt length.

The NBR protection washer is accepted as a protection-only part. NBR can swell/age in chlorinated
water; inspect and replace it at service. It is not the pressure seal.

## D5 — Camera retention: pins for rotation, a hard shoulder for the axial datum

**Decision.** The cradle has three **integral printed pins** that engage the camera's three rear
holes (Ø 6.5 mm, depth > 8 mm). The pins carry anti-rotation and radial location only. They carry no
axial load. The axial datum is a **printed hard shoulder** that bears on the camera's own Ø 68 → Ø 70
step, 22 mm behind the front face. The rear plate foam presses the camera forward onto this shoulder.

**Critical fact from the camera.** The three rear holes are **not threaded**. They give access to the
screws that hold the camera body together. Nothing may press on those screws. Therefore:

- Pin engagement is limited to 4.0 mm nominal, with a hard ceiling of 5.0 mm (assert-enforced).
- The true hole depth and the depth of the chassis screws must be probed on delivery (⚠). The design
  rule is `pin_engage ≤ screw_depth − 3 mm`.
- The camera face sits 2.2 mm behind the window inner face (requirement: 2 … 3 mm). The printed
  shoulder sets this distance; the foam absorbs the housing length tolerance (about ± 1 mm).
- A closed-cell EPDM foam disc on the rear plate gives the axial preload (about 30 … 80 N).

**Why no foam on the camera front face.** A foam ring that touches the front face must be smaller
than the camera diameter (Ø 68) to make contact. The lens has a 111° air FOV. The light cone outside
the camera grows by about 1.46 mm of radius per mm of distance. At the window plane, 2.2 mm in front
of the face, the cone can reach a radius of about 33 mm (Ø 66). A foam ring with an inner diameter
below 66 … 68 mm would cut the image corners. The design requirement is zero vignetting. Therefore
there is no part in front of the camera face except the window itself. The shoulder stop sits 22 mm
behind the face, fully hidden behind the opaque Ø 68 front cap, so it cannot reach the light cone.
The ⚠ glass diameter must be measured to confirm the cone estimate; the shoulder design does not
depend on it.

**Why printed pins and not dowel pins.** The pins carry only the anti-rotation torque from the
camera's own inertia under turbulence. That load is below 0.5 N·m. A printed Ø 6.2 mm PETG pin in a
Ø 6.5 mm hole is strong enough. Integral pins remove a part, a press-fit step and a BOM item. This
follows the "best part is no part" rule.

**Why pins and not friction only.** A friction-only sleeve cannot guarantee that the horizon stays
level when the ball joint is loosened for repositioning. Three pins give a positive angular register.
The operator points the camera once; the pins keep the horizon.

**Consequence — assembly.** The camera slides in from the front. The chamfered pin tips let the
operator rotate the camera onto the pins. Removal is the reverse. No tool touches the camera holes.
The plate foam disc has three Ø 6.8 mm holes for the pins.

## D6 — Cable gland: nickel-plated brass, not nylon

**Decision.** Nickel-plated brass M16 × 1.5 IP68 gland, clamping range 4 … 8 mm, elastomer insert,
sealing O-ring on the flat outer face of the cap. It screws into a hand-tapped M16 × 1.5 hole in the
cap base. Torque 4 … 6 N·m, never more than 8 N·m into PVC.

**This reverses the Dahua rev. B decision.** Rev. B chose nylon (PA) because a nylon gland offers a
4 … 8 mm clamping range for the Ø 6.2 mm cable. The Hikvision requirement set bans materials that
creep under viscoelastic cold flow, because a creeping seal loses preload over 12 h deployments.
Nylon is such a material. The earlier requirements decision already preferred nickel-plated brass or
V4A. The brass version is available with the same 4 … 8 mm range, so the clamping argument for nylon
no longer applies.

**Cold-flow and corrosion control.**

- Brass in chlorinated water can dezincify. Nickel plating blocks the surface reaction. Choose a
  DZR (dezincification-resistant) grade if the supplier offers it.
- Replace the gland every 12 months as a wear part.
- Flush the housing with fresh water after each pool day.

**Fallback.** If no brass gland with a true 4 … 8 mm range is available, use a brass 5 … 10 mm gland
and compress the cable at the top of its range. PA66-GF30 is the last resort and then needs the
creep inspection step in the QA protocol.

## D7 — External strain relief

**Decision.** The cable leaves the gland rearwards and is anchored by a rubber-lined A4 P-clip on
the **lifter bar** (the wall-fixed part), with a 60 … 80 mm slack loop between the gland and the
clip. After the clip it runs down the wall.

**Why.** The wall sits 122.5 mm behind the cap (D8). The cable cannot run forward past the cap. The
natural route is out through the gap and down the wall. The P-clip on the fixed lifter takes an axial
pull before it reaches the gland. The slack loop absorbs pan and tilt of the housing relative to the
lifter. The gland carries sealing only.

**Consequence.** The strain-relief anchor does not move with the housing; the loop must be checked
after changing the camera angle (QA field checklist).

## D8 — Wall attachment and articulation

**Decision.** The **wall is behind the housing, perpendicular to the optical axis**: the camera
looks away from the wall into the pool and its cap faces the wall. Off-the-shelf dual-pad suction
lifter (2 × Ø 118 mm pads side by side, lever actuation, aluminium body) on the tiled wall. The pads
sit on the wall face; the aluminium bar stands 20 mm off it, with a bridge extending forward to a
1" scuba base ball. A **150 mm** 1" double-ball clamp arm runs rearward along the axis, beside the
housing, to the 1" ball on a V4A rubber-lined pipe clamp at the rear exposed pipe. The clamp sits
15 mm from the cap edge, at the rearmost point of the 54.5 mm exposed pipe.

**Why this geometry.** The cameras must look across the pool, not along the wall. With the wall
behind, the cap-to-wall clearance is 122.5 mm. That is enough for the cable route (D7) and for the
± 45° articulation: the furthest housing point is about 180 mm from the ball, and the wall is
210 mm behind the ball, so the housing clears the wall through the full sweep. A 90 mm arm would
leave only 56 mm and block the rearward pan. The lifter mass and volume are part of the recorded
buoyancy balance.

**Why this lifter.** It is the off-the-shelf tool that meets the requirement: two large pads, lever
actuation that works with one hand under water, aluminium body, non-destructive on smooth tiles. A
single pad is not enough: the pull-off load is small, but the pitch moment about a single pad would
peel it.

**Holding-force verification.** Pad area is π/4 × 118² ≈ 109 cm² each, 219 cm² total. A good pad on a
smooth tile holds at about 0.2 bar residual vacuum, that is about 2 N/cm², or 219 N per pad, 438 N
for the pair. The complete system weighs 4.24 kg in air and sinks with about 10 N of net downward
force; the constant pull-off is therefore about 10 N. Turbulence adds maybe 20 … 50 N; a swimmer contact adds a short
100 … 200 N. Even one pad alone covers these loads. The QA protocol therefore tests single-pad
failure and a slow-leak hold over the full 12 h deployment (grout line under one pad).

**Grout lines.** A grout groove under a pad is a leak path that can hold the pad slightly off the
tile. The operator must place each pad on a flat tile area where possible. The close-up diagram shows
a pad deliberately over a grout line, and the QA protocol tests that case. The result may be a lower
hold time; the design requirement is that the assembly does not fall during 12 h.

**Pad material.** EPDM or silicone pads. NBR pads swell in chlorinated water over time. Pads are wear
parts; order two spare sets.

**Ball joint stiffness.** The housing is nose-heavy (see mechanical_design.md §5.6). The 1" clamp
must hold about 1.2 N·m at the housing ball and about 2 N·m at the base ball. This is inside the
normal range for 1" scuba clamps, but it is an open ✔ item: measure the clamp holding torque on the
real part (target ≥ 3 N·m) before deployment.

## D9 — Hull length: fixed by packing; negative buoyancy accepted

**Decision.** The hull length is **fixed by packing, not by buoyancy**: L = 204 mm. The original
+200 … +400 g net-lift requirement is **waived**. The complete assembly has a net lift of
**≈ −1.05 kg** (⚠ re-weigh the PVC-Welt flange/cap) and sinks.

**Why this length.** The camera needs a service space behind the cable stub. The camera specification
requires at least 50 mm. The real back wall is the cap inner bottom, so the free depth is
L − 92 mm with the PVC-Welt flange/cap. L = 204 mm gives 112 mm (2.2 × the minimum) and keeps the
clamp on the exposed pipe (54.5 mm). The lower bound would be ≈190 mm (40 mm clamp seat); 204 mm
keeps margin for the termination stack and a clean cable loop.

**Requirement deviation — recorded.** `requirements/requirements_decision.md` and
`requirements.md` ask for positive buoyancy so that a detached housing floats up. This design does
not do that. It is a conscious product decision: the user accepts a sinking housing in exchange for
a hull that is 180 mm shorter (overall ≈ 254 mm instead of ≈ 441 mm). A sinking housing at 5.25 m is
recoverable by a diver.

**Consequence — recovery lanyard is mandatory.** Every deployment uses a line from the housing to the
pool side. If a suction pad fails, the housing sinks but the line recovers it. The QA protocol and
the field checklist include the lanyard.

**Consequence — mount loads.** The constant pull-off at the pads changes direction (downward 10.3 N
instead of upward 3 N). The pad capacity (≈ 438 N) covers it with about 40 × margin. The net static
moment at the housing ball is ≈ 0.9 N·m, similar to the buoyant variant.

**Key constant (recorded).** Each millimetre of d110 × 4.2 pipe adds 8.107 cm³ of enclosed air,
1.982 g of wall mass and 1.396 cm³ of wall displacement. Net lift per mm = +7.52 g. Complete-system
net lift = 7.52 × L − 2588 g = **−1 054 g** at L = 204 mm. The formal table is in
`mechanical_design.md` §5.

**Rejected alternative.** A foam collar or ballast rings could restore positive lift at L = 204 mm.
This was rejected: it adds parts and a failure mode, and the user does not need the housing to float.

## D10 — Thermal management and condensation

**Decision.** Disable the IR illuminator in the camera web interface. Dissipate heat through the
aluminium camera body, the air, the PVC-U wall, and the window. Put a 10 g silica gel pouch in the
cavity, tied to the cradle rear plate.

**Why.** Power is 7.2 W maximum (PoE). The water is 26 … 28 °C. Conduction through about 0.14 m² of
wall, window and flange holds the internal air at about 38 … 44 °C, which is more than 16 K below
the +60 °C camera limit. The estimate is confirmed by the thermal burn-in test (QA stage 3).

**Condensation.** The internal air is about 1.3 L at 25 °C and 45 % RH, which holds about 12 mg of
water vapour. 10 g of silica gel holds about 1 … 2 g at that humidity. The margin is more than
100 times. Assemble in dry air (dry day, sealed room, no wet parts) and close the housing immediately
after the desiccant is inserted. IR disabled also prevents internal stray light between the camera
and the window.

**No fan, no heater.** The thermal margin does not justify them. They would add a power path and a
failure point.

## D11 — Printed parts: material and settings

**Decision.** PETG in this design's baseline for the camera cradle. ASA and PA12 (SLS) are accepted
alternatives. 0.2 mm layers, 4 perimeters, 30 % gyroid infill, 100 % infill at the pins and their
bosses.

**Why PETG.** PETG resists chlorinated pool water for years. It has good layer bonding and low
moisture uptake compared with PA. It is widely available from print services. ASA has better UV
resistance but the part never sees sunlight. PA12 SLS gives the best isotropy and needs no
supports; it is the choice for the 212 mm cage when an FDM printer cannot hold the tolerance.

**Print orientation.** Print the cage lying on one rail side, pins vertical if possible, so the pin
layers are perpendicular to the pin axis. The 3.5 mm legs need supports at this length, or SLS.

**No printed pressure parts.** No printed part touches the pressure boundary. The cradle is fully
inside the pipe.

## D12 — In-housing termination: DIGITUS keystone + RJ45 plug

**Decision.** The external S/FTP cable passes through the gland and is punched down to a
**DIGITUS Cat 6A shielded, tool-free keystone module** inside the rear cap. The factory camera
pigtail connector is cut off and a **standard 8P8C RJ45 plug** is crimped onto the camera cable
(T568B, all eight wires). The plug mates with the keystone's front jack. The keystone and plug
float inline behind the camera stub; there is no holder and no cable tie on the connector. The
external cable's foil/drain is bonded to the module's shield/strain-relief clamp; shielding ends at
the keystone because the camera pigtail is unshielded.

**Why this method.** It replaces the permanent UY2 gel splices with a pluggable, re-terminable
connection, as requested in the originating review comment (the cable splices formed a permanent
connection). The camera can be unplugged for service without cutting or re-splicing conductors. A
keystone jack plus one plug has one fewer coupling than a coupler plus two plugs, and the tool-free
module (no punch-down tool) keeps the field tool list to a crimper. The camera is natively 10/100
Mbit, so 100BASE-TX is enough for the 8 MP stream (encoder maximum 16 Mbit/s). All four pairs are
kept for PoE Mode A/B.

**Why it fits.** The free bore behind the stub is 112 mm. The nominal stack is 61 mm (camera cable
run 20 + exposed plug body 11 + keystone 30), leaving 51 mm of axial spare and an external cable run
of 51 mm. The plug cross-section is 11.7 × 8.6 mm (diagonal 14.5), so it passes the Ø 22 cradle-plate
hole during service; the keystone cross-section is 14.5 × 19.5 mm (diagonal 24.3), so it stays
behind the plate. The keystone clears the cradle legs by about 34 mm; the desiccant is the closest
item and must be kept out of the floating stack's sag path.

**Ordering constraint.** The external cable must pass through the gland first. The keystone is
punched down only afterwards, at the front opening; it cannot pass through the gland or the Ø 22
plate hole. The gland dome nut and elastomer insert are slid onto the cable before the punch-down
and fitted after the camera/cradle unit is inserted.

**Shielding.** The external cable foil/drain is bonded to the module shield clamp. Do not bond the
shield to the camera body or the cradle. The switch-end plug must be shielded and grounded.

**Requirement deviation — connector sex.** `requirements/requirements_decision.md` §5.3 describes a
male RJ45 plug crimped to the external cable, mating with the camera pigtail's female socket (the
Dahua topology). This design reverses the sex: the female keystone terminates the external cable and
the male plug is on the camera. The keystone cannot pass the gland, and the camera cable is the
easier end to field-crimp. The electrical topology and pinout are unchanged.

## D13 — Rejected alternatives and open items

| Alternative | Why rejected |
|---|---|
| d140 hull (Dahua parts) | 1.6 L extra air, 1.7 kg flange, oversized for a Ø 70 bullet |
| Dome port | Distorts the image, needs a bespoke shell, higher impact exposure |
| Threaded front cap | Diameter > 110 mm has no affordable standard thread; epoxied threads creep |
| Rear screw cap plus fixed front window | Second seal, no benefit |
| Nylon cable gland | Cold-flow creep; banned by the requirement set (see D6) |
| 4 × Scotchlok UY2 gel splice | Permanent connection, not serviceable; replaced by the keystone + plug (D12) |
| RJ45 coupler + two plugs | One more coupling and one more plug than a keystone jack + one plug; the keystone is simpler and tool-free (D12) |
| Stainless 8 × M16 bolt set | About 1.5 kg sinking mass, about 15 × the needed preload (see D3) |
| Separate metal dowel pins | More parts, press-fit step; printed integral pins carry the load (see D5) |
| Flange spacer ring | The full-face gasket already backs the whole window; no spacer needed |
| Foam collar / ballast to restore positive buoyancy at L = 204 | Adds parts and a failure mode; the user accepts a sinking housing (see D9) |
| Friction-only camera sleeve | Cannot hold the horizon reliably (see D5) |

**Open items (⚠) — resolve before purchase or first build**

1. Rear-hole pitch circle diameter, angular spacing, true depth and chassis-screw depth of the camera.
2. Axial position and length of the Ø 70.0 mid-band, and confirmation that Ø 70.0 is the global maximum.
3. Front glass diameter (confirms the light-cone estimate; the shoulder design does not depend on it).
4. Cap geometry: socket depth, base thickness (PVC-Welt AF0819 nominal ≈11 mm, must be ≥ 8), mass.
5. Flange hub diameter and web bore on the real part.
6. Suction lifter: exact product, pad material, mass and displacement (dunk-weigh), one-hand lever under water.
7. 1" ball clamp holding torque (target ≥ 3 N·m).
8. Camera pigtail before cutting: connector type and length, conductor count and gauge, jacket OD,
   colour code, DC branch, and cable length from the stub to the connector.
9. Keystone + plug: measure the DIGITUS face/snap-in/body dimensions and the plug dimensions;
   confirm the 112 mm stack fit, the Ø 22 plate-hole pass-through, the desiccant/leg clearance, the
   T568B link, PoE and the shield bond. Weigh the module + plug and update the mass row.
10. Confirm the camera runs on PoE with the DC branch cut and sealed.
11. Confirm the floating keystone/plug sag, bend radius and desiccant placement; relocate or shorten
    the pouch if it touches.
