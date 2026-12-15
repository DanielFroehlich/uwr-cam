# DIY Underwater Camera Housing (`cam-body-diy`)

Specifications, mechanical design, bill of materials, parametric OpenSCAD models, build guide and QA protocol for a low-cost DIY underwater camera housing.

It's designed for **Underwater Rugby (UWR)** broadcasts in pools up to **5.25 m deep**, and holds an intact 4K IP camera powered over Ethernet (PoE).

**Status Update:**
- **Hikvision DS-2CD2086G2 (Active):** Complete design deliverable set (d110 hull, rev. A). See [`design_Hikvision_DS-2CD2086G2/`](design_Hikvision_DS-2CD2086G2/). Open measurements are marked ⚠ in the documents and in `model/housing_params.scad`.
- **Dahua IPC-HDW5842 (Stopped):** The previous design (rev. B) was stopped because this camera went out of stock. The engineering deliverables remain preserved for reference in [`design_Dahua_IPC-HDW5842/`](design_Dahua_IPC-HDW5842/).

---

## Directory structure

```
cam-body-diy/
├── README.md                                  # This index
├── requirements/                              # Solution-neutral requirements & decision records
│   ├── requirements.md                        # Functional & performance requirements (WHAT)
│   ├── requirements_decision.md               # First-principles analysis & architecture decisions
│   └── design_prompt.md                       # Design brief used to start the design phase
├── design_Hikvision_DS-2CD2086G2/             # [ACTIVE] Engineering deliverables
│   ├── design_prompt.md                       # Design brief specific to the Hikvision camera
│   ├── camera_spec_hikvision_ds-2cd2086g2-iu.md # Camera technical specifications
│   ├── design_decisions.md                    # Decisions: d110 hull, pins, brass gland, buoyancy, mount
│   ├── mechanical_design.md                   # Dimensions, stack-up, clearances, buoyancy, moments
│   ├── diagrams.md                            # All views with key dimension tables
│   ├── bom.md                                 # Bill of materials, EU suppliers (≈ €232.62)
│   ├── build_guide.md                         # Hand-tool build guide + 3D print materials
│   ├── qa_protocol.md                         # Immersion/vacuum tests, maintenance, game-day checklist
│   └── model/
│       ├── housing_params.scad                # Shared parameters + design-rule asserts (single source of truth)
│       ├── camera_cradle.scad                 # 3D-printed camera cradle (integral retention pins)
│       ├── full_assembly.scad                 # Full assembly model incl. wall-mount mockup
│       ├── render_views.sh                    # Renders every diagram PNG from the SCAD models
│       └── renders/                           # Rendered geometry views (PNG)
└── design_Dahua_IPC-HDW5842/                  # [STOPPED] Legacy engineering deliverables
    ├── design_review.md                       # Mechanical review (findings F1–F16) + resolution status
    ├── design_decisions.md                    # Design decisions (rev. B changes marked)
    ├── mechanical_design.md                   # Dimensions, stack-up, clearances, buoyancy, moments
    ├── housing_params.scad                    # Shared parameters + design-rule asserts (single source of truth)
    ├── full_assembly.scad                     # Full assembly model (section / exploded views)
    ├── camera_cradle.scad                     # 3D-printed camera cradle (PETG / PA12)
    ├── render_views.sh                        # Renders the geometry PNGs from the SCAD models
    ├── renders/                               # Rendered geometry views (PNG)
    ├── generate_diagrams.py                   # Generates the force/moment schematics (SVG)
    ├── diagrams/                              # rear_gland_detail.svg, wall_mount_detail.svg
    ├── diagrams.md                            # All views with key dimension tables
    ├── bom.md                                 # Bill of materials, EU suppliers (≈ €264)
    ├── build_guide.md                         # Hand-tool build guide
    └── qa_protocol.md                         # Immersion tests, maintenance, game-day checklist
```

## Key specifications (Hikvision Design, rev. A)

