#!/usr/bin/env python3
"""
Generates the two NON-GEOMETRIC schematic diagrams (force paths / moments) for
the DIY underwater camera housing (rev. B) into cam-body-diy/design/diagrams/:

  1. rear_gland_detail.svg  - tapped-cap nylon cable gland + external strain relief
  2. wall_mount_detail.svg  - suction mount, ball joint, buoyancy moments

All GEOMETRY views (section, exploded, flange stack, cradle) are rendered from
the OpenSCAD models by render_views.sh, so dimensions cannot drift from the
models. Numbers quoted here come from mechanical_design.md section 5 (buoyancy
and moments); update them together.
"""

import os

OUTPUT_DIR = os.path.join(os.path.dirname(__file__), "diagrams")
os.makedirs(OUTPUT_DIR, exist_ok=True)

# Values from mechanical_design.md (rev. B, pipe 250 mm, clamp at z = -169.5 mm)
HOUSING_NET_LIFT_N = 10.7
HOUSING_BALL_MOMENT = 1.1      # N·m nose-down, clamp at rearmost position
BASE_BALL_MOMENT = "1.0–1.6"   # N·m for 90–150 mm arm reach
SYSTEM_NET_LIFT_G = "+372"

STYLE = "background:#ffffff; font-family:'Helvetica Neue', Arial, sans-serif;"
DEFS = """
  <defs>
    <pattern id="grid" width="20" height="20" patternUnits="userSpaceOnUse">
      <path d="M 20 0 L 0 0 0 20" fill="none" stroke="#f1f5f9" stroke-width="1"/>
    </pattern>
    <marker id="arr" viewBox="0 0 10 10" refX="6" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse">
      <path d="M 0 1 L 8 5 L 0 9 z" fill="#1e293b"/>
    </marker>
    <marker id="arr-red" viewBox="0 0 10 10" refX="6" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse">
      <path d="M 0 1 L 8 5 L 0 9 z" fill="#dc2626"/>
    </marker>
    <marker id="arr-blue" viewBox="0 0 10 10" refX="6" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse">
      <path d="M 0 1 L 8 5 L 0 9 z" fill="#2563eb"/>
    </marker>
  </defs>
  <rect width="100%" height="100%" fill="url(#grid)"/>
"""


def write(name, body):
    svg = f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 650" width="100%" height="100%" style="{STYLE}">{DEFS}{body}</svg>'
    with open(os.path.join(OUTPUT_DIR, name), "w") as f:
        f.write(svg)


