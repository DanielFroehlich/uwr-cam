# DIY Underwater Camera Housing (`cam-body-diy`)

This directory contains the complete specifications, mechanical designs, bill of materials, 3D printable cradle models, assembly guides, and verification protocols for building a robust, low-cost DIY underwater camera housing.

Designed specifically for **Underwater Rugby (UWR)** broadcasts in pools up to **5.25 m depth**, the housing encloses an intact Dahua 4K IP turret camera powered via Power over Ethernet (PoE).

---

## 📁 Directory Structure & Navigation

The directory is organized into **requirements** (solution-neutral specifications and decision records) and **design** (concrete engineering deliverables):

```
cam-body-diy/
├── README.md                           # This index document
├── requirements/                       # Requirements engineering & problem framing
│   ├── requirements.md                 # Functional & performance requirements (WHAT)
│   ├── requirements_decision.md        # First-principles analysis & architectural decisions
│   └── design_prompt.md                # Design brief & engineering deliverables specification
└── design/                             # Concrete mechanical engineering deliverables
    ├── design_decisions.md             # Detailed engineering design choices & torque derivations
    ├── mechanical_design.md            # Cut lengths, tolerances, clearances & buoyancy balance
    ├── diagrams.md                     # Technical schematics compilation with SVG previews
    ├── generate_diagrams.py            # Python generator script producing scaled SVG diagrams
    ├── diagrams/                       # Scaled vector SVG engineering schematics
    │   ├── system_overview.svg         # Overall cross-section & system layout
    │   ├── front_seal_detail.svg       # Viewport flange compression seal detail
    │   ├── rear_gland_detail.svg       # Cable gland penetration & strain relief detail
    │   ├── wall_mount_detail.svg       # Dual suction lifter & scuba ball joint detail
    │   ├── camera_cradle_detail.svg    # 3D retention cradle cross-section & packaging detail
    │   └── flange_washer_detail.svg    # Washer seating, edge web & clearance detail
    ├── bom.md                          # Metric Bill of Materials with EU supplier links (€254.40)
    ├── build_guide.md                  # Hand-tool step-by-step fabrication & assembly guide
    ├── camera_cradle.scad              # Parametric OpenSCAD model for internal retention cradle
    ├── flange_spacer_ring.scad         # Parametric OpenSCAD model for 17mm flange backing spacer ring
    └── qa_protocol.md                  # Pre-deployment immersion testing & game-day protocol
```

---

## 📑 Document Summaries

### Requirements Phase (`requirements/`)
- **[`requirements.md`](requirements/requirements.md)**: Specifies the solution-neutral functional and performance requirements: pool depth (5.25 m / 0.55 bar), optical performance (70°–80° underwater HFOV, no vignetting), single S/FTP cable interface, net positive buoyancy (+200 g to +400 g), and build constraints (hand tools, standard EU catalog parts).
- **[`requirements_decision.md`](requirements/requirements_decision.md)**: Records first-principles analysis using Elon Musk's 5-step engineering algorithm: flat 8 mm PMMA port vs. dome port (Snell's law refraction derivation), single front-access opening vs. dual-opening, mass/buoyancy envelope, and joint torque physics.
- **[`design_prompt.md`](requirements/design_prompt.md)**: Detailed prompt used to generate all mechanical engineering deliverables, with cross-references to the resulting documents in `design/`.

