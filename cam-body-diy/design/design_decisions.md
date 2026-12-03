# Engineering Design Decisions Record: DIY Underwater Camera Housing

This document records the concrete engineering design choices made during the mechanical design phase for the DIY underwater camera housing, building upon the baseline analysis established in [`requirements_decision.md`](../requirements/requirements_decision.md).

---

## 1. Structural Architecture: Single Front-Access vs. Alternatives

### 1.1 Structural Concept Evaluation
* **Evaluated Concepts:**
  1. *Dual-Opening Cylinder (Front Port + Rear Threaded/Flanged Cap):* Provides straight-through access, but doubles the sealing perimeters and failure modes under hydrostatic pressure (≥ 0.55 bar). In metric PVC-U standards ($d_a = 140\text{ mm}$), threaded caps do not exist, and dual flanges would add over 1.8 kg of unnecessary dry weight, drastically compromising buoyancy.
  2. *Rear-Access with Bonded/Glued Front Window:* Front window permanently glued to the pipe, camera inserted from the rear. Requires either a second massive flange at the rear or custom-machined closures. Moreover, any damage or scratch to the front acrylic window ruins the entire main pipe assembly.
  3. *Single Front-Access Flanged Architecture (Selected):* Front window doubles as the sole re-openable service opening. The rear is permanently sealed with a solvent-welded end cap.
* **Justification for Front-Access Architecture:**
  - **Single Point of Maintenance:** Only one high-pressure dynamic seal (the front flange gasket). Eliminates 50% of potential leak paths.
  - **Component Replacement:** Front cast PMMA window and EPDM flange gasket are fully independent wear parts; they can be inspected, unbolted, and swapped in minutes without damaging the structural pipe.
  - **100% Off-The-Shelf Availability:** Achieved entirely with standard DIN/metric industrial piping parts without bespoke machining.

---

## 2. Selection & Rationale for Metric Standards & Catalog Parts

### 2.1 Metric Pressure Pipe Sizing ($d_a = 140\text{ mm}$)
* **Outer Diameter:** Metric PVC-U pressure pipe according to DIN EN ISO 1452 with $d_a = 140\text{ mm}$ (PN10, SDR 21, wall thickness $s = 5.4\text{ mm}$).
* **Inner Diameter ($d_i$):** $140\text{ mm} - 2 \times 5.4\text{ mm} = 129.2\text{ mm}$.
* **Clearance Rationale:**
  - The Dahua IPC-HDW5842TM-ASE-S3 turret assembly has an outer envelope of $\Phi 121.9\text{ mm}$.
  - The radial clearance is $\frac{129.2 - 121.9}{2} \approx 3.65\text{ mm}$.
  - This radial gap provides the exact space needed for a thin-walled (2.5–3.0 mm) 3D-printed alignment cradle that slides smoothly into the pipe without binding or jamming while providing mechanical centering and shock cushioning.

### 2.2 Flange Assembly: PVC-U Bundbuchse & Losflansch DN 125
* **Front Pipe Collar:** PVC-U Bundbuchse (stub flange / flanged collar), $d_a = 140\text{ mm}$ (MCM Systeme Art. 0110908). Solvent-welded onto the front cut edge of the 140 mm pipe.
* **Backing Ring:** Loose backing flange (Losflansch) PVC-U DN 125, PN10 bolt circle (MCM Systeme Art. 0110928).
  - Pitch Circle Diameter (PCD): $\Phi 210\text{ mm}$ with 8× bolt holes for M16 hardware.
  - Inner clearance: $\Phi 140\text{ mm}$, fitting perfectly over the pipe body and bearing directly against the shoulder of the Bundbuchse.