def create_rear_gland_detail():
    body = """
  <text x="40" y="45" font-size="20" font-weight="bold" fill="#0f172a">REAR CABLE GLAND (TAPPED CAP) &amp; EXTERNAL STRAIN RELIEF</text>
  <text x="40" y="70" font-size="13" fill="#64748b">Schematic, not to scale | nylon M16×1.5 gland (4–8 mm) screwed into the tapped cap base, no locknut | single hull penetration</text>

  <g transform="translate(200, 110)">
    <rect x="-140" y="20" width="200" height="420" fill="#f0f9ff" stroke="#bae6fd"/>
    <text x="-40" y="235" font-size="13" fill="#0284c7" font-weight="bold" text-anchor="middle" transform="rotate(-90,-40,235)">POOL WATER (max. 0.55 bar)</text>
    <text x="430" y="235" font-size="13" fill="#64748b" font-weight="bold" text-anchor="middle" transform="rotate(90,430,235)">HOUSING INTERIOR (dry air + desiccant)</text>

    <!-- cap base, tapped M16x1.5 -->
    <rect x="60" y="20" width="50" height="420" fill="#334155" stroke="#0f172a" stroke-width="2"/>
    <text x="85" y="410" font-size="11" fill="#fff" font-weight="bold" text-anchor="middle" transform="rotate(-90,85,410)">KLEBEKAPPE BASE (≥ 8 mm, ⚠ measure)</text>
    <!-- thread engagement -->
    <rect x="60" y="142" width="50" height="36" fill="#94a3b8" stroke="#1e293b"/>
    <g stroke="#1e293b" stroke-width="1">
      <line x1="65" y1="142" x2="70" y2="178"/><line x1="75" y1="142" x2="80" y2="178"/>
      <line x1="85" y1="142" x2="90" y2="178"/><line x1="95" y1="142" x2="100" y2="178"/>
    </g>
    <!-- O-ring under hex -->
    <rect x="52" y="132" width="8" height="56" fill="#0f172a"/>
    <!-- gland hex body + dome nut (polyamide) -->
    <path d="M -20 130 L 52 130 L 52 190 L -20 190 Z" fill="#475569" stroke="#1e293b" stroke-width="2"/>
    <path d="M -60 140 L -20 134 L -20 186 L -60 180 Z" fill="#334155" stroke="#1e293b" stroke-width="2"/>
    <!-- seal insert clamping directly on the cable jacket -->
    <rect x="-55" y="150" width="45" height="20" fill="#0f172a"/>

    <!-- cable -->
    <line x1="-140" y1="300" x2="-110" y2="300" stroke="#2563eb" stroke-width="7"/>
    <path d="M -110 300 C -60 300, -60 160, -95 160" fill="none" stroke="#2563eb" stroke-width="7"/>
    <line x1="-95" y1="160" x2="130" y2="160" stroke="#2563eb" stroke-width="7"/>
    <path d="M 130 160 C 220 160, 220 280, 330 280" fill="none" stroke="#2563eb" stroke-width="6" stroke-dasharray="6,3"/>

    <!-- clamp ear + rubber-lined P-clip -->
    <rect x="-135" y="282" width="34" height="36" fill="#94a3b8" stroke="#334155" stroke-width="1.5"/>
    <circle cx="-118" cy="300" r="9" fill="none" stroke="#0f172a" stroke-width="4"/>
    <text x="-118" y="340" font-size="10" fill="#334155" font-weight="bold" text-anchor="middle">A4 CLAMP EAR</text>

    <!-- force -->
    <line x1="-240" y1="300" x2="-150" y2="300" stroke="#dc2626" stroke-width="4" marker-start="url(#arr-red)"/>

    <!-- callouts -->
    <line x1="10" y1="130" x2="10" y2="85" stroke="#1e293b" marker-start="url(#arr)"/>
    <text x="10" y="62" font-size="12" fill="#0f172a" font-weight="bold" text-anchor="middle">M16×1.5 nylon gland, IP68, clamping 4–8 mm</text>
    <text x="10" y="77" font-size="10" fill="#64748b" text-anchor="middle">Ø 6.2 cable mid-range, e.g. Schneider ISM71502; spares, replace yearly</text>

    <line x1="85" y1="178" x2="200" y2="215" stroke="#1e293b" marker-start="url(#arr)"/>
    <text x="205" y="212" font-size="11" fill="#0f172a" font-weight="bold">Hand-tapped M16×1.5 thread in cap base</text>
    <text x="205" y="226" font-size="10" fill="#64748b">no locknut, assembled from outside</text>

    <line x1="56" y1="132" x2="140" y2="100" stroke="#1e293b" marker-start="url(#arr)"/>
    <text x="145" y="100" font-size="11" fill="#0f172a">O-ring seals on the flat outer cap face</text>

    <line x1="-40" y1="150" x2="-90" y2="110" stroke="#1e293b" marker-start="url(#arr)"/>
    <text x="-230" y="105" font-size="11" fill="#0f172a" font-weight="bold">Insert seals directly on the jacket</text>
    <text x="-230" y="119" font-size="10" fill="#64748b">check dome nut before every deployment</text>

    <text x="-240" y="380" font-size="12" fill="#dc2626" font-weight="bold">Accidental pull (design case 200 N)</text>
    <text x="-240" y="396" font-size="10" fill="#475569">carried by rubber-lined A4 P-clip on the clamp ear bolt;</text>
    <text x="-240" y="410" font-size="10" fill="#475569">60–80 mm slack loop: gland sees no tension</text>
  </g>
"""
    write("rear_gland_detail.svg", body)