| Parameter | Specification | Reference |
|---|---|---|
| Camera | Hikvision DS-2CD2086G2-IU/C (8 MP, 2.8 mm, PoE, microphone) | [bom.md](design_Hikvision_DS-2CD2086G2/bom.md) |
| Body | PVC-U pipe d110 × 4.2 (ID 101.6), **PVC-Welt AR0110.P10.001-01**, cut length **204 mm** (fixed by packing) | [mechanical_design.md](design_Hikvision_DS-2CD2086G2/mechanical_design.md) |
| Front closure | **PVC-U Festflansch d110/DN100** (PVC-Welt AF0704, overall 94 / socket 88) + **full-face EPDM gasket** EN 1514-1 FF DN100 + **8× M10×60 A4 at 8 N·m** | [design_decisions.md](design_Hikvision_DS-2CD2086G2/design_decisions.md) |
| Window | Flat cast PMMA Ø220 × 8 (≈ 76.4° underwater HFOV), fully backed by the flange face | [mechanical_design.md](design_Hikvision_DS-2CD2086G2/mechanical_design.md) |
| Rear closure | Solvent-welded flat **PVC-Welt Endkappe AF0819** (OD125, socket 61.5, base ≈11), **hand-tapped M16×1.5** for a **nickel-plated brass** IP68 gland, 4–8 mm (single penetration) | [design_decisions.md](design_Hikvision_DS-2CD2086G2/design_decisions.md) |
| Cradle | Printed spider cage (Ø99.6, **212 mm** with the PVC-Welt cap) with 3 **integral** anti-rotation pins into the camera rear holes (zero axial load), Ø70.4 centering ring on the stepped barrel, hard shoulder stop on the Ø68→Ø70 step, rear foam preload, legs captured window ↔ cap | [camera_cradle.scad](design_Hikvision_DS-2CD2086G2/model/camera_cradle.scad) |
| Termination | **DIGITUS Cat 6A shielded tool-free keystone + standard RJ45 plug** on the camera cable (T568B, 100 Mbit, PoE Mode A/B) | [design_decisions.md](design_Hikvision_DS-2CD2086G2/design_decisions.md) |
| Strain relief | Slack loop to a rubber-lined A4 P-clip on the lifter bar (wall is behind the housing) | [mechanical_design.md](design_Hikvision_DS-2CD2086G2/mechanical_design.md) |
| Mount | Wall **behind** the housing (camera looks into the pool). Dual-pad suction lifter (2× Ø118) → 1" balls + 150 mm double clamp arm → **V4A clamp (20 mm)** at the rear exposed pipe | [build_guide.md](design_Hikvision_DS-2CD2086G2/build_guide.md) |
| Buoyancy | System **≈ −1.05 kg at 204 mm: it SINKS** (requirement +200…+400 g waived, see D9). ⚠ Re-weigh the PVC-Welt flange/cap. **Recovery lanyard mandatory.** Overall length ≈ 254 mm | [mechanical_design.md](design_Hikvision_DS-2CD2086G2/mechanical_design.md) |
| Moments | ≈ 0.9 N·m net static at the housing ball. ⚠ Clamp holding torque to be measured (target ≥ 3 N·m) | [mechanical_design.md](design_Hikvision_DS-2CD2086G2/mechanical_design.md) |
| Fogging | ≈ 1.3 L air, 10 g indicating silica gel, IR disabled | [design_decisions.md](design_Hikvision_DS-2CD2086G2/design_decisions.md) |
| Cost | **≈ €232.62** housing and mount hardware (excluding camera) | [bom.md](design_Hikvision_DS-2CD2086G2/bom.md) |

## Key specifications (Legacy Dahua Design)

| Parameter | Specification | Reference |
|---|---|---|
| Camera | Dahua IPC-HDW5842TM-ASE-S3 (8 MP, 2.8 mm, PoE) | [bom.md](design_Dahua_IPC-HDW5842/bom.md) |
| Body | PVC-U pipe d140 × 5.4 (ID 129.2), MCM 03092361, cut length **≈ 250 mm** | [mechanical_design.md](design_Dahua_IPC-HDW5842/mechanical_design.md) |
| Front closure | **PVC-U Festflansch d140/DN125** (MCM 02230) + full-face EPDM gasket EN 1514-1 FF | [design_decisions.md](design_Dahua_IPC-HDW5842/design_decisions.md) |
| Window | Flat cast PMMA Ø250 × 8 | [mechanical_design.md](design_Dahua_IPC-HDW5842/mechanical_design.md) |
| Rear closure | Solvent-welded Klebekappe d140 (MCM 040712), nylon IP68 gland | [design_decisions.md](design_Dahua_IPC-HDW5842/design_decisions.md) |
| Cradle | Printed Ø126.6 sleeve, snap-in camera | [camera_cradle.scad](design_Dahua_IPC-HDW5842/camera_cradle.scad) |
| Mount | Dual-pad suction lifter → 1" scuba balls → A4 clamp | [build_guide.md](design_Dahua_IPC-HDW5842/build_guide.md) |
| Buoyancy | System +372 g at nominal 250 mm | [mechanical_design.md](design_Dahua_IPC-HDW5842/mechanical_design.md) |
| Cost | ≈ €264 housing and mount hardware (excluding camera) | [bom.md](design_Dahua_IPC-HDW5842/bom.md) |

## Regenerating views

**Hikvision design (active):**

```bash
cd design_Hikvision_DS-2CD2086G2/model
bash render_views.sh          # all diagram PNGs from the SCAD models (OpenSCAD on PATH)
```

**Legacy Dahua design:**

```bash
cd design_Dahua_IPC-HDW5842
bash render_views.sh          # geometry PNGs from the SCAD models (OpenSCAD on PATH)
python3 generate_diagrams.py  # force/moment SVG schematics
```