* **Front Viewport:** $\Phi 250\text{ mm}$ OD flat disc cut from **8 mm cast PMMA (acrylic)**.
  - Outer diameter matches the Losflansch DN 125 outer diameter ($\Phi 250\text{ mm}$) exactly ($1:1$).
  - With PCD $\Phi 210\text{ mm}$ and 8× $\Phi 18\text{ mm}$ holes, the solid edge web margin is a robust **$11.0\text{ mm}$**, completely eliminating edge breakout and notch-crazing risks.
  - Clamped from the front using DIN 125A (ISO 7089) medium washers ($\Phi 30\text{ mm}$) and front EPDM buffer pads ($1.5\text{ mm}$), ensuring 100% flat bearing contact on the acrylic face with a safe **$5.0\text{ mm}$** outer edge margin.
  - **Planar Axial Backing Stack:** A 3D-printed $17.0\text{ mm}$ rigid spacer ring ([`flange_spacer_ring.scad`](flange_spacer_ring.scad)) bridges the axial collar step between the Losflansch and the rear face of the PMMA disc, cushioned by 8× rear EPDM buffer washers ($3.0\text{ mm}$). The rear buffer washers are flat-trimmed on their inner edge into a "D-profile" (flat chord along $R \approx 96.5\text{ mm}$) to eliminate radial overlap with the $\Phi 192\text{ mm}$ primary IBC gasket, providing continuous solid planar support across the entire bolt circle and ensuring pure axial compression with zero bending forces.
  - Clamped against the Bundbuchse collar via the primary EPDM gasket (OD $192\text{ mm}$), while the Losflansch DN 125 serves as the rear backing ring behind the Bundbuchse collar and spacer ring.

### 2.3 Rear Closure: PVC-Klebekappe 140 mm
* **End Cap:** Standard industrial PVC-U Klebekappe (cap socket) $d_a = 140\text{ mm}$ (PN10/16, MCM Systeme Art. 0110923).
* **Solvent Welding:** Permanently bonded to the rear of the pipe using Tangit PVC-U cement.
* **Hydrostatic Integrity:** Solvent welding fuses the cap and pipe into a monolithic polymer matrix, rated up to 10–16 bar, eliminating any risk of leakage or seal degradation over multi-year deployments.

---

## 3. Sealing Mechanisms & Fasteners

### 3.1 Front Face Seal: Flanschdichtung DN 125 EPDM
* **Gasket Type:** Standard full-face or ring flat flange gasket DN 125 (DIN EN 1514-1), inner diameter $d_i = 140\text{ mm}$, thickness $3\text{ mm}$.
* **Material:** EPDM (Ethylene Propylene Diene Monomer).
  - *Chlorine Resistance:* Outstanding resistance to chlorinated pool water, UV radiation, and ozone. Far superior to Nitrile (NBR), which hardens and micro-cracks over prolonged chlorine and chloramine contact.
  - *Hardness:* Shore A 65–70, providing optimal compliance under moderate bolt torques without excessive extrusion or creep.
* **Clamping:**
  - 8× M16 $\times$ 80 mm V4A (AISI 316 / 1.4401) stainless steel hexagonal bolts, with 16× DIN 125A V4A medium washers, 16× EPDM buffer washers (8× front $1.5\text{ mm}$, 8× rear $3.0\text{ mm}$), and 8× DIN 985 V4A nylon locknuts.
  - The 8-bolt pattern delivers uniform circumferential pressure, preventing PMMA cracking from localized stress concentrations while ensuring airtight compression across the 3 mm EPDM gasket.

### 3.2 Flange Tightening Torque Derivation & Mechanics ($12\text{–}15\text{ N}\cdot\text{m}$)
The tightening torque specification of **$12\text{–}15\text{ N}\cdot\text{m}$** is derived from first principles to satisfy two opposing physical constraints: establishing adequate gasket seating stress (lower bound) while preventing catastrophic brittle cracking or crazing of the cast acrylic window (upper bound).

#### 1. Lower Bound: Gasket Sealing Stress Requirement
* For an elastomeric flat ring gasket (EPDM, Shore A 65) sealing against smooth machined thermoplastic and cast PMMA surfaces:
  - According to German plastics piping guidelines (**DVS 2210-1** and DIN EN 1591-1), the minimum recommended gasket seating stress ($\sigma_{seat}$) to guarantee a hermetic seal against liquid head is **$2.5\text{–}3.5\text{ MPa}$** ($2.5\text{–}3.5\text{ N/mm}^2$).
  - At $5.25\text{ m}$ pool depth, the external hydrostatic water pressure is $P = 0.55\text{ bar} = 0.055\text{ MPa}$. A compressive gasket stress of $\approx 2.85\text{ MPa}$ provides a hydrostatic safety factor of **$> 50\times$**.