def create_wall_mount_detail():
    body = f"""
  <text x="40" y="45" font-size="20" font-weight="bold" fill="#0f172a">POOL WALL MOUNT, BALL JOINT &amp; BUOYANCY MOMENTS</text>
  <text x="40" y="70" font-size="13" fill="#64748b">Schematic, not to scale | dual suction lifter → 1" scuba balls + double clamp arm → A4 pipe clamp on exposed pipe</text>

  <g transform="translate(80, 120)">
    <!-- wall -->
    <rect x="0" y="0" width="28" height="430" fill="#e2e8f0" stroke="#94a3b8" stroke-width="2"/>
    <g stroke="#cbd5e1"><line x1="0" y1="107" x2="28" y2="107"/><line x1="0" y1="215" x2="28" y2="215"/><line x1="0" y1="322" x2="28" y2="322"/></g>
    <text x="14" y="215" font-size="11" fill="#64748b" font-weight="bold" text-anchor="middle" transform="rotate(-90,14,215)">TILED POOL WALL (grout lines!)</text>

    <!-- suction lifter -->
    <path d="M 28 40 L 50 58 L 50 150 L 28 168 Z" fill="#0f172a"/>
    <path d="M 28 262 L 50 280 L 50 372 L 28 390 Z" fill="#0f172a"/>
    <path d="M 50 90 L 100 120 L 100 310 L 50 340 Z" fill="#94a3b8" stroke="#334155" stroke-width="2"/>
    <circle cx="125" cy="215" r="13" fill="#cbd5e1" stroke="#0f172a" stroke-width="2"/>
    <rect x="100" y="209" width="14" height="12" fill="#475569"/>

    <!-- clamp arm -->
    <rect x="125" y="203" width="120" height="24" rx="12" fill="#334155" stroke="#0f172a" stroke-width="2"/>
    <circle cx="185" cy="215" r="14" fill="#dc2626"/>
    <circle cx="245" cy="215" r="13" fill="#cbd5e1" stroke="#0f172a" stroke-width="2"/>
    <rect x="245" y="209" width="22" height="12" fill="#475569"/>

    <!-- housing (side view, axis along X; window at right) -->
    <g transform="translate(267, 215)">
      <rect x="-30" y="-80" width="200" height="160" fill="#475569" stroke="#1e293b" stroke-width="2"/>   <!-- pipe -->
      <rect x="-95" y="-82" width="70" height="164" fill="#334155" stroke="#1e293b" stroke-width="2"/>   <!-- cap -->
      <rect x="-112" y="-10" width="17" height="20" fill="#cbd5e1" stroke="#475569"/>                    <!-- gland -->
      <rect x="170" y="-82" width="60" height="164" fill="#3f4652" stroke="#1e293b" stroke-width="2"/>   <!-- hub -->
      <rect x="230" y="-125" width="34" height="250" fill="#4b5563" stroke="#1e293b" stroke-width="2"/>  <!-- flange plate -->
      <rect x="264" y="-125" width="10" height="250" fill="#7dd3fc" fill-opacity="0.8" stroke="#0284c7" stroke-width="2"/>
      <rect x="-15" y="-86" width="30" height="172" fill="#cbd5e1" stroke="#334155" stroke-width="2"/>   <!-- A4 clamp -->
      <text x="0" y="104" font-size="10" fill="#1e293b" font-weight="bold" text-anchor="middle">A4 CLAMP (rearmost)</text>
      <text x="200" y="-92" font-size="10" fill="#1e293b" font-weight="bold" text-anchor="middle">FESTFLANSCH</text>
      <text x="282" y="-132" font-size="10" fill="#0284c7" font-weight="bold">PMMA</text>

      <!-- CoG / CoB markers (scaled positions: 0 = clamp) -->
      <line x1="132" y1="0" x2="132" y2="70" stroke="#dc2626" stroke-width="3" marker-end="url(#arr-red)"/>
      <circle cx="132" cy="0" r="6" fill="#dc2626"/>
      <text x="138" y="60" font-size="11" fill="#dc2626" font-weight="bold">CoG (≈ 97 mm ahead of clamp)</text>
      <line x1="80" y1="0" x2="80" y2="-75" stroke="#2563eb" stroke-width="3" marker-end="url(#arr-blue)"/>
      <circle cx="80" cy="0" r="6" fill="#2563eb"/>
      <text x="86" y="-60" font-size="11" fill="#2563eb" font-weight="bold">CoB (≈ 60 mm ahead of clamp)</text>
    </g>

    <!-- notes -->
    <g transform="translate(150, 420)">
      <text x="0" y="0" font-size="13" fill="#0f172a" font-weight="bold">Moments (housing horizontal, mechanical_design.md §5):</text>
      <text x="0" y="20" font-size="12" fill="#334155">• Housing-side net lift ≈ {HOUSING_NET_LIFT_N} N; complete system {SYSTEM_NET_LIFT_G} g (req. +200…+400 g)</text>
      <text x="0" y="38" font-size="12" fill="#334155">• Housing is nose-heavy → ≈ {HOUSING_BALL_MOMENT} N·m nose-down at the housing ball (clamp at rearmost position)</text>
      <text x="0" y="56" font-size="12" fill="#334155">• Base ball additionally sees lift × arm reach ≈ {BASE_BALL_MOMENT} N·m (wall vertical, arm horizontal)</text>
      <text x="0" y="74" font-size="12" fill="#dc2626" font-weight="bold">• ⚠ Measure real 1" clamp holding torque (spring scale at lever) — must exceed ≈ 3 N·m incl. turbulence margin</text>
    </g>
  </g>
"""
    write("wall_mount_detail.svg", body)


if __name__ == "__main__":
    create_rear_gland_detail()
    create_wall_mount_detail()
    print("Generated rear_gland_detail.svg and wall_mount_detail.svg in", OUTPUT_DIR)
