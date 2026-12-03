# Mechanical Design & Engineering Sizing: DIY Underwater Camera Housing

This document specifies the exact mechanical dimensions, cut lengths, tolerances, interface geometries, and the mathematical mass and buoyancy balance for the DIY underwater camera housing.

> **Related Documents**:
> - Architectural decisions: [`design_decisions.md`](design_decisions.md)
> - Functional requirements: [`../requirements/requirements.md`](../requirements/requirements.md)
> - Technical schematics: [`diagrams.md`](diagrams.md)
> - Bill of materials: [`bom.md`](bom.md)
> - Construction guide: [`build_guide.md`](build_guide.md)
> - 3D cradle model: [`camera_cradle.scad`](camera_cradle.scad)
> - QA & testing protocol: [`qa_protocol.md`](qa_protocol.md)

---

## 1. Overall System Architecture & Layout

The housing is a single front-access pressure cylinder engineered from standard DIN EN ISO 1452 metric PVC-U piping components.

```
       [ FRONT ]                                                    [ REAR ]
+-------------------+======================================+-------------------+
| Losflansch DN 125 |          PVC-U Pipe Body             |  PVC-Klebekappe   |
|   (8x M16 bolts)  |        da = 140 mm, PN10             |      140 mm       |
| +---------------+ |  (Cut Length L = 160 mm / 16.0 cm)   | +---------------+ |
| |  PMMA Window  | |                                      | | M16 Nylon Gland |
| | 8 mm disc     | |  [ Dahua Turret ]   [ Desiccant /   | | + EPDM Washer | |
| | EPDM Gasket   | |  [ in 3D Cradle ]   [ Cable Loop ]   | | + Clamp Ties  | |
| +---------------+ |                                      | +---------------+ |
+-------------------+======================================+-------------------+
```

### 1.1 Longitudinal Dimensions & Cut Lengths
* **Main PVC-U Pipe Cut Length ($L_{cut}$):** **$160\text{ mm}$** ($\pm 1.0\text{ mm}$ cut tolerance, ends deburred and chamfered at $15^\circ$).
* **Front PVC-U Bundbuchse 140 mm (MCM 0110908):**
  - Socket depth ($z_1$): $76\text{ mm}$ (solvent-welded over front of pipe).
  - Flange collar face extension ($h_c$): $18\text{ mm}$ forward of the pipe socket stop.
  - Collar outer diameter: $\Phi 188\text{ mm}$.
  - Serrated sealing face with flat EPDM gasket recess.
* **Rear PVC-U Klebekappe 140 mm (MCM 0110923):**
  - Socket depth ($z_2$): $76\text{ mm}$ (solvent-welded over rear of pipe).
  - Cap bottom wall thickness ($t_{cap}$): $10\text{ mm}$ (heavy-duty pressure end dome).
  - Cap outer diameter: $\Phi 154\text{ mm}$.
  - Axial cap extension beyond pipe end: $16\text{ mm}$.
* **Total Exterior Housing Length ($L_{ext}$):**
  $$L_{ext} = h_c + L_{cut} + t_{rear} + t_{PMMA} = 18\text{ mm} + 160\text{ mm} + 16\text{ mm} + 8\text{ mm} = \mathbf{202\text{ mm}}$$
* **Total Internal Cavity Length ($L_{int}$):**
  $$L_{int} = h_c + L_{cut} + (16\text{ mm} - 10\text{ mm}) = 18\text{ mm} + 160\text{ mm} + 6\text{ mm} = \mathbf{184\text{ mm}}$$

### 1.2 Internal Clearances & Axial Allocation
* **Camera Envelope (Dahua IPC-HDW5842TM-ASE-S3):**
  - Turret envelope diameter: $\Phi 121.9\text{ mm}$.
  - Turret axial length: $99.0\text{ mm}$.
  - Lens front face set back from cradle front by: $1.0\text{ mm}$.
  - Front window clearance: $2.0\text{–}3.0\text{ mm}$ (prevents optical distortion and physical contact).
* **Radial Clearances:**
  - Pipe inner diameter ($d_i$): $129.2\text{ mm}$.
  - Camera outer diameter: $121.9\text{ mm}$.
  - Total diametrical clearance: $129.2 - 121.9 = 7.3\text{ mm}$ ($3.65\text{ mm}$ radial clearance).
  - Accommodates 3D cradle sleeve wall thickness: $2.5\text{ mm}$ with $1.15\text{ mm}$ sliding clearance fit.
