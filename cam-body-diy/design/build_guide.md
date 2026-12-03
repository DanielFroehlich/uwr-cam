# Step-by-Step Construction Guide: DIY Underwater Camera Housing

This guide provides chronological, practical instructions for fabricating and assembling the underwater camera housing using exclusively handheld DIY tools and standard workshop supplies.

> **Related Design Documents**:
> - Metric Bill of Materials: [`bom.md`](bom.md)
> - Technical Schematics: [`diagrams.md`](diagrams.md)
> - Mechanical Sizing & Clearances: [`mechanical_design.md`](mechanical_design.md)
> - Camera Retention Cradle (OpenSCAD): [`camera_cradle.scad`](camera_cradle.scad)
> - Pre-Deployment QA Protocol: [`qa_protocol.md`](qa_protocol.md)

---

## 1. Required Hand Tools, PPE & Consumables

### 1.1 Hand Tools (No Machine Shop Required)
- **Hand Saw / Hacksaw:** Fine-toothed hand saw (e.g., Japanese pull saw Kataba or standard 300 mm metal hacksaw) + paper strip or masking tape for marking perpendicular cut lines.
- **Cordless Drill / Hand Drill:** Standard cordless drill driver (Akkuschrauber).
- **Drill Bits:**
  - $\Phi 3.0\text{ mm}$ and $\Phi 5.0\text{ mm}$ HSS twist drill bits (pilot holes).
  - $\Phi 4.0\text{–}20.0\text{ mm}$ HSS Step Drill Bit (Stufenbohrer) for drilling clean $\Phi 16.5\text{ mm}$ cable gland and $\Phi 18.0\text{ mm}$ flange holes.
  - $\Phi 8.5\text{ mm}$ HSS drill bit for M8 mount bolt.
- **Deburring & Finishing Tools:** Half-round metal/plastic file, small flat needle file ($4\text{–}6\text{ mm}$ width for anti-rotation notch), utility knife (cutter), and medium-grit sandpaper (120 and 240 grit).
- **Fastener Wrenches / Sockets:**
  - 2× $24\text{ mm}$ combination wrenches or socket ratchet (for M16 flange bolts and nuts).
  - Adjustable wrench or $22\text{ mm}$ wrench (for M16 polyamide cable gland body and locknut).
  - $13\text{ mm}$ socket / hex key (for M8 suction lifter bolt).
- **Network Tooling:** Cable stripper, side cutters, and RJ45 crimper (or pliers for toolless field plug).
- **Torque Wrench (Recommended):** $10\text{–}30\text{ N}\cdot\text{m}$ ratchet for uniform flange bolt torque.

### 1.2 Consumables & PPE
- Safety glasses and nitrile gloves (for solvent welding).
- Tangit PVC-U adhesive ($125\text{ g}$) and Tangit PVC Cleaner.
- Clean paper towels and lint-free microfiber cloths.
- Isopropyl alcohol (IPA 99%) for optical cleaning.

---

## 2. Chronological Fabrication Steps

### Step 1: Cutting & Prepping the PVC-U Pipe Body
1. **Marking the Cut Line:**
   - Measure exactly **$160\text{ mm}$** from the factory end of the $\Phi 140\text{ mm}$ PVC-U pipe.
   - Wrap a sheet of paper or wide masking tape around the pipe, aligning the overlapping paper edge flush against itself to ensure a perfectly perpendicular $90^\circ$ circle. Trace the circumference with a fine permanent marker.
2. **Cutting:**
   - Saw carefully along the marked line, rotating the pipe every quarter turn to maintain an even cut.
3. **Deburring & Chamfering:**
   - Use the half-round file to deburr internal and external plastic burrs.
   - File a **$15^\circ$ bevel (chamfer)** approximately $3\text{ mm}$ wide around both external pipe ends. This is crucial for solvent welding to ensure the cement is spread evenly without being pushed off as the socket slides on.
   - Sand the edges smooth with 240-grit sandpaper.

---

