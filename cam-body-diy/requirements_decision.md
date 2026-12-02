# DIY Underwater Camera Body: Architecture & Requirements Decision Record

This document records the first-principles analysis (challenging initial assumptions via Elon Musk's 5-step engineering algorithm), exact mathematical derivations, and technical justifications for the camera body design choices.

---

## 1. Optical Design & Field of View (FOV) Analysis

### 1.1 The Playing Field & Geometry
* **Pool Dimensions & Depth:** 12.5 m × 12.5 m square pool; depth up to 5.25 m.
* **Playing Axes & Goals:** Goals are located at Left and Right end walls along the bottom of the pool (long axis).
* **Camera Layout:** 3 cameras distributed along the side wall ($y = 0$, parallel to the long axis):
  - **Goal Left Camera:** Stationed in the left sector, oriented toward the Left goal basket and defensive perimeter on the pool bottom.
  - **Center Camera:** Stationed at the midfield short axis ($x \approx 6.25\text{ m}$), pointing straight across the pool (along the short axis, perpendicular to the long axis) to frame center-court play and transitions.
  - **Goal Right Camera:** Stationed in the right sector, oriented toward the Right goal basket and defensive perimeter on the pool bottom.
* **Camera Distance to Main Action (Basket / Center):** $D \approx 6.25\text{–}6.5\text{ m}$ (from side wall to center line/basket).
* **Max Target Distance (Opposite Field Corner):** $D \approx 12.5\text{–}14\text{ m}$
* **Base Camera Lens:** Dahua IPC-HDW5842TM-ASE-S3 with 2.8 mm focal length (in-air Horizontal Field of View: $\text{HFOV}_{air} \approx 107^\circ$).

### 1.2 Flat Port Refraction: Exact Derivation via Snell's Law
When light passes from water ($n_{water} \approx 1.333$) into the camera housing ($n_{air} \approx 1.0$), the light rays bend away from the normal, narrowing the field of view:
* Half-angle in air: $\theta_{air} = 107^\circ / 2 = 53.5^\circ$
* Snell's Law: $n_{water} \cdot \sin(\theta_{water}) = n_{air} \cdot \sin(\theta_{air})$
* $\sin(\theta_{water}) = \frac{\sin(53.5^\circ)}{1.333} = \frac{0.80386}{1.333} \approx 0.60304$
* Half-angle in water: $\theta_{water} = \arcsin(0.60304) \approx 37.09^\circ$
* **Underwater Horizontal Field of View:** 
  $$\text{HFOV}_{water} = 2 \cdot \theta_{water} \approx 2 \cdot 37.09^\circ \approx \mathbf{74.2^\circ} \approx \mathbf{74^\circ}$$

### 1.3 Visible Width Comparison: $W = 2 \cdot D \cdot \tan\left(\frac{\text{HFOV}}{2}\right)$

| Distance to Action | Flat Port (74.2° HFOV) | Dome Port (107° HFOV) | Analysis |
| :--- | :--- | :--- | :--- |
| **At $D = 3.0\text{ m}$** (Close play near pool wall) | **4.5 m** visible width | **8.1 m** visible width | Flat port provides clear framing of immediate play without extreme fisheye distortion. |
| **At $D = 6.5\text{ m}$** (Basket / center action) | **9.8 m** visible width | **17.5 m** visible width | Dome port at 17.5 m is wider than the entire 12 m field! Resolution would be wasted on empty pool walls. Flat port (9.8 m) provides ideal goal area framing with generous overlap between the 3 cameras. |
| **At $D = 12.0\text{ m}$** (Far opposite corner) | **18.1 m** visible width | **32.4 m** visible width | Flat port easily covers full background field width with significantly higher pixel density on players. |

### 1.4 Decision: Flat 8 mm PMMA Port
* **Optical Advantage:** Eliminates the virtual curved image problem of dome ports, keeping the Dahua fixed-focus lens razor-sharp from 1 m to $\infty$.
* **Impact Robustness:** Swimmers, balls, or goal clashes can strike the housing. Window thickness is specified as **$\ge 8\text{ mm}$ cast PMMA (acrylic)** to ensure high mechanical impact resistance.

---

## 2. Pipe Sourcing, Dimensions & Tolerances

### 2.1 Metric PVC-U Standards ($d_a = 140\text{ mm}$) and the Front-Access Architecture
In European PVC-U pressure pipe standards (DIN EN ISO 1452), pipes are cataloged by their **Outer Diameter ($d_a$)**, not nominal bore (DN):
* **Target Camera Dimensions:** Dahua IPC-HDW5842TM-ASE-S3 in its intact turret shell has an outer diameter of **$\Phi 121.9\text{ mm}$**.
* **$d_a = 140\text{ mm}$ Pipe (PN10 / SDR 21):** Wall thickness $5.4\text{ mm}$ $\rightarrow$ **inner diameter $d_i \approx 129.2\text{ mm}$**.
  * *Clearance:* $129.2\text{ mm} - 121.9\text{ mm} = 7.3\text{ mm}$ total clearance (~$3.65\text{ mm}$ annular space around the body for the 3D-printed alignment cradle).
  * *Availability:* Standard catalog item from German industrial piping distributors (e.g., MCM Systeme Art. 03092361).

### 2.2 Decision: Front-Access Architecture (Single Opening, 100% Standard Catalog Parts)
Challenging initial assumptions using first-principles engineering:
1. **The Flawed Assumption:** "The housing needs both a front window and a separate rear opening for servicing."
   - *First-principles reality:* A cylindrical tube is symmetrical. Anything inserted from the rear can be inserted from the front. Adding a second re-openable opening doubles the sealing perimeter, doubles dynamic O-ring failure risk under 0.55 bar hydrostatic pressure, and adds massive weight.
2. **Sourcing Constraints for Re-Openable Closures at 140 mm:**
   - Standard threaded screw caps do not exist for $d_a > 110\text{ mm}$ in DIN catalogs.
   - A re-openable rear closure requires either custom laser-cut/machined plates (violating the standard parts requirement) or a massive industrial blind flange ($250\text{ mm}$ OD, 8× M16 bolts, > 2 kg dry weight).
3. **The Front-Access Solution:**
   - **Front Optical Viewport Doubles as the Service Opening:**
     - A standard **PVC-Bundbuchse 140 mm** (MCM 0110908) is solvent-welded to the front of the 140 mm pipe.
     - A standard **PVC-Flansch lose DN 125** (Losflansch, MCM 0110928) clamps an off-the-shelf **8 mm cast PMMA disc** against a standard **EPDM Flanschdichtung DN 125** (MCM 0110935) using 8× standard M16 V4A bolts.
     - The DN 125 flange inner opening is 140 mm, providing complete, unobstructed optical clearance (zero vignetting for the 74° lens).
   - **Solid Permanent Rear Cap:**
     - The rear of the pipe is permanently closed with a standard **PVC-Klebekappe 140 mm** (MCM 0110923) solvent-welded with Tangit PVC cement.
     - The cap is drilled once with a 16 mm hole for the standard industrial IP68 M16 cable gland.
     - *Advantage:* Zero rear dynamic seals, zero maintenance, zero leaks, compact diameter (~152 mm OD), and lightweight.
   - **Camera Insertion & Servicing:**
     - The Dahua camera, 3D-printed retention cradle, wiring service loop, and desiccant pouch slide smoothly in and out through the 129.2 mm front opening when the front flange is unbolted.

### 2.3 Headroom & Clearances
* The housing pipe length is nominally targeted at **~17–19 cm** to accommodate:
  * Camera turret body (~9.9 cm)
  * Lens-to-window spacing (~2–3 mm)
  * Cable bend radius and internal RJ45 connector
  * Internal silica gel desiccant pouch (10–20 g) and 3D alignment cradle

---

## 3. Mass & Buoyancy Analysis

### 3.1 Mass & Lift Breakdown (Front-Access Architecture, $d_a = 140\text{ mm}$, Length $\approx 18\text{ cm}$)
*First-principles note on displacement:* Pool water only experiences the exterior submerged volume of the housing, flanges, and mounting assembly.

| Component | Dry Weight (Down) | Displaced Water / Lift (Up) | Net Force in Pool |
| :--- | :--- | :--- | :--- |
| **PVC-U Pipe Body ($d_a = 140\text{ mm}$, $L \approx 18\text{ cm}$)** | ~310 g | ~2,770 g (cylinder displacement) | +2,460 g (floats) |
| **Rear Cap (PVC-Klebekappe 140 mm)** | ~250 g | ~400 g (exterior cap volume) | +150 g (floats) |
| **Front Collar & Flange (Bundbuchse + Losflansch DN 125)** | ~800 g | ~650 g (exterior flange volume) | -150 g (sinks) |
| **Front Viewport (8 mm PMMA disc + EPDM gasket)** | ~450 g | ~400 g (displacement) | -50 g (sinks) |
| **Front Flange Fasteners (8× M16 V4A short bolts + nuts)** | ~750 g | ~95 g (metal displacement) | -655 g (sinks) |
| **Dahua Camera (inside sealed air volume)** | ~500 g | 0 g (inside housing) | -500 g (sinks) |
| **Dual-pad Suction Lifter (Cast metal handle + rubber)** | **~850 g** | **~250 g** (exterior volume) | **-600 g (sinks)** |
| **Hardware (Ball mount, clamp, M16 brass gland, strain relief)** | ~350 g | ~50 g | -300 g (sinks) |
| **TOTAL** | **~4,260 g** | **~4,615 g** | **+355 g (Ideal positive lift within +200 g to +400 g)** |

*Physical Validation:* The front-access architecture displaces ~4.6 liters of water across the main pipe, front Losflansch collar, and rear cap, perfectly counteracting the ~4.26 kg total system dry weight to yield **+355 g net positive buoyancy** (gently floating to the surface if detached). Tuning pipe length by $\pm 1\text{ cm}$ shifts net buoyancy by $\approx \pm 154\text{ g}$.

### 3.2 Joint Torque & Lever Arm Analysis
The articulation joint sits directly between the heavy suction anchor (~850 g sinking force) and the buoyant cylinder (~1,200 g net upward lift):
* **Upward Force on Joint:** $\approx 12\text{ N}$.
* **The Lever Arm Risk:** If the joint is placed far back on the rear cap ($L \approx 12\text{ cm}$), the static upward torque is:
  $$\tau = F \times L \approx 12\text{ N} \times 0.12\text{ m} \approx 1.44\text{ N}\cdot\text{m}$$
* **Underwater Friction:** Submerged metal surfaces lose 30–50% friction. Photography tripod heads will creep upward over time.
* **Solution:**
  1. Use **standard 25 mm (1") scuba ball arm components** featuring rubber EPDM O-rings around the balls. These provide high wet friction under clamp tension.
  2. Locate the mounting point closer to the housing's longitudinal center of buoyancy/mass to minimize the pitch lever arm.

---

## 4. Condensation Management (Internal Fogging)

### 4.1 Physics
A PoE camera dissipates approximately **7–12 W** of electrical power as heat. Submerged in **26–28 °C pool water**, the front 8 mm PMMA window is continuously cooled by the water, becoming the lowest-temperature surface inside the housing. Any ambient air trapped during assembly with humidity $>60\%$ will hit dew point at the window, causing internal fogging that ruins the video feed.

### 4.2 Solution
* The housing MUST accommodate **10–20 g of rechargeable silica gel desiccant** in a breathable mesh pouch placed internally away from the optical path.
* Assembly should be carried out in a dry, air-conditioned room or sealed with pre-dried air.

---

## 5. Component & Material Selections

### 5.1 Cable Gland: Nickel-Plated Brass vs. Nylon
* Standard nylon (polyamide) cable glands suffer from **viscoelastic creep (cold-flow)** under continuous mechanical compression. Over multiple hours in 28 °C chlorinated water, nylon relaxes its grip on the cable jacket, increasing leak risk.
* **Decision:** MUST / SHOULD use **nickel-plated brass (or V4A stainless steel) IP68 cable glands** (M16, clamping range 5–10 mm, rated $\ge 5\text{ bar}$). Brass does not cold-flow and maintains constant clamp tension.

### 5.2 Fixture Attachment
* Direct-drilled 8.5 mm hole through the center of the suction lifter handle, bolted with M8 V4A stainless steel bolt and nylon locknut directly to the 25 mm ball base.

### 5.3 Cable Entry, Strain Relief & Termination Topology
* **Gland Mounting:** The M16 nickel-plated brass cable gland is mounted directly into the center of the rear permanent PVC-Klebekappe with an EPDM sealing ring.
* **External Strain Relief:** An external strain-relief clamp or anchor is fitted to the cable before the gland to absorb any axial pulling forces from swimmers or line snags, ensuring mechanical tension is never transmitted to the waterproof seal.
* **Internal Termination:** The raw 6.2 mm S/FTP network cable passes through the gland into the housing interior, where an RJ45 male connector is crimped onto it.
* The male plug connects directly to the female RJ45 receptacle on the Dahua camera pigtail with a service loop.
* Internal length headroom (~17–19 cm total pipe length) provides the necessary clearance for the cable bend radius, pigtail service loop, desiccant pouch, and front-loading insertion/removal.

---

## 6. Testing & Quality Assurance

* **Pre-Deployment Check:** Before risking the expensive camera, the fully assembled housing (with cable gland and window sealed) SHOULD be tested empty.
* **Practical Immersion Test:** Place a dry paper towel / tissue inside the empty housing, weigh it down, and submerge it in water (or pool depth) for several hours. If the paper towel remains completely dry, the O-ring seals and gland compression are proven leak-tight.
* An optional vacuum-decay check can be performed if a hand vacuum pump is available.