* **Lower Ballast & Rear Service Allocation:**
  - **Front Eyeball Ballast Pocket ($Z = 12\text{–}65\text{ mm}$):** Capitalizes on the generous $17.1\text{ mm}$ radial clearance under the $\Phi 95\text{ mm}$ front eyeball sphere. Accommodates standard adhesive balance weight strips ($200\text{–}240\text{ g}$ in $5\text{ g}$ segments) applied directly to the lower cradle floor for optimal forward and low center-of-gravity roll stability.
  - **Rear Service Cavity ($L_{cavity} = 82\text{ mm}$, $Z = 102\text{–}184\text{ mm}$):**
    - M16 cable gland internal nylon locknut protrusion: $8\text{ mm}$.
    - RJ45 plug and pigtail female jack coupling: $45\text{ mm}$ (coiled neatly in a gentle $180^\circ$ loop in the upper half).
    - Desiccant pouch compartment: integrated lower cradle tray ($20\text{ mm} \times 44\text{ mm} \times 40\text{ mm}$) securely holding a $20\text{ g}$ silica gel pouch in the convective airflow loop behind the camera base without mechanical interference.
* **Anti-Rotation Indexing Keying:**
  - Cradle front rim features an integrated 12 o'clock radial tab ($6.0\text{ mm}$ width $\times 2.5\text{ mm}$ radial protrusion $\times 6.0\text{ mm}$ axial length).
  - Mates into a matching $6.5\text{ mm} \times 2.5\text{–}3.0\text{ mm}$ notch filed into the interior non-sealing shoulder of the Bundbuchse collar.
  - Positively locks the cradle and camera against rotational roll around the optical axis, guaranteeing a permanently level broadcast horizon without hull penetrations.

---

## 2. Front Viewport & Flange Sealing Details

### 2.1 Viewport Geometry
* **Material:** Optical-grade cast acrylic (PMMA / Plexiglas GS).
* **Outer Diameter:** $\Phi 250\text{ mm}$ (matches the Losflansch DN 125 outer diameter $1:1$, radius $R = 125.0\text{ mm}$).
* **Clear Viewing Aperture:** $\Phi 140\text{ mm}$ (matching Bundbuchse internal bore).
* **Thickness:** $8.0\text{ mm}$ ($\pm 0.4\text{ mm}$ standard casting tolerance).
  - *Hydrostatic Safety Factor:* At $5.25\text{ m}$ depth ($P = 0.55\text{ bar} = 0.055\text{ MPa}$), maximum center deflection for an unsupported circular plate of $R = 70\text{ mm}$ clamped at edges is:
    $$w_{max} \approx \frac{3 \cdot P \cdot R^4 \cdot (1 - \nu^2)}{16 \cdot E \cdot t^3} \approx 0.012\text{ mm}$$
    Deflection is less than $15\ \mu\text{m}$, creating zero optical wave distortion.
* **Fastener Holes:** 8× $\Phi 18.0\text{ mm}$ holes drilled on Pitch Circle Diameter (PCD) $\Phi 210\text{ mm}$ (bolt radius $R = 105.0\text{ mm}$).
* **Solid Edge Clearance (Web Margin):**
  - Distance from outer hole edge ($R = 105.0 + 9.0 = 114.0\text{ mm}$) to outer disc edge ($R = 125.0\text{ mm}$) is **$11.0\text{ mm}$**.
  - Provides a safe structural margin against breakout during drilling and eliminates edge notch-cracking under bolt clamping.

### 2.2 Flange Clamping Stack
The Losflansch acts as a backing ring behind the Bundbuchse collar, with the 3D-printed $17.0\text{ mm}$ spacer ring bridging the axial collar step to provide a 100% solid, planar compression stack. From Front to Back (Water to Housing):
1. **Fastener Heads:** 8× M16 $\times$ 80 mm Hex Head Bolts (DIN 933, V4A) with DIN 125A (ISO 7089) medium washers ($\Phi 30\text{ mm} \times 3.0\text{ mm}$, V4A).
   - Washer coverage: Centered at $R = 105\text{ mm}$, the $\Phi 30\text{ mm}$ washer spans from $R = 90.0\text{ mm}$ to $R = 120.0\text{ mm}$. **100% of the washer rests squarely on the acrylic disc**, with a safe $5.0\text{ mm}$ margin to the outer disc edge.
