# DIY Underwater Camera Housing (`cam-body-diy`)

Specifications, mechanical design, bill of materials, parametric OpenSCAD models, build guide and QA protocol for a low-cost DIY underwater camera housing.

It's designed for **Underwater Rugby (UWR)** broadcasts in pools up to **5.25 m deep**, and holds an intact 4K IP camera powered over Ethernet (PoE).

**Status Update:**
- **Hikvision DS-2CD2086G2 (Active):** We are currently designing a new housing based on this camera. See [`design_Hikvision_DS-2CD2086G2/`](design_Hikvision_DS-2CD2086G2/).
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
├── design_Hikvision_DS-2CD2086G2/             # [ACTIVE] New engineering deliverables
│   ├── design_prompt.md                       # Design brief specific to the Hikvision camera
│   └── camera_spec_hikvision_ds-2cd2086g2-iu.md # Camera technical specifications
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

## Key specifications (Legacy Dahua Design)

> **Note:** The specifications below refer to the legacy Dahua design. Specifications for the active Hikvision design are currently being drafted in [`design_Hikvision_DS-2CD2086G2/`](design_Hikvision_DS-2CD2086G2/).

| Parameter | Specification | Reference |
|---|---|---|
| Camera | Dahua IPC-HDW5842TM-ASE-S3 (8 MP, 2.8 mm, PoE) | [bom.md](design_Dahua_IPC-HDW5842/bom.md) |
| Body | PVC-U pipe d140 × 5.4 (ID 129.2), MCM 03092361, cut length **≈ 250 mm** (weigh-then-cut rule) | [mechanical_design.md](design_Dahua_IPC-HDW5842/mechanical_design.md) |
| Front closure | **PVC-U Festflansch d140/DN125** (MCM 02230) + **full-face EPDM gasket** EN 1514-1 FF + **8× M10×60 A4 at 8 N·m** | [design_decisions.md](design_Dahua_IPC-HDW5842/design_decisions.md) |
| Window | Flat cast PMMA Ø250 × 8 (74° underwater HFOV), fully backed by the flange face | [mechanical_design.md](design_Dahua_IPC-HDW5842/mechanical_design.md) |
| Rear closure | Solvent-welded Klebekappe d140 (MCM 040712), **hand-tapped M16×1.5** for a nylon IP68 gland, 4–8 mm (single penetration, no locknut) | [design_decisions.md](design_Dahua_IPC-HDW5842/design_decisions.md) |
| Cradle | Printed Ø126.6 sleeve with 3 flexible centering leaves (any bore 127.6–129.6), 3 legs (captured window ↔ cap by a 3 mm foam ring preload that also locks roll), snap-in camera. No anti-rotation tab or notch | [camera_cradle.scad](design_Dahua_IPC-HDW5842/camera_cradle.scad) |
| Strain relief | Slack loop + rubber-lined A4 P-clip on the A4 pipe clamp | [mechanical_design.md](design_Dahua_IPC-HDW5842/mechanical_design.md) |
| Mount | Dual-pad suction lifter → 1" scuba balls + double clamp arm → A4 clamp at the rear of the exposed pipe | [build_guide.md](design_Dahua_IPC-HDW5842/build_guide.md) |
| Buoyancy | System **+372 g** at nominal 250 mm (requirement +200…+400 g), no ballast; weigh-then-cut rule sets the final length | [mechanical_design.md](design_Dahua_IPC-HDW5842/mechanical_design.md) |
| Moments | ≈ 1.1 N·m at the housing ball, 1.0–1.6 N·m at the base ball. ⚠ Clamp holding torque to be measured | [mechanical_design.md](design_Dahua_IPC-HDW5842/mechanical_design.md) |
| Fogging | 3.4 L air, 10 g indicating silica gel | [design_decisions.md](design_Dahua_IPC-HDW5842/design_decisions.md) |
| Cost | **≈ €264** housing and mount hardware (excluding camera) | [bom.md](design_Dahua_IPC-HDW5842/bom.md) |

## Regenerating views (Legacy Dahua Design)

```bash
cd design_Dahua_IPC-HDW5842
bash render_views.sh          # geometry PNGs from the SCAD models (OpenSCAD on PATH)
python3 generate_diagrams.py  # force/moment SVG schematics
```