### Step 2: Drilling the Rear Cap & Cable Gland Penetration
1. **Centering the Penetration:**
   - Locate the exact center of the flat base on the **PVC-U Klebekappe 140 mm**.
   - Center punch the location lightly.
2. **Drilling the Single Gland Penetration:**
   - Drill a $\Phi 3.0\text{ mm}$ pilot hole through the cap center.
   - Using the step drill bit at medium speed (~500 RPM), step up until you reach **$\Phi 16.5\text{ mm}$** (giving $0.5\text{ mm}$ clearance for the M16 thread).
   - Deburr the hole thoroughly on both inside and outside faces. Ensure the cap sealing surface is completely flat, smooth, and free of debris.
   - **Crucial Note:** This centered $\Phi 16.5\text{ mm}$ hole is the **ONLY** hole drilled into the rear cap or pipe body. No secondary holes are permitted, ensuring the pressure vessel maintains maximum hydrostatic sealing reliability.

---

### Step 3: Drilling the Front Optical PMMA Window (If not pre-cut)
*(Skip this step if the PMMA disc was ordered pre-cut and pre-drilled by laser/CNC).*
1. **Marking:**
   - Place the PVC-U Losflansch DN 125 directly on top of the protective-film-covered $\Phi 250\text{ mm} \times 8\text{ mm}$ PMMA disc (the disc matches the outer perimeter of the Losflansch $1:1$).
   - Clamp the flange firmly to the acrylic disc using 2 padded wood clamps.
   - Center punch the 8 bolt holes through the flange guide holes.
2. **Drilling Acrylic:**
   - Drill pilot holes ($\Phi 4.0\text{ mm}$) through the acrylic at slow drill speed (~300 RPM) using a drop of water or soapy solution as coolant/lubricant.
   - Enlarge with the step drill bit up to **$\Phi 18.0\text{ mm}$**. Never force the bit; allow the tool to cut slowly to prevent chipping or cracking.
   - *Note on Edge Clearance:* The $\Phi 250\text{ mm}$ disc provides a robust **$11.0\text{ mm}$** solid web between the $\Phi 18\text{ mm}$ hole edges and the disc perimeter, eliminating blowout and cracking hazards.
   - Keep the protective plastic masking on both sides of the PMMA disc during all drilling and handling!

---

### Step 4: Permanent Solvent Welding of Pipe & Fittings
*Note: Work in a well-ventilated area with nitrile gloves. Once joined, PVC-U solvent welds fuse chemically in less than 30 seconds.*

1. **Dry-Fit Check:**
   - Slide the loose backing ring (**Losflansch DN 125**) over the $160\text{ mm}$ pipe body before gluing! **CRITICAL:** If you glue the Bundbuchse without sliding the Losflansch onto the pipe first, the flange cannot be mounted!
   - Dry fit the Bundbuchse on the front end and the Klebekappe on the rear end to verify socket bottoms are reached. Mark an alignment witness line across the joints.
2. **Cleaning & Surface Preparation:**
   - Generously wet a clean paper towel with **Tangit Cleaner** and thoroughly wipe the outer bonding zones of both pipe ends ($80\text{ mm}$ length) and the inside sockets of the Bundbuchse and Klebekappe. Allow to flash dry for 2 minutes.
3. **Welding the Rear Cap (Klebekappe):**
   - Apply a thin, even layer of Tangit PVC-U cement inside the Klebekappe socket, and a generous axial layer on the rear pipe outer surface.
   - Push the cap straight onto the pipe without twisting until it firmly seats against the internal stop. Hold firmly with axial pressure for 30 seconds. Wipe away any excess extruded cement with a clean rag.
4. **Welding the Front Flanged Collar (Bundbuchse):**
   - Verify again that the **Losflansch DN 125 is positioned over the pipe body** facing the correct direction (inner shoulder bearing against collar).
   - Apply Tangit cement inside the Bundbuchse socket and on the front outer pipe surface.
   - Push the Bundbuchse firmly home onto the pipe end until fully seated. Hold under pressure for 30 seconds. Wipe off excess cement.