2. **Protective Front Washers:** 8× EPDM buffer washers ($\Phi 30\text{ mm} \times 1.5\text{ mm}$, Shore A 60) placed under the steel washers to cushion the acrylic face and distribute clamping pressure uniformly.
3. **Front Viewport:** $\Phi 250\text{ mm} \times 8\text{ mm}$ Cast PMMA disc with 8× $\Phi 18\text{ mm}$ holes on PCD $\Phi 210\text{ mm}$ ($11.0\text{ mm}$ solid edge web margin).
4. **Primary Face Gasket (Inner Sealing Zone):** EPDM flat flange gasket DN 125 ($140\text{ mm} \times 192\text{ mm} \times 3.0\text{ mm}$, Shore A 65, DIN EN 1514-1 Form IBC). Positioned strictly inside the bolt circle, sealing between the rear face of the PMMA disc and the serrated face of the Bundbuchse.
5. **Protective Rear Buffer Washers (Outer Support Zone):** 8× EPDM buffer washers ($\Phi 30\text{ mm} \times 3.0\text{ mm}$, Shore A 60) trimmed on their inner chord to a "D-profile" (flat chord along $R \approx 96.5\text{ mm}$ matching the $\Phi 18\text{ mm}$ bolt clearance hole edge). This completely eliminates radial overlap with the $\Phi 192\text{ mm}$ ($R = 96.0\text{ mm}$) primary IBC gasket, allowing both rubber components to seat perfectly flat against the PMMA disc without pinching or ridges.
6. **3D-Printed Backing Spacer Ring:** Rigid annular spacer ring ($\Phi 250\text{ mm} \times \Phi 194\text{ mm} \times 17.0\text{ mm}$, 8× $\Phi 18\text{ mm}$ holes, printed from [`flange_spacer_ring.scad`](flange_spacer_ring.scad)). Slips over the collar step and provides rigid, planar backing directly against the front face of the Losflansch.
7. **Fixed Flange Collar:** PVC-U Bundbuchse $140\text{ mm}$ (OD $188\text{ mm}$, collar height $18.0\text{ mm}$) solvent-welded to the pipe.
8. **Backing Ring:** PVC-U Losflansch DN 125 (OD $\Phi 250\text{ mm}$, thickness $24\text{ mm}$), seated loosely on the pipe socket *behind* the Bundbuchse collar and spacer ring.
9. **Fastener Nuts:** 8× M16 Nylon Locknuts (DIN 985, V4A) and DIN 125A washers, bearing against the rear face of the Losflansch to pull the entire stack forward.
   - Tightening torque: **$12\text{–}15\text{ N}\cdot\text{m}$**, applied crosswise in 3 stages.

---

## 3. Rear Closure, Cable Gland & Strain Relief

### 3.1 Gland Machining & Placement
* **Penetration:** Centered $\Phi 16.5\text{ mm}$ through-hole drilled through the $10\text{ mm}$ thick base of the PVC-Klebekappe 140 mm.
* **Cable Gland:** Polyamide (Nylon PA66) M16 × 1.5 (IP68 up to 5 bar, clamping range $5.0\text{–}10.0\text{ mm}$).
* **Thread Engagement:** Standard M16 gland thread length is $10\text{–}12\text{ mm}$; it passes through the $10\text{ mm}$ end wall and is secured internally by an M16 nylon hex locknut bearing against a captive EPDM sealing washer.