#### 2. Contact Surface Area & Required Clamping Force
* The primary DN 125 EPDM gasket is compressed between the Bundbuchse 140 mm collar face and the PMMA disc:
  - Inner Diameter ($d_i$): $140\text{ mm}$
  - Outer Collar Sealing Diameter ($d_o$): $188\text{ mm}$
  - Gasket Sealing Area ($A_{gasket}$):
    $$A_{gasket} = \frac{\pi}{4} \left(d_o^2 - d_i^2\right) = \frac{\pi}{4} \left(188^2 - 140^2\right) \approx 12,365\text{ mm}^2$$
* Total clamping force required across the gasket:
  $$F_{total} = A_{gasket} \times \sigma_{seat} \approx 12,365\text{ mm}^2 \times 2.85\text{ N/mm}^2 \approx \mathbf{35,240\text{ N}} \quad (\approx 35.2\text{ kN})$$
* Preload required per bolt (distributed across 8× M16 fasteners):
  $$F_{bolt} = \frac{F_{total}}{8} = \frac{35,240\text{ N}}{8} \approx \mathbf{4,405\text{ N}} \quad (\approx 4.4\text{ kN per bolt})$$

#### 3. Bolt Torque Equation ($T = K \cdot D \cdot F_{bolt}$)
* The mechanical torque formula for threaded fasteners is:
  $$T = K \cdot D \cdot F_{bolt}$$
  where:
  - $D = 0.016\text{ m}$ (nominal diameter of M16 bolt).
  - $F_{bolt} \approx 4,400\text{ N}$ (axial preload per bolt).
  - $K$ is the dimensionless **nut factor** (friction coefficient combining thread friction and bearing face friction). For clean, as-received V4A (AISI 316) stainless steel threads with a DIN 985 nylon-insert locknut and DIN 125A medium washers, standard engineering empirical values range between **$K = 0.18$ and $0.20$**.
* Calculating the required torque:
  - At $K = 0.18$: $T = 0.18 \times 0.016\text{ m} \times 4,400\text{ N} \approx \mathbf{12.7\text{ N}\cdot\text{m}}$
  - At $K = 0.20$: $T = 0.20 \times 0.016\text{ m} \times 4,400\text{ N} \approx \mathbf{14.1\text{ N}\cdot\text{m}}$
* This establishes the operational torque window of **$12\text{–}15\text{ N}\cdot\text{m}$** (nominally $14\text{ N}\cdot\text{m}$).

#### 4. Upper Bound: Acrylic (PMMA) Stress & Extrusion Limits
* **Avoidance of PMMA Crazing:** Cast acrylic (Plexiglas GS) is notch-sensitive and prone to stress crazing under sustained localized tension exceeding $\approx 10\text{–}15\text{ MPa}$.
  - Using DIN 125A washers ($\Phi 30\text{ mm}$ OD, ID $\Phi 17\text{ mm}$, contact area $A_{washer} \approx 480\text{ mm}^2$) cushioned by $1.5\text{ mm}$ EPDM buffer washers, the compressive bearing stress directly under the washer is:
    $$\sigma_{washer} = \frac{4,400\text{ N}}{480\text{ mm}^2} \approx 9.2\text{ MPa}$$
    Because this stress is purely compressive and cushioned uniformly by the EPDM buffer pad, it is well below the compressive yield limit of cast PMMA ($70\text{–}100\text{ MPa}$), ensuring safe, crack-free clamping without acrylic crazing.
  - In contrast, applying standard steel flange torques ($> 150\text{ N}\cdot\text{m}$) or typical PVC-to-PVC industrial torques ($25\text{–}35\text{ N}\cdot\text{m}$) would generate localized peak stresses $> 25\text{ MPa}$, causing immediate or time-delayed radial micro-cracks radiating from the bolt holes.