5. **Curing:**
   - Allow the solvent-welded housing to cure completely at room temperature for at least **24 hours** before pressure testing or water contact.
6. **Filing the Anti-Rotation Indexing Notch:**
   - Mark the 12 o'clock (Top Dead Center) position on the front Bundbuchse collar, corresponding to the upright camera orientation when mounted on the pool wall.
   - Using a small flat needle file ($4\text{–}6\text{ mm}$ width), file a clean rectangular notch ($6.5\text{ mm}$ wide $\times 2.5\text{–}3.0\text{ mm}$ radial depth $\times 6.0\text{ mm}$ axial length) into the **interior inner shoulder** of the Bundbuchse collar.
   - *Crucial Hydrostatic Sealing Note:* The primary EPDM face gasket seals against the front raised/grooved face of the Bundbuchse collar. This indexing notch is located exclusively on the non-sealing interior cylindrical shoulder, well inside the gasket boundary. It has zero impact on watertight integrity.

---

### Step 5: Cable Gland & Mechanical Strain Relief Assembly
1. **Installing the Gland:**
   - Slide the captive EPDM sealing ring over the outer M16 thread shank of the polyamide (Nylon PA66) cable gland.
   - Insert the gland thread through the central $\Phi 16.5\text{ mm}$ hole from the exterior of the rear cap.
   - From the inside, thread on the M16 nylon hex locknut and tighten firmly with an adjustable wrench (or $22\text{ mm}$ socket) to compress the EPDM ring against the cap face.
2. **Feeding & Sealing Network Cable:**
   - Unscrew the outer compression dome nut of the cable gland and slide it over the raw $\Phi 6.2\text{ mm}$ S/FTP network cable.
   - Push the cable through the rubber sealing insert into the housing interior, leaving approximately **$25\text{–}30\text{ cm}$** of cable length inside for routing and termination.
   - Tighten the outer dome nut firmly until the rubber insert visibly compresses uniformly around the cable sheath.
3. **External Strain Relief via Housing Pipe Clamp:**
   - Route the external cable from the M16 gland forward along the cylindrical surface of the housing toward the $\Phi 140\text{ mm}$ mounting clamp.
   - Form a relaxed $60\text{–}80\text{ mm}$ stress-relief loop between the rear gland and the clamp to prevent any direct tension on the gland seal.
   - Fasten the cable securely against the mounting clamp's metal frame or connection boss using 2× heavy-duty UV- and chlorine-resistant polyamide 12 / stainless steel cable ties (tightened firmly with pliers and trimmed flush).
   - *Verification:* Tug firmly on the external cable running back to the pool edge. The axial pulling force must be arrested 100% by the external pipe clamp without imparting any mechanical load onto the rear cable gland nut.

---

### Step 6: Internal Wiring & Camera Cradle Preparation
1. **Network Termination:**
   - Strip $35\text{ mm}$ of outer jacket from the internal cable end.
   - Terminate the 4 twisted pairs into the RJ45 field plug according to T568B pinout and test continuity.
2. **Cradle Assembly:**
   - Slide the Dahua IPC-HDW5842TM-ASE-S3 turret assembly into the 3D-printed PETG/PA12 cradle (fabricated from [`camera_cradle.scad`](camera_cradle.scad)).
   - Connect the RJ45 male plug into the camera pigtail's female socket.
   - Secure the excess pigtail wire and RJ45 connection into the cradle's rear cable guide slot using a small Velcro strap or cable tie.
   - Insert the $20\text{ g}$ silica gel desiccant pouch and the $250\text{ g}$ trim ballast weight into their dedicated lower cradle compartments.
3. **Inserting into Housing & Anti-Rotation Alignment:**
   - Align the cradle's 12 o'clock anti-rotation indexing tab with the matching notch filed into the front Bundbuchse collar.
   - Gently slide the assembled cradle into the open front of the housing until the tab fully seats into the collar notch and the camera front face rests $2.5\text{ mm}$ behind the Bundbuchse front sealing surface.
   - *Verification:* Attempt to gently twist the camera by hand. The indexing tab positively prevents any roll or rotation, guaranteeing that the camera horizon remains perfectly level in the water at all times.

