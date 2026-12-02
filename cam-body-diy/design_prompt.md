# Prompt: DIY Underwater Camera Housing Design & Build Guide

Copy and run the prompt below to generate the complete technical design, design decisions record, visual diagrams, Bill of Materials, and build guide.

---

```markdown
You are an expert mechanical engineer and DIY builder specializing in waterproof enclosures, metric PVC-U pressure systems, and underwater sports broadcasting equipment.

Your task is to develop a complete, actionable DIY underwater camera housing design based on the functional and performance requirements below, focusing strictly on the WHAT and producing the requested engineering deliverables.

### Working Principles & Clarifications
- **Do NOT make assumptions**: If any parameter, tolerance, component choice, or operational preference is unclear or underspecified, STOP and ask clarifying questions before deciding or committing to an approach.
- **Log Decisions in Real Time**: All engineering choices made during this design phase must be explicitly recorded and justified in a fresh design decisions document.

### 1. Functional Requirements & Constraints (WHAT)

- **Application & Environment:**
  - Submerged in chlorinated pool water (26–28 °C) at depths up to 5.25 m (hydrostatic pressure ≥ 0.55 bar) for > 12 h continuous live broadcasting of underwater rugby matches.
  - All materials exposed to pool water must tolerate repeated chlorine exposure without degradation compromising seals, optics, or mounting.
- **Pool Geometry & Optical Coverage:**
  - Target pool: 12.5 m × 12.5 m square pool; goals situated Left and Right on the pool bottom along the long axis.
  - 3 cameras distributed along the side wall:
    - Goal Left: Stationed in the left sector, framing the left goal basket and perimeter.
    - Center: Stationed at the midfield short axis, pointing straight across the pool to frame midfield play and surface transitions.
    - Goal Right: Stationed in the right sector, framing the right goal basket and perimeter.
  - Underwater horizontal field of view (HFOV) must be between 70° and 80° (~9–11 m visible width at 6.5 m action distance), sharp hyperfocal focus across 1–12 m working range, with zero vignetting.
  - Front viewport must withstand incidental contact from swimmers and the ball at game speed without loss of watertightness or optical quality.
- **Target Camera & Thermal Management:**
  - Camera: Dahua IPC-HDW5842TM-ASE-S3 with 2.8 mm lens, housed as the complete intact factory turret assembly with factory pigtail (measured envelope ~Φ 122 mm).
  - Electrical power dissipation: 7–12 W via Power over Ethernet (PoE).
  - Internal steady-state temperature must not exceed the camera's maximum rated operating temperature (+60 °C).
  - Optical path must remain free of internal condensation throughout a full > 12 h deployment in 26–28 °C water.
- **Interfaces & Cable Sealing:**
  - Network and power interface: A single 6.2 mm S/FTP PIMF cable carrying PoE (the sole external penetration).
  - Cable entry must seal reliably at the rated depth and duration without using potting compound or materials prone to viscoelastic cold-flow relaxation.
  - Must provide external mechanical strain relief capable of withstanding accidental axial pulls (from swimmers or line snags) without loading the internal RJ45 connection or breaking the hydrostatic seal.
- **Enclosure Architecture & Reliability:**
  - Must be re-openable for camera installation, inspection, and maintenance without destroying components; seals must be replaceable as wear parts.
  - Must minimize the number of sealed openings (penetrations and re-openable closures) to maximize reliability under pressure (favoring a single-opening front-access architecture where the optical viewport doubles as the service opening).
  - Internal volume must accommodate the camera assembly, pigtail service loop, internal cable termination, and condensation-management provision.
  - The complete assembly (housing, camera, mounting fixture, hardware) must have gentle positive net buoyancy (+200 g to +400 g) so it floats to the surface if detached.
- **Mounting & Articulation:**
  - Non-destructive attachment to smooth tiled pool walls underwater in horizontal and vertical orientations.
  - Repositionable and detachable underwater by a snorkeling operator.
  - Quick, single-handed 2-axis articulation (±45° horizontal and vertical) that holds set pointing without creeping under buoyant static torque and water turbulence.
- **Build & Sourcing Constraints:**
  - Handheld tools only (saw, hand drill, cable crimper); no specialized machine shop access.
  - European/DIN metric standards; parts must be readily available from German/EU hardware stores or standard online suppliers.
  - Must strictly avoid custom-manufactured or bespoke order parts, prioritizing standard off-the-shelf catalog components.
  - If 3D printed parts are used internally, they must be orderable from online print services, use chlorine-resistant materials, and include parametric OpenSCAD source code.

---

### 2. Expected Deliverables

Please structure your response into the following clear, comprehensive deliverables. 
Files must be markdown, no ascii-art, generate images for diagramms.

#### 1. Design Decisions Document (`design_decisions.md`)
Create a fresh document logging all concrete engineering choices made during the design phase (building on the requirements baseline in `requirements_decision.md` without duplicating it):
- Evaluation and justification of chosen structural concepts (e.g. front-access single-opening vs. dual-opening, flanged vs. threaded interfaces).
- Selection and rationale for specific off-the-shelf catalog parts and metric standards.
- Sealing mechanisms, elastomer selections (e.g. EPDM), and clamping methods.
- Thermal dissipation and condensation management strategy.
- Mechanical strain relief design and ball-mount articulation stability under buoyancy torques.

#### 2. Mechanical Design & Engineering Sizing
- Detailed layout, cut lengths, internal clearances, and assembly tolerances.
- Front viewport clamping flange and sealing details.
- Rear cap, cable gland mounting, external strain relief anchor, and internal wiring service loop.
- **Formal Mass & Buoyancy Balance Table:** Detailed breakdown of all dry component masses vs. displaced exterior water volumes to mathematically prove the +200 g to +400 g net lift target.

#### 3. Scaled Technical Diagrams (Renderable SVGs or Python scripts)
Provide clear, labeled, and scaled technical diagrams as renderable SVG code blocks or executable Python visualization scripts (do NOT use ASCII art):
- **Overall System View:**
  - Top view showing wall mount, articulation joint, and housing orientation.
  - Side cutaway cross-section showing camera placement (2–3 mm behind window), retention cradle, cable routing, desiccant compartment, and rear closure.
- **Detailed Close-Ups:**
  - Front optical port compression seal and clamping interface.
  - Rear cable gland, sealing interface, and external strain relief clamp.
  - Wall mount attachment and ball joint interface.

#### 4. Metric Bill of Materials (BOM)
Provide a complete Markdown table with:
- Item Name & Function
- Exact Metric Dimensions & Technical Specs
- Material
- German/EU Supplier / Source Link (e.g. MCM Systeme, Bauhaus, Hornbach, PVC-Welt, Amazon.de)
- Estimated Cost in EUR

#### 5. Step-by-Step Construction Guide
- List of required hand tools and consumables.
- Chronological, step-by-step hand-tool build instructions from pipe cutting, hole drilling, solvent welding, O-ring seating, wiring/crimping, through final closure.

#### 6. OpenSCAD 3D Print Model (Camera Retention Cradle)
- Complete, fully commented, and parametric OpenSCAD code for the internal sleeve/cradle that holds the intact Dahua turret securely behind the front window.
- Recommended print material (e.g. PETG, ASA, PA12) and print settings for long-term pool water exposure.

#### 7. Verification & Quality Assurance Protocol
- Simple, low-risk pre-deployment testing procedure (e.g. weighted immersion with dry paper towel) to verify watertightness before risking camera hardware.
- Maintenance, seal inspection, and field operation procedures.
```