* **Avoidance of Elastomer Extrusion:** Torquing past $20\text{ N}\cdot\text{m}$ on a 3 mm unreinforced EPDM sheet causes viscoelastic lateral extrusion ("squishing"), reducing effective gasket thickness and causing rapid torque relaxation over time.

### 3.3 Cable Penetration: M16 IP68 Cable Gland
* **Gland Selection:** Industrial polyamide (Nylon PA66) cable gland M16 × 1.5, rated IP68 up to 5 bar (50 m hydrostatic head).
* **Material Rationale:** Polyamide 66 provides total chemical immunity to chlorinated pool water, eliminates galvanic corrosion risk, and is lightweight and cost-effective (~€1.80 vs €12.50 for brass). Because the external strain relief mechanism isolates the gland from axial mechanical tension, the gland only needs to sustain hydrostatic compression on the EPDM insert.
* **Sealing Insert:** Integrated chloroprene / NBR or EPDM compression ring clamping directly onto the $\Phi 6.2\text{ mm}$ S/FTP cable jacket.
* **Thread Sealing:** Mounted through an 16.5 mm hole drilled in the center of the rear Klebekappe, sealed against the cap face using a captive EPDM O-ring and tightened securely with a nylon locknut from the interior.

---

## 4. Mechanical Strain Relief & Buoyancy Torque Stabilization

### 4.1 External Strain Relief Design (Zero Penetrations in Pressure Vessel)
* **Risk:** Swimmer collisions, kicking feet, or accidental line snagging can impart strong axial pulls (up to 150–200 N) directly on the network cable. If transmitted to the cable gland, this can pull the cable jacket through the seal or stress internal wire terminations.
* **Anchor Mechanism (External Non-Penetrating Architecture):**
  - **Zero Pressure Boundary Holes:** To strictly comply with the mandate to minimize sealed openings, **NO holes are drilled into the rear cap** for strain relief. The single M16 cable gland remains the sole penetration in the entire housing.
  - **Integration with Housing Pipe Clamp:** The cable exits the rear gland and loops forward along the outside of the PVC pipe to the existing $\Phi 140\text{ mm}$ pipe mounting clamp.
  - **Fastening:** The cable is secured tightly to the mounting bracket ear / clamp body using 2× heavy-duty UV- and chlorine-resistant polyamide 12 / stainless steel cable ties (or an external P-clip bolted directly to the clamp bracket).
  - **Stress Relief Arc:** A gentle $60\text{–}80\text{ mm}$ service loop between the cable gland and the mounting clamp ensures that any tensile pulling force (from swimmer kicks, ball strikes, or cable snags) is absorbed directly by the rigid pipe clamp and suction mount, isolating the IP68 cable gland seal from all mechanical tension.

### 4.2 Wall Mount & Buoyancy Torque Counteraction
* **Suction Lifter Base:** Heavy-duty dual-pad aluminum/metal suction lifter (each pad $\Phi 115\text{–}120\text{ mm}$ with EPDM/nitrile rubber pads and quick-release toggle levers). Sinking dry weight (~850 g) provides immediate ballast and reliable underwater adherence to smooth pool tiles.
* **Articulation Joint:** 1-inch (25 mm) scuba ball joint system:
  - Base ball mounted to the center of the suction lifter handle via an M8 V4A countersunk / socket bolt.
  - Double-ball clamp arm (CNC aluminum, marine grade) with stainless steel spring and oversized T-handle knob.
  - Housing-side ball attached to a pipe bracket positioned near the longitudinal Center of Gravity (CoG) and Center of Buoyancy (CoB) of the housing (~80–90 mm from the front flange).
* **Holding Friction:** Standard 25 mm diving ball heads feature grooved rubber EPDM O-rings around each ball. Under submerged conditions (where bare metal-to-metal friction drops by ~40%), the compressed EPDM O-ring provides high static friction (> 3.5 N·m holding torque), easily holding set pointing against the ~0.25 N·m buoyant pitch moment and dynamic swimming turbulence.

---

## 5. Thermal Dissipation & Condensation Strategy