---

### Step 7: Final Front Viewport Sealing
1. **Optical Inspection:**
   - Peel off the protective film from the inside face of the PMMA disc.
   - Clean the disc face thoroughly with an optical microfiber cloth and 99% IPA. Ensure zero dust particles remain.
2. **Gasket & Spacer Stack Placement:**
   - Seat the primary **3.0 mm DN 125 EPDM gasket** onto the grooved Bundbuchse collar face (strictly inside the bolt PCD, self-centered against the bolt line).
   - Slide the **Losflansch DN 125** forward along the pipe body against the rear shoulder of the Bundbuchse collar.
   - Position the **3D-printed 17.0 mm Flange Backing Spacer Ring** (printed from [`flange_spacer_ring.scad`](flange_spacer_ring.scad)) over the Bundbuchse collar step, resting flat against the front face of the Losflansch.
   - **Preparing & Placing Rear Buffer Washers (D-Washers):** Use workshop scissors or a utility knife to snip a straight $6\text{ mm}$ chord off one edge of each of the 8× rear EPDM buffer washers ($\Phi 30\text{ mm} \times 3.0\text{ mm}$), forming a flat-sided "D-profile" matching the inner tangent of the $\Phi 18\text{ mm}$ bolt clearance hole. Seat each D-washer over the bolt holes on the front face of the spacer ring with its flat chord facing inward toward the housing center. This completely prevents radial overlap with the $\Phi 192\text{ mm}$ primary inner gasket, allowing both components to seat 100% flush against the rear face of the PMMA disc without pinching or ridges.
   - Place the clean $\Phi 250\text{ mm}$ PMMA disc against the primary inner gasket and the 8 rear buffer washers, aligning all 8 bolt holes.
3. **Bolting Sequence:**
   - Fit each of the 8× M16 × 80 mm V4A bolts with a front DIN 125A (ISO 7089) medium washer ($\Phi 30\text{ mm} \times 3.0\text{ mm}$) and a front EPDM buffer washer ($\Phi 30\text{ mm} \times 1.5\text{ mm}$).
   - Insert the bolts from the front through the PMMA disc, through the rear buffer washers, through the 17 mm spacer ring, and into the bolt holes of the Losflansch backing ring.
   - The front $\Phi 30\text{ mm}$ washers rest 100% flush on the acrylic face with a safe $5.0\text{ mm}$ outer edge margin.
   - On the rear side of the Losflansch, install rear DIN 125A washers and M16 DIN 985 nylon locknuts by hand until snug.
   - **Crosswise Torquing Pattern (Star Pattern):**
     - Pass 1: Hand tight (~$3\text{ N}\cdot\text{m}$).
     - Pass 2: Torque crosswise to **$8\text{ N}\cdot\text{m}$**.
     - Pass 3: Final crosswise torque to **$14\text{ N}\cdot\text{m}$**.
   - Check circumferentially that both the primary inner 3 mm EPDM gasket and the rear buffer washers compress evenly by approximately 20–25% (to ~$2.3\text{ mm}$ compressed thickness), forming a planar, solid compression sandwich.
   - Peel the outer protective film from the PMMA window.

---

### Step 8: Suction Lifter & Articulation Mount Assembly
1. Drill an $\Phi 8.5\text{ mm}$ hole through the center of the dual suction lifter aluminum handle bridge.
2. Bolt the 1-inch scuba base ball to the bridge using an M8 × 45 mm V4A socket head screw, large washer, and nylon locknut. Tighten securely.
3. Install the $\Phi 140\text{ mm}$ lined pipe clamp around the housing body, positioned $85\text{ mm}$ behind the Bundbuchse shoulder. Bolt the mating 1-inch scuba ball to the clamp boss.
4. Connect both balls using the double-ball scuba clamp arm. Tighten the T-handle wingscrew to lock articulation.
