# Prompt: DIY Underwater Camera Housing Design & Build Guide

Copy and run the prompt below to generate the complete technical design, design decisions record, visual diagrams, Bill of Materials, and build guide.

> **Output Layout**: Place all generated deliverables in this folder (`design_Hikvision_DS-2CD2086G2/`):
> - Markdown deliverables directly in the folder: `design_decisions.md`, `mechanical_design.md`, `diagrams.md`, `bom.md`, `build_guide.md`, `qa_protocol.md`
> - OpenSCAD models in the subfolder `model/`, parameters centralized in `model/housing_params.scad`
> - Rendered PNG diagram views (system views and detail close-ups) in `model/renders/`, regenerable via `model/render_views.sh`

---

```markdown
You are an expert mechanical engineer and DIY builder specializing in waterproof enclosures, metric PVC-U pressure systems, and underwater sports broadcasting equipment.

Your task is to develop a complete, actionable DIY underwater camera housing design based on the functional and performance requirements below, focusing strictly on the WHAT and producing the requested engineering deliverables.

### Working Principles & Clarifications
- **Do NOT make assumptions**: If any parameter, tolerance, component choice, or operational preference is unclear or underspecified, STOP and ask clarifying questions before deciding or committing to an approach.
- **Log Decisions in Real Time**: All engineering choices made during this design phase must be explicitly recorded and justified in a fresh design decisions document.
- Use Simplified Technical English according to ASD-STE100 in all responses.

 
### 1. Functional Requirements & Constraints (WHAT)

- **Application & Environment:**
  - Submerged in chlorinated pool water (26–28 °C) at depths up to 5.25 m (design pressure approx. 0.55 bar: 0.52 bar hydrostatic at 5.25 m plus margin) for > 12 h continuous live broadcasting of underwater rugby matches.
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
  - Camera: Hikvision DS-2CD2086G2-IU/C (8 MP fixed mini bullet). Full details in [`camera_spec_hikvision_ds-2cd2086g2-iu.md`](camera_spec_hikvision_ds-2cd2086g2-iu.md).
  - **Key measured facts** (from the camera spec, section *Mechanical Specifications MEASURED*):
    - Main barrel envelope: Ø 68.0 mm at the front and rear ends, Ø 70.0 mm maximum at mid-length; core body length 89.56 mm; total length 98.3 mm including the cable hole (8 mm long, Ø 17.5 mm).
    - Weight: 365 g (main barrel, without pigtail).
    - Rear face: 3× Ø 6.5 mm screw holes (depth > 8 mm) — available for cradle retention and anti-rotation (decide and log).
    - Bracket mounting foot is removable. The factory pigtail connector is cut off and a standard
      8P8C RJ45 plug is crimped to the camera cable (T568B); the DC branch is cut and sealed
      (accepted).
    - Clearance behind the camera for cable connection and service loop: at least 5 cm, 10 cm
      preferred. The housing provides 112 mm.
  - Electrical power dissipation: max. 7.2 W (PoE) — see camera spec.
  - Disable the IR illuminator in the housing configuration to prevent internal flare.
  - Internal steady-state temperature must not exceed the camera's maximum rated operating temperature (+60 °C).
  - Optical path must remain free of internal condensation throughout a full > 12 h deployment in 26–28 °C water.
- **Interfaces & Cable Sealing:**
  - Network and power interface: A single 6.2 mm S/FTP PIMF cable carrying PoE (the sole external
    penetration). The external cable is punched down to a shielded tool-free keystone; the camera
    cable carries a crimped 8P8C RJ45 plug (T568B) that mates with the keystone. The external
    foil/drain is bonded at the keystone; shielding ends there.
  - Cable entry must seal reliably at the rated depth and duration without using potting compound or materials prone to viscoelastic cold-flow relaxation.
  - Must provide external mechanical strain relief capable of withstanding accidental axial pulls (from swimmers or line snags) without loading the internal RJ45 connection or breaking the hydrostatic seal.
- **Enclosure Architecture & Reliability:**
  - Must be re-openable for camera installation, inspection, and maintenance without destroying components; seals must be replaceable as wear parts.
  - Must minimize the number of sealed openings (penetrations and re-openable closures) to maximize reliability under pressure (favoring a single-opening front-access architecture where the optical viewport doubles as the service opening).
  - Internal volume must accommodate the camera assembly, the internal termination (keystone + RJ45
    plug), and condensation-management provision.
  - The complete assembly (housing, camera, mounting fixture, hardware) must have gentle positive net buoyancy (+200 g to +400 g) so it floats to the surface if detached.
- **Mounting & Articulation:**
  - the camer looks into the pool, the wall behind the rear, perpendicular to the axis.  
  - Pool wall attachment is done with a **dual-pad suction lifter**: 2× Ø 118 mm suction pads, lever actuation, aluminium body (standard off-the-shelf lifting tool). Attachment must remain non-destructive to smooth tiled pool walls, in horizontal and vertical orientations.
  - The design must cover the mechanical interface from the suction lifter to the articulation joint (adapter part, fastening), and must verify the holding force of the lever-actuated dual pads on submerged tiles (including grout lines under a pad) against the pull-off and shear loads of the complete assembly, with the buoyancy net lift acting as a constant pull-off load.
  - Repositionable and detachable underwater by a snorkeling operator; the lever release must be operable underwater with one hand.
  - Quick, single-handed 2-axis articulation (±45° horizontal and vertical) between the suction lifter and the housing that holds set pointing without creeping under buoyant static torque and water turbulence.
  - The suction lifter (aluminium body, pads) counts as part of the complete assembly: its mass and displaced volume must be included in the net buoyancy balance.
- **Build & Sourcing Constraints:**
  - Handheld tools only (saw, hand drill, cable crimper); no specialized machine shop access.
  - European/DIN metric standards; parts must be readily available from German/EU hardware stores or standard online suppliers.
  - Must strictly avoid custom-manufactured or bespoke order parts, prioritizing standard off-the-shelf catalog components.
  - If 3D printed parts are used internally, they must be orderable from online print services, use chlorine-resistant materials, and include parametric OpenSCAD source code.

---

### 2. Expected Deliverables

Please structure your response into the following clear, comprehensive deliverables.
Files must be markdown, no ASCII art; generate images for diagrams.

#### 1. Design Decisions Document (`design_decisions.md`)
Create a fresh document logging all concrete engineering choices made during the design phase (building on the requirements baseline in [`../requirements/requirements_decision.md`](../requirements/requirements_decision.md) without duplicating it):
- Evaluation and justification of chosen structural concepts (e.g. front-access single-opening vs. dual-opening, flanged vs. threaded interfaces).
- Selection and rationale for specific off-the-shelf catalog parts and metric standards.
- Sealing mechanisms, elastomer selections (e.g. EPDM), and clamping methods.
- Thermal dissipation and condensation management strategy.
- Mechanical strain relief design and ball-mount articulation stability under buoyant torques.
- Suction lifter wall attachment: selection of the dual-pad suction lifter (2× Ø 118 mm, lever actuation, aluminium body), the interface design to the articulation joint, pad material suitability for chlorinated pool water, and holding-force verification on submerged tiles.

#### 2. Mechanical Design & Engineering Sizing (OpenSCAD Model)

- Create OpenSCAD models for each required 3D printed part in the subfolder `model/`. Expected parts: the camera retention cradle (holds the intact Hikvision bullet barrel behind the front window; use the 3× Ø 6.5 mm rear screw holes for retention and anti-rotation if suitable) and the flange spacer ring of the front viewport stack (if required by the sealing design).
- OpenSCAD model parameters are all centralized in one `model/housing_params.scad` file.
- Create a full_assembly OpenSCAD model that shows a mockup of the housing, incl. a camera mockup, a mockup of the dual-pad suction lifter wall mount, and all required 3d printed parts.
- OpenSCAD models are the single source of truth for detailed layout, cut lengths, internal clearances, and assembly tolerances.
- Front viewport clamping flange and sealing details.
- Rear cap, cable gland mounting, external strain relief anchor, and internal termination (keystone
  + RJ45 plug) and cable run.
- **Formal Mass & Buoyancy Balance Table:** Detailed breakdown of all dry component masses vs. displaced exterior water volumes to mathematically prove the +200 g to +400 g net lift target.

#### 3. Scaled Technical Diagrams
OpenSCAD is the single source of truth for all diagrams. Render every diagram — the 3D system views and the detailed close-ups — as PNG images from the OpenSCAD models. For the close-ups, use zoomed camera positions and cross-sections of the relevant subassemblies in the `full_assembly` model. Provide a `model/render_views.sh` shell script that regenerates all PNG renders from the `.scad` sources, so the complete diagram set stays reproducible with one command. OpenSCAD is installed and accessible.

Diagrams are integrated into a diagrams.md deliverable with the following views:
- **Overall System View:**
  - Top view showing wall mount, articulation joint, and housing orientation.
  - Side cutaway cross-section showing camera placement (2–3 mm behind window), retention cradle, cable routing, desiccant compartment, and rear closure.
  - exploded assembly view
- **Detailed Close-Ups:**
  - Front optical port compression seal and clamping interface.
  - Rear cable gland, sealing interface, and external strain relief clamp.
  - Wall mount attachment (dual-pad suction lifter: pads on tiles, lever, interface adapter) and ball joint interface.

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

#### 6. 3D Print Materials & Settings
- Recommended print material (e.g. PETG, ASA, PA12) and print settings for each 3D printed part listed in deliverable 2 (camera retention cradle, flange spacer ring) for long-term pool water exposure.
- The OpenSCAD source code for these parts is covered by deliverable 2; do not duplicate it here.

#### 7. Verification & Quality Assurance Protocol
- Simple, low-risk pre-deployment testing procedure (e.g. weighted immersion with dry paper towel) to verify watertightness before risking camera hardware.
- Verification of the suction lifter attachment on the actual pool tiles: hold test with the complete assembly over the full deployment duration, pull-off behavior, and operator release/reposition procedure underwater.
- Maintenance, seal inspection, and field operation procedures, incl. suction pad inspection and replacement as a wear part.
```