### 5.1 Thermal Sizing (PoE 7–12 W Heat Load)
* **Heat Dissipation:**
  - Dahua camera operates at 7–12 W continuous power dissipation.
  - Internal volume is ~2.3 liters of enclosed air.
  - The PVC-U pipe wall ($5.4\text{ mm}$, thermal conductivity $k \approx 0.16\text{ W/(m}\cdot\text{K)}$) and the 8 mm PMMA front face ($k \approx 0.19\text{ W/(m}\cdot\text{K)}$) are surrounded by 26–28 °C water with continuous external convective heat transfer.
  - Estimated external surface area is $A \approx 0.14\text{ m}^2$.
  - Thermal resistance through walls and boundary layers results in an internal air temperature rise of only $\Delta T \approx 10\text{–}15\text{ K}$ above water temperature.
  - Internal steady-state temperature reaches approximately **38–43 °C**, well below the camera's maximum operating threshold of **+60 °C**.

### 5.2 Condensation (Fogging) Prevention
* **Mechanism:** The front PMMA window is in direct contact with 26–28 °C water, while internal air warms to ~40 °C. If ambient air sealed inside has relative humidity $> 55\%$, moisture will condense on the colder inside face of the optical window.
* **Engineered Solution:**
  - A dedicated lower compartment inside the 3D-printed retention cradle holds **20 g of rechargeable indicating silica gel desiccant** (in a breathable Tyvek/mesh pouch).
  - The cradle provides unobstructed internal air circulation between the camera body and the desiccant pouch while keeping the desiccant physically isolated from the optical path.
  - Sealing the housing in dry indoor air (< 40% RH) ensures internal relative humidity stays $< 15\%$, guaranteeing zero condensation throughout continuous > 12 h deployments.

---

## 6. Wiring & In-Housing Cable Termination

### 6.1 Cable Routing & Service Loop
* **Direct Cable Feed:** S/FTP PIMF Category 6/7 cable enters through the rear M16 polyamide (Nylon PA66) gland.
* **Internal RJ45 Termination:** The outer cable sheath is stripped inside the housing, and a standard toolless or crimped RJ45 male connector is attached.
* **Pigtail Connection:** Connects to the female RJ45 receptacle on the Dahua factory pigtail.
* **Headroom:** The remaining 12V DC auxiliary and alarm leads on the Dahua pigtail are safely heat-shrunk and stowed neatly in the rear cavity of the cradle. A generous 10–12 cm service loop allows sliding the camera forward out of the housing during maintenance without stressing the cable.

---

## 7. Camera Horizon Stabilization: Positive Anti-Rotation Indexing

### 7.1 Challenge
* A smooth cylindrical pipe bore provides no inherent angular reference for an internal cylindrical payload.
* While the asymmetric placement of the $250\text{–}300\text{ g}$ ballast weight at the bottom provides a gravitational self-righting keel torque when horizontal, steep downward tilt angles ($> 45^\circ$) or water turbulence during rugby scrums can momentarily induce rotational roll, tilting the broadcast horizon.

### 7.2 Decision: Integrated 12 O'Clock Indexing Tab (Zero Added Parts)
* **Design Solution:**
  - An integrated $6.0\text{ mm} \times 2.5\text{ mm} \times 6.0\text{ mm}$ radial tab is 3D-printed directly on the front rim of the retention cradle at 12 o'clock (Top Dead Center).
  - A matching $6.5\text{ mm} \times 2.5\text{–}3.0\text{ mm}$ notch is filed into the interior non-sealing shoulder of the front Bundbuchse collar.
* **Hydrostatic Sealing Safeguard:**
  - The Bundbuchse's primary sealing boundary is its front serrated flat face, clamped against the EPDM face gasket and PMMA viewport disc.
  - The indexing notch is located strictly on the inner cylindrical shoulder, far inboard of the gasket perimeter.
  - Zero hull penetrations are introduced, maintaining 100% hydrostatic integrity under 0.55 bar pool pressure.
* **Benefits:**
  - 100% positive mechanical constraint against roll (horizon error = $0^\circ$).
  - Foolproof "Poka-Yoke" insertion: the cradle only seats fully when oriented upright.
  - Toolless slide-in and pull-out servicing remains preserved.