### 3.2 External Strain Relief (Zero Penetrations in Rear Cap)
* **Design Mandate:** To preserve maximum hydrostatic reliability and eliminate redundant leak paths, **NO additional holes are drilled through the rear cap**. The single M16 cable gland is the sole penetration in the pressure hull.
* **Anchor Mounting:** External strain relief is directly integrated with the existing $\Phi 140\text{ mm}$ housing pipe clamp bracket.
* **Attachment:** The $\Phi 6.2\text{ mm}$ S/FTP network cable exits the gland, routes forward along the pipe body, and is secured firmly to the pipe clamp frame using 2× heavy-duty UV- and chlorine-resistant cable ties (or a small stainless P-clip fastened to the clamp's external ear bolt, entirely external to the pressure envelope).
* **Service Loop:** A gentle $60\text{–}80\text{ mm}$ stress-relief loop between the rear gland nut and the pipe clamp absorbs all axial pulls up to 200 N from swimmers or snagged lines, completely shielding the M16 IP68 compression seal from mechanical tension.

---

## 4. Wall Mounting & Articulation Interface

* **Suction Base:** Dual-pad heavy-duty aluminum glass suction lifter ($2\times \Phi 118\text{ mm}$ suction pads, center handle span $100\text{ mm}$).
* **Ball Base Adapter:** Standard 1-inch ($\Phi 25\text{ mm}$) marine aluminum scuba ball with an M8 threaded stainless steel base bolt. Drilled and through-bolted through the exact center of the suction lifter bridge with an M8 V4A bolt and self-locking nut.
* **Housing Mounting Bracket:** Heavy-duty metric pipe clamp ($d = 140\text{ mm}$) with EPDM rubber lining secured around the main pipe body at $85\text{ mm}$ from the Bundbuchse shoulder (longitudinal Center of Buoyancy). A mating 1-inch scuba ball is bolted to the clamp base.
* **Clamp Arm:** Standard $90\text{ mm}$ scuba double-ball clamp arm with aluminum wingscrew and internal stainless tension spring.

---

## 5. Formal Mass & Buoyancy Balance Table

The system requirement states that the complete operational assembly (housing, camera, mounting bracket, hardware) must achieve a gentle positive buoyancy of **$+200\text{ g}$ to $+400\text{ g}$** in freshwater/pool water ($\rho = 1.00\text{ g/cm}^3$).

### 5.1 Mass & Displacement Calculations ($L_{cut} = 160\text{ mm}$)

| Item | Component Description | Material | Quantity | Dry Mass (g) | Displaced Water (g / cm³) | Net Lift (g) |
| :---: | :--- | :--- | :---: | :---: | :---: | :---: |
| **1** | PVC-U Pressure Pipe ($d_a 140\text{ mm}, s 5.4\text{ mm}, L 160\text{ mm}$) | PVC-U | 1 | 512 | 2,463 | +1,951 |
| **2** | PVC-U Bundbuchse 140 mm (Flanged collar) | PVC-U | 1 | 380 | 545 | +165 |
| **3** | PVC-U Losflansch DN 125 (Backing ring, PN10) | PVC-U | 1 | 420 | 808 | +388 |
| **4** | Front Optical Window ($\Phi 250\text{ mm} \times 8\text{ mm}$) | Cast PMMA | 1 | 447 | 376 | -71 |
| **5** | Primary Face Gasket DN 125 ($140 \times 192 \times 3\text{ mm}$) | EPDM | 1 | 50 | 41 | -9 |
| **6** | Flange Backing Spacer Ring ([`flange_spacer_ring.scad`](flange_spacer_ring.scad)) | PETG / PA12 | 1 | 377 | 297 | -80 |
| **7** | Flange Fasteners & Buffers (8× M16×80, 16× washers, 16× EPDM pads, nuts) | V4A / EPDM | 1 set | 820 | 112 | -708 |
| **8** | PVC-U Klebekappe 140 mm (Rear solvent cap) | PVC-U | 1 | 260 | 442 | +182 |
| **9** | Cable Gland M16 × 1.5 + locknut + cable ties | PA66 / PA12 | 1 set | 15 | 12 | -3 |
| **10**| Internal 3D Camera Cradle & Hardware ([`camera_cradle.scad`](camera_cradle.scad)) | PETG / PA12 | 1 | 120 | 0 *(internal)* | -120 |
| **11**| Silica Gel Desiccant Pouch | Indicating Gel | 1 | 20 | 0 *(internal)* | -20 |
| **12**| Dahua IPC-HDW5842TM-ASE-S3 Camera Turret | Factory unit | 1 | 500 | 0 *(internal)* | -500 |
| **13**| Dual-Pad Suction Lifter (Suction base) | Alu / Rubber | 1 | 820 | 250 | -570 |
| **14**| 1" Scuba Ball Mount System (2x balls, clamp arm) | Alu / V4A | 1 set | 195 | 45 | -150 |
| **--**| **TOTAL COMPLETE SYSTEM** | -- | -- | **4,936 g** | **5,391 g** | **+455 g** *(untrimmed)* |

### 5.2 Ballast Trimming for Exact +300 g Target
* As calculated above, the raw buoyant cylinder with $160\text{ mm}$ pipe length generates $+455\text{ g}$ of net lift.
* To achieve the target gentle positive buoyancy of **$+250\text{–}300\text{ g}$** (centered within $+200\text{ g}$ to $+400\text{ g}$):
  - Standard **adhesive coated balance weight strips (approx. $200\text{–}240\text{ g}$)** are affixed to the lower front cradle pocket directly under the camera's eyeball. Segmented in $5\text{ g}$ increments, they permit granular, precision fine-tuning in pool water.
  - Adding $200\text{ g}$ of internal ballast displaces $0\text{ cm}^3$ of external water.
  - **Final Tuned System Mass:** $4,936\text{ g} + 200\text{ g} = \mathbf{5,136\text{ g}}$.
  - **Final Tuned System Displacement:** $\mathbf{5,391\text{ cm}^3}$ ($5,391\text{ g}$).
  - **Final Net Buoyancy:** $5,391\text{ g} - 5,136\text{ g} = \mathbf{+255\text{ g}}$ (Gentle positive buoyancy, perfectly on target).
  - *Fail-Safe Surface Recovery:* If detached from the pool wall, the assembly floats to the surface at a gentle ascent velocity of $\approx 0.16\text{ m/s}$, preventing impact damage with surface swimmers.