### Design Phase (`design/`)
- **[`design_decisions.md`](design/design_decisions.md)**: Logs the concrete mechanical design decisions: single front-access architecture, standard DIN EN ISO 1452 PVC-U 140 mm components, EPDM elastomer selection, first-principles derivation of flange tightening torque ($12\text{–}15\text{ N}\cdot\text{m}$), and external non-penetrating strain relief.
- **[`mechanical_design.md`](design/mechanical_design.md)**: Engineering sizing, tolerances, and the mathematical mass and buoyancy balance table proving $+255\text{ g}$ net positive lift when tuned with $200\text{ g}$ trim ballast.
- **[`diagrams.md`](design/diagrams.md)** & **[`generate_diagrams.py`](design/generate_diagrams.py)**: Scaled vector SVG technical schematics covering longitudinal cross-sections, compression flange seals, cable gland strain relief, pool wall suction mounting, the 3D-printed retention cradle cross-section, and the flange bolt washer seating detail.
- **[`bom.md`](design/bom.md)**: Complete 22-item metric Bill of Materials itemized with standard German/EU suppliers (MCM Systeme, Bauhaus, Hornbach, PVC-Welt, Amazon.de) totaling €254.40 for all housing hardware.
- **[`build_guide.md`](design/build_guide.md)**: Step-by-step hand-tool workshop guide from cutting and deburring PVC-U pipe, single rear cap hole drilling, solvent welding with Tangit, internal wiring, flange bolting star pattern, through suction mount assembly.
- **[`camera_cradle.scad`](design/camera_cradle.scad)**: Fully parametric OpenSCAD source code for the 3D-printed internal cradle holding the Dahua turret, 12 o'clock anti-rotation tab, desiccant pouch, and trim ballast weight (printable in PETG or PA12).
- **[`flange_spacer_ring.scad`](design/flange_spacer_ring.scad)**: Fully parametric OpenSCAD source code for the 3D-printed $17.0\text{ mm}$ rigid backing spacer ring supporting the PMMA disc over the collar step.
- **[`qa_protocol.md`](design/qa_protocol.md)**: Quality assurance protocols including benchtop low-risk immersion, full pool depth hydrostatic test (5.25 m / 12 h), thermal burn-in, seal maintenance intervals, and field deployment checklists.

---

## 📐 Key Specifications at a Glance

| Parameter | Specification | Reference |
| :--- | :--- | :--- |
| **Target Camera** | Dahua IPC-HDW5842TM-ASE-S3 (8MP 4K, 2.8 mm lens, PoE) | [`bom.md`](design/bom.md) |
| **Housing Body** | Metric PVC-U pressure pipe ($d_a = 140\text{ mm}$, PN10, cut length $160\text{ mm}$) | [`mechanical_design.md`](design/mechanical_design.md) |
| **Front Closure** | DN 125 PVC-U Losflansch + Bundbuchse + 17 mm spacer ring with 8× M16 V4A bolts ($14\text{ N}\cdot\text{m}$) | [`design_decisions.md`](design/design_decisions.md) |
| **Horizon Lock** | 12 o'clock radial indexing tab on cradle mating with Bundbuchse inner collar notch | [`mechanical_design.md`](design/mechanical_design.md) |
| **Optical Viewport** | Flat $\Phi 250\text{ mm} \times 8\text{ mm}$ cast PMMA disc (no distortion, 74° HFOV, 11 mm edge web) | [`diagrams.md`](design/diagrams.md) |
| **Primary Seal** | EPDM flat flange gasket DN 125 ($140 \times 192 \times 3\text{ mm}$, Shore A 65) | [`mechanical_design.md`](design/mechanical_design.md) |
| **Rear Closure** | Solvent-welded PVC-U Klebekappe 140 mm + centered IP68 M16 polyamide (Nylon) gland | [`design_decisions.md`](design/design_decisions.md) |
| **Strain Relief** | Non-penetrating cable loop secured to $\Phi 140\text{ mm}$ exterior pipe clamp | [`mechanical_design.md`](design/mechanical_design.md) |
| **Wall Attachment** | Dual-pad aluminum glass suction lifter ($> 70\text{ kg}$ holding force) | [`build_guide.md`](design/build_guide.md) |
| **Articulation** | 1-inch ($\Phi 25\text{ mm}$) marine scuba ball joint with EPDM friction O-rings | [`diagrams.md`](design/diagrams.md) |
| **Mass & Buoyancy** | Total mass $5,136\text{ g}$, displacement $5,391\text{ cm}^3$, net lift **$+255\text{ g}$** | [`mechanical_design.md`](design/mechanical_design.md) |
| **Thermal & Fogging** | Enclosed volume $2.3\text{ L}$, $20\text{ g}$ indicating silica gel pouch | [`qa_protocol.md`](design/qa_protocol.md) |
| **Hardware Cost** | **€254.40** (standard off-the-shelf catalog components) | [`bom.md`](design/bom.md) |
