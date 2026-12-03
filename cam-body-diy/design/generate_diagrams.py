#!/usr/bin/env python3
"""
Generates scaled technical SVG diagrams for DIY Underwater Camera Housing.
Outputs 6 SVG files into cam-body-diy/design/diagrams/:
1. system_overview.svg
2. front_seal_detail.svg
3. rear_gland_detail.svg
4. wall_mount_detail.svg
5. camera_cradle_detail.svg
6. flange_washer_detail.svg
"""

import os

OUTPUT_DIR = os.path.join(os.path.dirname(__file__), "diagrams")
os.makedirs(OUTPUT_DIR, exist_ok=True)


def create_system_overview():
    svg = """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1100 860" width="100%" height="100%" style="background:#ffffff; font-family:'Helvetica Neue', Arial, sans-serif;">
  <defs>
    <pattern id="grid" width="20" height="20" patternUnits="userSpaceOnUse">
      <path d="M 20 0 L 0 0 0 20" fill="none" stroke="#f0f3f6" stroke-width="1"/>
    </pattern>
    <marker id="arrow" viewBox="0 0 10 10" refX="6" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse">
      <path d="M 0 1 L 8 5 L 0 9 z" fill="#2c3e50"/>
    </marker>
    <marker id="arrow-blue" viewBox="0 0 10 10" refX="6" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse">
      <path d="M 0 1 L 8 5 L 0 9 z" fill="#2980b9"/>
    </marker>
    <linearGradient id="pvcGrad" x1="0%" y1="0%" x2="0%" y2="100%">
      <stop offset="0%" stop-color="#4a5568"/>
      <stop offset="100%" stop-color="#2d3748"/>
    </linearGradient>
    <linearGradient id="acrylicGrad" x1="0%" y1="0%" x2="100%" y2="0%">
      <stop offset="0%" stop-color="#cbeafe" stop-opacity="0.8"/>
      <stop offset="100%" stop-color="#93c5fd" stop-opacity="0.8"/>
    </linearGradient>
  </defs>

  <rect width="100%" height="100%" fill="url(#grid)" />

  <!-- Title & Headers -->
  <text x="40" y="45" font-size="22" font-weight="bold" fill="#1e293b">1. OVERALL SYSTEM TECHNICAL LAYOUT &amp; CROSS-SECTION</text>
  <text x="40" y="70" font-size="13" fill="#64748b">Scale: 1:2 (Approx) | Metric DIN PVC-U 140 mm System | Target: Dahua IPC-HDW5842TM-ASE-S3</text>

  <!-- ==================== SIDE CUTAWAY VIEW ==================== -->
  <g transform="translate(80, 100)">
    <!-- Header -->
    <text x="0" y="25" font-size="16" font-weight="bold" fill="#334155">SECTION A-A: LONGITUDINAL CUTAWAY CROSS-SECTION</text>

    <!-- Centerline -->
    <line x1="-30" y1="200" x2="680" y2="200" stroke="#ef4444" stroke-width="1.5" stroke-dasharray="16,4,4,4"/>
    <text x="690" y="204" font-size="12" fill="#ef4444" font-weight="bold">CL</text>

    <!-- REAR CAP (PVC Klebekappe 140 mm) -->
    <!-- Cap Outer Envelope: Length 92mm, OD 154mm (R=77mm -> y=123 to 277) -->
    <rect x="420" y="118" width="85" height="164" rx="12" fill="url(#pvcGrad)" stroke="#1e293b" stroke-width="2"/>
    <rect x="420" y="130" width="70" height="140" fill="#ffffff" stroke="#1e293b" stroke-width="1.5"/>

    <!-- MAIN PVC PIPE BODY (OD 140mm -> R=70mm -> y=130 to 270; ID 129.2mm -> wall=5.4mm -> y=135.4 to 264.6) -->
    <!-- Pipe Top Wall -->
    <rect x="180" y="130" width="310" height="11" fill="url(#pvcGrad)" stroke="#1e293b" stroke-width="1.5"/>
    <!-- Pipe Bottom Wall -->
    <rect x="180" y="259" width="310" height="11" fill="url(#pvcGrad)" stroke="#1e293b" stroke-width="1.5"/>

    <!-- CAST PMMA WINDOW DISC (8 mm thick, OD 250 mm -> y=75 to 325, matching Losflansch OD) -->
    <rect x="116" y="75" width="16" height="250" rx="2" fill="url(#acrylicGrad)" stroke="#0284c7" stroke-width="2"/>

    <!-- EPDM FLANGE GASKET (3 mm thick, 140 to 192 mm -> y=104 to 296, completely INSIDE bolt PCD y=95) -->
    <rect x="132" y="104" width="6" height="41" fill="#1e293b" stroke="#0f172a" stroke-width="1"/>
    <rect x="132" y="255" width="6" height="41" fill="#1e293b" stroke="#0f172a" stroke-width="1"/>

    <!-- FRONT BUNDBUCHSE (Collar OD 188 -> y=106 to 294, completely INSIDE bolt PCD y=95) -->
    <!-- Collar extends from 138 to 162. Socket extends to 238 -->
    <path d="M 138 106 L 162 106 L 162 130 L 238 130 L 238 141 L 162 141 L 162 145 L 138 145 Z" fill="url(#pvcGrad)" stroke="#1e293b" stroke-width="1.5"/>
    <path d="M 138 294 L 162 294 L 162 270 L 238 270 L 238 259 L 162 259 L 162 255 L 138 255 Z" fill="url(#pvcGrad)" stroke="#1e293b" stroke-width="1.5"/>

    <!-- LOSFLANSCH DN 125 (Backing Flange Ring BEHIND collar, OD 250 mm -> y=75 to 325, Thickness 24 mm) -->
    <path d="M 162 75 L 186 75 L 186 145 L 162 145 Z" fill="#94a3b8" stroke="#475569" stroke-width="1.5"/>
    <path d="M 162 255 L 186 255 L 186 325 L 162 325 Z" fill="#94a3b8" stroke="#475569" stroke-width="1.5"/>

    <!-- FLANGE BOLTS (M16 V4A Hex Bolts, PCD 210 -> y=95 and y=305) -->
    <!-- Top Bolt: Passes through PMMA, bypasses gasket & collar in free space, through Losflansch -->
    <rect x="110" y="90" width="80" height="10" fill="#cbd5e1" stroke="#334155" stroke-width="1.5"/>
    <rect x="98" y="86" width="12" height="18" fill="#64748b" stroke="#1e293b" stroke-width="1.5"/> <!-- Head -->
    <rect x="112" y="80" width="4" height="30" fill="#94a3b8"/> <!-- Front DIN 125A Washer OD 30mm -->
    <rect x="186" y="86" width="12" height="18" fill="#64748b" stroke="#1e293b" stroke-width="1.5"/> <!-- Nut -->
    <rect x="182" y="80" width="4" height="30" fill="#94a3b8"/> <!-- Rear DIN 125A Washer -->
    <!-- Bottom Bolt -->
    <rect x="110" y="300" width="80" height="10" fill="#cbd5e1" stroke="#334155" stroke-width="1.5"/>
    <rect x="98" y="296" width="12" height="18" fill="#64748b" stroke="#1e293b" stroke-width="1.5"/>
    <rect x="112" y="290" width="4" height="30" fill="#94a3b8"/>
    <rect x="186" y="296" width="12" height="18" fill="#64748b" stroke="#1e293b" stroke-width="1.5"/>
    <rect x="182" y="290" width="4" height="30" fill="#94a3b8"/>

    <!-- INTERNAL 3D PRINTED CRADLE (Amber/Gold) -->
    <path d="M 142 143 L 340 143 L 340 152 L 152 152 L 152 248 L 340 248 L 340 257 L 142 257 Z" fill="#fef3c7" stroke="#d97706" stroke-width="1.5"/>
    <!-- Cradle Desiccant Shelf below camera -->
    <rect x="230" y="240" width="110" height="17" fill="#fed7aa" stroke="#ea580c" stroke-width="1"/>
    <!-- Desiccant Pouch (20g silica) -->
    <rect x="240" y="242" width="70" height="12" rx="3" fill="#ffffff" stroke="#0284c7" stroke-width="1.5" stroke-dasharray="3,2"/>
    <text x="245" y="251" font-size="8" fill="#0284c7" font-weight="bold">SILICA GEL 20g</text>

    <!-- DAHUA CAMERA TURRET (IPC-HDW5842TM-ASE-S3) -->
    <!-- Turret Base / Ball Assembly: OD 121.9mm (y=139 to 261), Length 99mm (x=144 to 243) -->
    <g transform="translate(144, 139)">
      <!-- Spherical Core -->
      <path d="M 5 2 L 85 2 A 40 40 0 0 1 85 120 L 5 120 Z" fill="#334155" stroke="#0f172a" stroke-width="2"/>
      <!-- Turret Eyeball Center -->
      <circle cx="48" cy="61" r="46" fill="#1e293b" stroke="#475569" stroke-width="1.5"/>
      <!-- Camera Lens (2.8mm fixed) -->
      <circle cx="10" cy="61" r="14" fill="#0284c7" stroke="#38bdf8" stroke-width="2"/>
      <circle cx="10" cy="61" r="7" fill="#0c4a6e"/>
      <!-- IR / Light Sensor Ring -->
      <circle cx="12" cy="38" r="4" fill="#dc2626"/>
      <!-- Air Gap Line to Window (2.5 mm) -->
      <line x1="-2" y1="10" x2="-2" y2="110" stroke="#38bdf8" stroke-width="1" stroke-dasharray="2,2"/>
    </g>

    <!-- REAR CABLE GLAND (M16 Polyamide/Nylon IP68) -->
    <rect x="495" y="190" width="30" height="20" fill="#334155" stroke="#1e293b" stroke-width="1.5"/>
    <rect x="525" y="193" width="15" height="14" fill="#1e293b" stroke="#0f172a" stroke-width="1.5"/>
    <rect x="483" y="188" width="12" height="24" fill="#334155" stroke="#1e293b" stroke-width="1.5"/> <!-- Inner nut -->

    <!-- CABLE (6.2 mm S/FTP PIMF) -->
    <!-- External with Strain Relief Loop running forward to mounting clamp -->
    <path d="M 540 200 L 590 200 C 620 200, 620 240, 580 240 L 320 240" fill="none" stroke="#2563eb" stroke-width="4"/>
    <line x1="320" y1="240" x2="680" y2="240" stroke="#2563eb" stroke-width="4"/>
    <!-- Cable Ties strapping cable to 140mm Pipe Clamp (x=290 to 315) -->
    <rect x="295" y="235" width="6" height="15" rx="1" fill="#dc2626" stroke="#991b1b" stroke-width="1"/>
    <rect x="307" y="235" width="6" height="15" rx="1" fill="#dc2626" stroke="#991b1b" stroke-width="1"/>
    <!-- Internal Service Loop -->
    <path d="M 483 200 L 410 200 C 370 200, 370 170, 330 170 L 243 170" fill="none" stroke="#2563eb" stroke-width="3" stroke-dasharray="4,2"/>
    <!-- RJ45 Connector Plug -->
    <rect x="310" y="165" width="20" height="10" fill="#10b981" stroke="#047857" stroke-width="1"/>

    <!-- PIPE MOUNTING CLAMP & 1" BALL MOUNT -->
    <rect x="290" y="124" width="25" height="152" rx="4" fill="none" stroke="#475569" stroke-width="3"/>
    <!-- Ball Stud Base -->
    <rect x="295" y="276" width="15" height="18" fill="#475569" stroke="#1e293b" stroke-width="1.5"/>
    <circle cx="302" cy="302" r="10" fill="#0284c7" stroke="#0f172a" stroke-width="1.5"/>
    <circle cx="302" cy="302" r="9" fill="none" stroke="#ef4444" stroke-width="2"/> <!-- O-Ring -->

    <!-- LABELS & CALLOUTS -->
    <line x1="130" y1="75" x2="130" y2="40" stroke="#2c3e50" stroke-width="1" marker-start="url(#arrow)"/>
    <text x="80" y="32" font-size="12" fill="#1e293b" font-weight="bold">8 mm Cast PMMA Window (Φ 250 mm)</text>

    <line x1="139" y1="110" x2="200" y2="70" stroke="#2c3e50" stroke-width="1" marker-start="url(#arrow)"/>
    <text x="205" y="72" font-size="12" fill="#1e293b">DN 125 EPDM Gasket (3 mm)</text>

    <line x1="110" y1="75" x2="110" y2="50" stroke="#2c3e50" stroke-width="1" marker-start="url(#arrow)"/>
    <text x="10" y="55" font-size="12" fill="#1e293b">PVC Losflansch DN 125</text>

    <line x1="200" y1="180" x2="200" y2="105" stroke="#2c3e50" stroke-width="1" marker-start="url(#arrow)"/>
    <text x="205" y="105" font-size="12" fill="#1e293b" font-weight="bold">Dahua Turret Camera (Φ 122 mm)</text>

    <line x1="140" y1="200" x2="144" y2="200" stroke="#0284c7" stroke-width="1.5"/>
    <text x="125" y="215" font-size="10" fill="#0284c7" font-weight="bold">2.5 mm Air Gap</text>

    <line x1="302" y1="315" x2="302" y2="355" stroke="#2c3e50" stroke-width="1" marker-start="url(#arrow)"/>
    <text x="230" y="370" font-size="12" fill="#1e293b" font-weight="bold">1" Scuba Ball Mount (At Center of Buoyancy)</text>

    <line x1="510" y1="190" x2="510" y2="140" stroke="#2c3e50" stroke-width="1" marker-start="url(#arrow)"/>
    <text x="515" y="140" font-size="12" fill="#1e293b">M16 Nylon IP68 Gland (Sole Penetration)</text>

    <line x1="300" y1="250" x2="300" y2="290" stroke="#2c3e50" stroke-width="1" marker-start="url(#arrow)"/>
    <text x="310" y="295" font-size="11" fill="#dc2626" font-weight="bold">Cable Ties to Clamp (Zero Cap Holes)</text>

    <!-- DIMENSIONS -->
    <!-- Pipe cut length L=160 mm -->
    <line x1="180" y1="330" x2="490" y2="330" stroke="#64748b" stroke-width="1.5"/>
    <line x1="180" y1="322" x2="180" y2="338" stroke="#64748b" stroke-width="1.5"/>
    <line x1="490" y1="322" x2="490" y2="338" stroke="#64748b" stroke-width="1.5"/>
    <text x="310" y="348" font-size="12" fill="#475569" font-weight="bold">Pipe Cut Length = 160 mm</text>

    <!-- Overall Housing Length L=202 mm -->
    <line x1="122" y1="380" x2="505" y2="380" stroke="#1e293b" stroke-width="1.5"/>
    <line x1="122" y1="372" x2="122" y2="388" stroke="#1e293b" stroke-width="1.5"/>
    <line x1="505" y1="372" x2="505" y2="388" stroke="#1e293b" stroke-width="1.5"/>
    <text x="270" y="398" font-size="13" fill="#1e293b" font-weight="bold">Total Housing Length = 202 mm</text>
  </g>

  <!-- ==================== TOP VIEW (WALL MOUNT & ARTICULATION) ==================== -->
  <g transform="translate(80, 510)">
    <text x="0" y="25" font-size="16" font-weight="bold" fill="#334155">TOP VIEW: WALL MOUNT ATTACHMENT &amp; 2-AXIS ARTICULATION (±45°)</text>

    <!-- Tiled Pool Wall -->
    <rect x="0" y="45" width="25" height="210" fill="#e2e8f0" stroke="#94a3b8" stroke-width="1.5"/>
    <line x1="0" y1="95" x2="25" y2="95" stroke="#94a3b8" stroke-width="1"/>
    <line x1="0" y1="145" x2="25" y2="145" stroke="#94a3b8" stroke-width="1"/>
    <line x1="0" y1="195" x2="25" y2="195" stroke="#94a3b8" stroke-width="1"/>
    <text x="5" y="240" font-size="10" fill="#64748b" transform="rotate(-90, 5, 240)">POOL WALL</text>

    <!-- Dual-Pad Suction Lifter -->
    <!-- Suction Pad 1 -->
    <rect x="25" y="60" width="12" height="50" rx="3" fill="#0f172a" stroke="#000000" stroke-width="1.5"/>
    <!-- Suction Pad 2 -->
    <rect x="25" y="170" width="12" height="50" rx="3" fill="#0f172a" stroke="#000000" stroke-width="1.5"/>
    <!-- Rigid Aluminum Bridge / Handle -->
    <rect x="37" y="75" width="22" height="130" rx="4" fill="#94a3b8" stroke="#334155" stroke-width="2"/>
    <!-- Suction Levers -->
    <path d="M 40 85 L 65 70" stroke="#dc2626" stroke-width="3" stroke-linecap="round"/>
    <path d="M 40 195 L 65 210" stroke="#dc2626" stroke-width="3" stroke-linecap="round"/>

    <!-- Central M8 Base Ball (1-inch Scuba Ball) -->
    <rect x="59" y="133" width="15" height="14" fill="#475569" stroke="#1e293b" stroke-width="1.5"/>
    <circle cx="82" cy="140" r="10" fill="#0284c7" stroke="#0f172a" stroke-width="1.5"/>

    <!-- Articulating Clamp Arm (Rotated at +20 deg showing angle) -->
    <g transform="translate(82, 140) rotate(20)">
      <!-- Clamp Body Plates -->
      <path d="M 0 -12 L 65 -12 L 65 12 L 0 12 Z" fill="#334155" stroke="#0f172a" stroke-width="1.5"/>
      <!-- Center Tightening Wingscrew Knob -->
      <circle cx="32" cy="0" r="14" fill="#dc2626" stroke="#991b1b" stroke-width="1.5"/>
      <line x1="22" y1="0" x2="42" y2="0" stroke="#ffffff" stroke-width="3"/>
      <!-- Housing Ball Joint -->
      <circle cx="65" cy="0" r="10" fill="#0284c7" stroke="#0f172a" stroke-width="1.5"/>

      <!-- Camera Housing attached at Center of Buoyancy (Counter-rotated -20 deg to face into pool) -->
      <g transform="translate(65, 0) rotate(-20)">
        <!-- Clamp Bracket connecting ball to 140 mm pipe clamp -->
        <rect x="-8" y="0" width="16" height="16" fill="#475569" stroke="#1e293b" stroke-width="1.5"/>

        <!-- 140 mm Heavy-Duty Pipe Clamp (At Longitudinal Center of Buoyancy) -->
        <rect x="-8" y="16" width="16" height="66" rx="3" fill="#64748b" stroke="#1e293b" stroke-width="2"/>
        <line x1="0" y1="16" x2="0" y2="-12" stroke="#dc2626" stroke-width="1.5" marker-start="url(#arrow)"/>
        <text x="0" y="-18" font-size="11" fill="#dc2626" font-weight="bold" text-anchor="middle">Clamp at Center of Buoyancy (Zero Pitch Lever Arm)</text>

        <!-- Housing Body (Longitudinal axis horizontal, centered on clamp) -->
        <!-- Main PVC-U Pipe Cylinder -->
        <rect x="-55" y="21" width="105" height="56" rx="4" fill="#4a5568" stroke="#1e293b" stroke-width="2"/>

        <!-- Rear PVC-U Klebekappe (Faces Pool Wall / Left) -->
        <rect x="-70" y="19" width="15" height="60" rx="3" fill="#334155" stroke="#1e293b" stroke-width="1.5"/>
        <!-- Rear M16 Cable Gland -->
        <rect x="-85" y="41" width="15" height="16" fill="#f59e0b" stroke="#b45309" stroke-width="1.5"/>
        <!-- External Strain Relief Cable Loop -->
        <path d="M -85 49 L -105 49 C -120 49, -120 16, -75 16 L -8 16" fill="none" stroke="#2563eb" stroke-width="3"/>
        <rect x="-6" y="12" width="4" height="8" rx="1" fill="#dc2626"/>
        <rect x="2" y="12" width="4" height="8" rx="1" fill="#dc2626"/>

        <!-- Front PVC Bundbuchse & Losflansch Flange (Faces Into Pool / Right) -->
        <rect x="50" y="14" width="16" height="70" rx="3" fill="#94a3b8" stroke="#334155" stroke-width="1.5"/>
        <!-- Front 8 mm Cast PMMA Optical Window Disc -->
        <rect x="66" y="14" width="6" height="70" rx="2" fill="url(#acrylicGrad)" stroke="#0284c7" stroke-width="1.5"/>

        <!-- Internal Dahua Eyeball Turret (Facing Right into Pool) -->
        <circle cx="32" cy="49" r="18" fill="#1e293b" stroke="#64748b" stroke-width="1.5" stroke-dasharray="3,2"/>
        <rect x="44" y="42" width="6" height="14" rx="2" fill="#0284c7"/>

        <!-- Field of View Cone (74° Underwater HFOV: Points OUTWARD into pool to the RIGHT) -->
        <path d="M 72 49 L 240 -76 L 240 174 Z" fill="#38bdf8" fill-opacity="0.15" stroke="#0284c7" stroke-width="1.5" stroke-dasharray="4,2"/>
        <text x="140" y="44" font-size="12" fill="#0284c7" font-weight="bold">74° Underwater HFOV</text>
        <text x="140" y="58" font-size="10" fill="#0284c7">(Viewing Area Into Pool)</text>
      </g>
    </g>

    <!-- Articulation Arc Indicator -->
    <path d="M 160 90 A 85 85 0 0 1 160 215" fill="none" stroke="#2563eb" stroke-width="2" stroke-dasharray="4,3"/>
    <text x="175" y="240" font-size="13" fill="#2563eb" font-weight="bold">±45° Horizontal &amp; Vertical Travel</text>
    <text x="175" y="258" font-size="11" fill="#64748b">Toolless Single-Handed Wingscrew Quick Lock</text>
  </g>
</svg>
"""
    with open(os.path.join(OUTPUT_DIR, "system_overview.svg"), "w") as f:
        f.write(svg.strip())


def create_front_seal_detail():
    svg = """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 650" width="100%" height="100%" style="background:#ffffff; font-family:'Helvetica Neue', Arial, sans-serif;">
  <defs>
    <pattern id="grid2" width="20" height="20" patternUnits="userSpaceOnUse">
      <path d="M 20 0 L 0 0 0 20" fill="none" stroke="#f1f5f9" stroke-width="1"/>
    </pattern>
    <marker id="arr" viewBox="0 0 10 10" refX="6" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse">
      <path d="M 0 1 L 8 5 L 0 9 z" fill="#1e293b"/>
    </marker>
    <linearGradient id="pvcGrad2" x1="0%" y1="0%" x2="0%" y2="100%">
      <stop offset="0%" stop-color="#475569"/>
      <stop offset="100%" stop-color="#334155"/>
    </linearGradient>
    <linearGradient id="pmmaGrad" x1="0%" y1="0%" x2="100%" y2="0%">
      <stop offset="0%" stop-color="#bae6fd"/>
      <stop offset="100%" stop-color="#7dd3fc"/>
    </linearGradient>
  </defs>

  <rect width="100%" height="100%" fill="url(#grid2)"/>

  <!-- Title -->
  <text x="40" y="45" font-size="20" font-weight="bold" fill="#0f172a">2. FRONT OPTICAL PORT COMPRESSION SEAL DETAIL</text>
  <text x="40" y="70" font-size="13" fill="#64748b">Scale: 2:1 (Enlarged Detail) | Metric DN 125 Flange Clamp Stack | Hydrostatic Rating ≥ 0.55 bar</text>

  <g transform="translate(180, 0)">
    <!-- Water Side Label -->
    <rect x="-150" y="140" width="100" height="380" fill="#f0f9ff" stroke="#bae6fd" stroke-width="1"/>
    <text x="-100" y="330" font-size="14" fill="#0284c7" font-weight="bold" text-anchor="middle" transform="rotate(-90, -100, 330)">SUBMERGED POOL WATER (0.55 BAR)</text>

    <!-- Interior Air Side Label -->
    <text x="500" y="330" font-size="14" fill="#64748b" font-weight="bold" text-anchor="middle" transform="rotate(90, 500, 330)">HOUSING INTERIOR (1.0 BAR DRY AIR)</text>

    <!-- 1. BOLT & WASHERS (FRONT) -->
    <!-- Bolt Centerline PCD 210 mm -->
    <line x1="-50" y1="200" x2="550" y2="200" stroke="#dc2626" stroke-width="1.5" stroke-dasharray="8,4"/>
    <rect x="40" y="180" width="48" height="40" rx="3" fill="#94a3b8" stroke="#1e293b" stroke-width="2"/> <!-- M16 Head -->
    <rect x="88" y="125" width="12" height="150" rx="2" fill="#cbd5e1" stroke="#334155" stroke-width="2"/> <!-- Front Washer -->
    <rect x="100" y="125" width="4" height="150" fill="#0f172a"/> <!-- EPDM Protective Washer -->
    <rect x="88" y="192" width="360" height="16" fill="#e2e8f0" stroke="#475569" stroke-width="1.5"/> <!-- Bolt Shaft -->

    <!-- 2. CAST PMMA OPTICAL WINDOW -->
    <!-- OD 250, matches Losflansch OD exactly at y=95 -->
    <path d="M 104 95 L 136 95 L 136 600 L 104 600 Z" fill="url(#pmmaGrad)" stroke="#0284c7" stroke-width="2"/>
    <rect x="104" y="191" width="32" height="18" fill="#ffffff"/> <!-- Hole for bolt -->
    <text x="120" y="550" font-size="12" fill="#0369a1" font-weight="bold" text-anchor="middle" transform="rotate(-90, 120, 550)">8.0 mm CAST PMMA WINDOW (OD Φ 250 mm)</text>

    <!-- 3. PRIMARY EPDM FLANGE GASKET DN 125 -->
    <!-- OD 192, ID 140 (Entirely below/inside the bolt PCD!) -->
    <rect x="136" y="227" width="12" height="117" fill="#1e293b" stroke="#0f172a" stroke-width="2"/>

    <!-- 4. PVC-U BUNDBUCHSE 140 mm (Fixed Flanged Collar) -->
    <!-- OD 188. Bolt at Y=208 completely bypasses it! -->
    <path d="M 148 233 L 220 233 L 220 284 L 400 284 L 400 344 L 148 344 Z" fill="url(#pvcGrad2)" stroke="#1e293b" stroke-width="2"/>
    <!-- Serrated Grooves on face -->
    <line x1="148" y1="250" x2="148" y2="260" stroke="#f8fafc" stroke-width="1.5"/>
    <line x1="148" y1="280" x2="148" y2="290" stroke="#f8fafc" stroke-width="1.5"/>
    <text x="170" y="280" font-size="11" fill="#ffffff" font-weight="bold" text-anchor="middle" transform="rotate(-90, 170, 280)">BUNDBUCHSE</text>

    <!-- 5. PVC-U PIPE BODY (da=140 mm) -->
    <rect x="220" y="318" width="280" height="26" fill="#334155" stroke="#1e293b" stroke-width="1.5"/>
    <text x="350" y="335" font-size="11" fill="#f8fafc" font-weight="bold">PVC PIPE (s = 5.4 mm)</text>

    <!-- 6. 3D-PRINTED FLANGE BACKING SPACER RING (Thickness 17 mm, OD 250, ID 194) -->
    <!-- Sits between PMMA disc / buffer washer and Losflansch, bridging the collar step -->
    <path d="M 152 95 L 220 95 L 220 233 L 152 233 Z" fill="#64748b" stroke="#1e293b" stroke-width="2"/>
    <rect x="152" y="191" width="68" height="18" fill="#ffffff"/> <!-- Hole for bolt -->
    <text x="186" y="145" font-size="10" fill="#ffffff" font-weight="bold" text-anchor="middle" transform="rotate(-90, 186, 145)">17 mm SPACER RING</text>

    <!-- 7. REAR EPDM BUFFER WASHER (3.0 mm, OD 30 mm, seated on bolt between PMMA & spacer) -->
    <rect x="136" y="125" width="16" height="150" fill="#0f172a" stroke="#000000" stroke-width="1"/>

    <!-- 8. LOSFLANSCH DN 125 (Backing Ring) -->
    <!-- Sits behind collar, OD 250 -->
    <path d="M 220 95 L 316 95 L 316 284 L 220 284 Z" fill="#94a3b8" stroke="#334155" stroke-width="2"/>
    <rect x="220" y="191" width="96" height="18" fill="#ffffff"/> <!-- Hole for bolt -->
    <text x="268" y="145" font-size="11" fill="#1e293b" font-weight="bold" text-anchor="middle" transform="rotate(-90, 268, 145)">LOSFLANSCH DN 125</text>

    <!-- 9. REAR WASHER & NYLON LOCKNUT -->
    <rect x="316" y="125" width="12" height="150" rx="2" fill="#cbd5e1" stroke="#334155" stroke-width="2"/>
    <rect x="328" y="180" width="36" height="40" rx="2" fill="#94a3b8" stroke="#1e293b" stroke-width="2"/>
    <circle cx="355" cy="200" r="4" fill="#2563eb"/> <!-- Nylon ring -->

    <!-- CALLOUT ANNOTATIONS -->
    <line x1="64" y1="180" x2="64" y2="80" stroke="#1e293b" stroke-width="1" marker-start="url(#arr)"/>
    <text x="64" y="65" font-size="12" fill="#0f172a" font-weight="bold" text-anchor="middle">8x M16 x 80 mm V4A Bolts</text>

    <line x1="120" y1="95" x2="120" y2="50" stroke="#0284c7" stroke-width="1.5" marker-start="url(#arr)"/>
    <text x="120" y="35" font-size="12" fill="#0284c7" font-weight="bold" text-anchor="middle">8 mm PMMA Disc (OD Φ 250 mm)</text>

    <line x1="144" y1="125" x2="144" y2="70" stroke="#1e293b" stroke-width="1" marker-start="url(#arr)"/>
    <text x="144" y="55" font-size="10" fill="#0f172a" font-weight="bold" text-anchor="middle">Rear EPDM Buffer</text>

    <line x1="186" y1="95" x2="186" y2="35" stroke="#1e293b" stroke-width="1" marker-start="url(#arr)"/>
    <text x="186" y="20" font-size="11" fill="#0f172a" font-weight="bold" text-anchor="middle">17 mm Spacer Ring</text>

    <line x1="142" y1="240" x2="60" y2="400" stroke="#1e293b" stroke-width="1.5" marker-start="url(#arr)"/>
    <text x="60" y="415" font-size="12" fill="#0f172a" font-weight="bold">Primary IBC Seal: EPDM Gasket DN 125</text>

    <line x1="268" y1="95" x2="268" y2="50" stroke="#1e293b" stroke-width="1" marker-start="url(#arr)"/>
    <text x="268" y="35" font-size="12" fill="#0f172a" font-weight="bold" text-anchor="middle">Losflansch (Backing Ring)</text>

    <!-- Optical Aperture Clear Arrow -->
    <line x1="104" y1="520" x2="350" y2="520" stroke="#0284c7" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)"/>
    <text x="227" y="540" font-size="12" fill="#0284c7" font-weight="bold" text-anchor="middle">CLEAR OPTICAL APERTURE = Φ 140 mm</text>
  </g>
</svg>
"""
    with open(os.path.join(OUTPUT_DIR, "front_seal_detail.svg"), "w") as f:
        f.write(svg.strip())


def create_rear_gland_detail():
    svg = """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 650" width="100%" height="100%" style="background:#ffffff; font-family:'Helvetica Neue', Arial, sans-serif;">
  <defs>
    <pattern id="grid3" width="20" height="20" patternUnits="userSpaceOnUse">
      <path d="M 20 0 L 0 0 0 20" fill="none" stroke="#f8fafc" stroke-width="1"/>
    </pattern>
    <marker id="arr2" viewBox="0 0 10 10" refX="6" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse">
      <path d="M 0 1 L 8 5 L 0 9 z" fill="#1e293b"/>
    </marker>
    <marker id="arr-red" viewBox="0 0 10 10" refX="6" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse">
      <path d="M 0 1 L 8 5 L 0 9 z" fill="#ef4444"/>
    </marker>
  </defs>

  <rect width="100%" height="100%" fill="url(#grid3)"/>

  <!-- Title -->
  <text x="40" y="45" font-size="20" font-weight="bold" fill="#0f172a">3. REAR CABLE GLAND SEALING &amp; EXTERNAL STRAIN RELIEF DETAIL</text>
  <text x="40" y="70" font-size="13" fill="#64748b">Scale: 2:1 | Polyamide (Nylon PA66) M16x1.5 (IP68 / 5 bar) | Decoupled Mechanical Tension Anchor</text>

  <g transform="translate(180, 110)">
    <!-- Pool Water Side -->
    <rect x="-120" y="20" width="180" height="420" fill="#f0f9ff" stroke="#bae6fd" stroke-width="1"/>
    <text x="-30" y="230" font-size="14" fill="#0284c7" font-weight="bold" text-anchor="middle" transform="rotate(-90, -30, 230)">POOL WATER (0.55 BAR HYDROSTATIC HEAD)</text>

    <!-- Interior Side -->
    <text x="420" y="230" font-size="14" fill="#64748b" font-weight="bold" text-anchor="middle" transform="rotate(90, 420, 230)">HOUSING INTERIOR (DRY ATMOSPHERE)</text>

    <!-- REAR PVC-U END CAP (Klebekappe 140 mm) -->
    <!-- Cap End Wall: 10 mm thick (x=60 to 110), Height: from y=20 to 440 -->
    <path d="M 60 20 L 110 20 L 110 440 L 60 440 Z" fill="#334155" stroke="#0f172a" stroke-width="2"/>
    <text x="85" y="400" font-size="12" fill="#ffffff" font-weight="bold" text-anchor="middle" transform="rotate(-90, 85, 400)">PVC-KLEBEKAPPE END WALL (10 mm)</text>

    <!-- Center Through-Hole (Φ 16.5 mm, y=140 to 180) -->
    <rect x="60" y="140" width="50" height="40" fill="#ffffff" stroke="#1e293b" stroke-width="1.5"/>

    <!-- M16 NYLON CABLE GLAND ASSEMBLY -->
    <!-- Gland Outer Body (Nylon PA66) -->
    <path d="M -20 135 L 60 135 L 60 185 L -20 185 L -35 175 L -35 145 Z" fill="#334155" stroke="#1e293b" stroke-width="2"/>
    <!-- Outer Compression Dome Nut -->
    <rect x="-55" y="140" width="20" height="40" rx="3" fill="#1e293b" stroke="#0f172a" stroke-width="1.5"/>
    <!-- Captive EPDM Sealing Washer (Outer Seal) -->
    <rect x="52" y="130" width="8" height="60" fill="#0f172a" stroke="#000000" stroke-width="1"/>
    <!-- Internal Thread Shank Passing Through Cap -->
    <rect x="60" y="142" width="65" height="36" fill="#475569" stroke="#1e293b" stroke-width="1.5"/>
    <!-- Internal Nylon Locknut -->
    <rect x="110" y="132" width="12" height="56" rx="2" fill="#334155" stroke="#1e293b" stroke-width="1.5"/>

    <!-- Internal Rubber Sealing Insert (EPDM / Chloroprene) Clamping Cable -->
    <rect x="-25" y="148" width="30" height="24" fill="#1e293b" stroke="#0f172a" stroke-width="1"/>

    <!-- S/FTP NETWORK CABLE (Φ 6.2 mm) -->
    <!-- Outer Cable Coming from Pool -->
    <line x1="-120" y1="290" x2="-20" y2="290" stroke="#2563eb" stroke-width="7"/>
    <!-- Cable Strain Relief Arc looping toward external pipe clamp -->
    <path d="M -20 290 C 20 290, 20 160, -55 160" fill="none" stroke="#2563eb" stroke-width="7"/>
    <!-- Cable Inside Gland Body -->
    <line x1="-55" y1="160" x2="135" y2="160" stroke="#2563eb" stroke-width="7"/>
    <!-- Cable Extending into Housing -->
    <path d="M 135 160 C 220 160, 220 260, 320 260" fill="none" stroke="#2563eb" stroke-width="6" stroke-dasharray="6,2"/>

    <!-- EXTERNAL STRAIN RELIEF: CABLE TIES TO MOUNTING CLAMP (NO HOLES IN CAP) -->
    <!-- Cable Clamp Ear / Pipe Clamp Body on Pipe (Represented schematically) -->
    <rect x="-60" y="275" width="30" height="30" fill="#475569" stroke="#1e293b" stroke-width="1.5"/>
    <text x="-45" y="270" font-size="10" fill="#334155" font-weight="bold" text-anchor="middle">140 mm CLAMP</text>
    <!-- Heavy Duty Cable Ties (Red) strapping cable to clamp -->
    <rect x="-55" y="282" width="6" height="20" rx="1" fill="#dc2626" stroke="#991b1b" stroke-width="1"/>
    <rect x="-42" y="282" width="6" height="20" rx="1" fill="#dc2626" stroke="#991b1b" stroke-width="1"/>

    <!-- FORCE VECTORS & DECOUPLING PRINCIPLE -->
    <!-- Red Tension Pull Arrow -->
    <line x1="-110" y1="320" x2="-40" y2="320" stroke="#ef4444" stroke-width="4" marker-end="url(#arr-red)"/>
    <text x="-120" y="345" font-size="12" fill="#ef4444" font-weight="bold">ACCIDENTAL EXTERNAL PULL (Up to 200 N)</text>
    <text x="-120" y="360" font-size="10" fill="#64748b">(Swimmers, ball strikes, snagged lines)</text>

    <!-- Force Shunted to External Clamp -->
    <path d="M -50 290 L -50 320" stroke="#ef4444" stroke-width="2" stroke-dasharray="3,2"/>
    <text x="-35" y="380" font-size="11" fill="#ef4444" font-weight="bold">100% Tension Shunted to Pipe Clamp</text>

    <!-- Solid End Cap Callout: ZERO EXTRA HOLES -->
    <rect x="65" y="240" width="180" height="45" rx="4" fill="#ecfdf5" stroke="#059669" stroke-width="1.5"/>
    <text x="155" y="258" font-size="11" fill="#047857" font-weight="bold" text-anchor="middle">100% SOLID REAR CAP</text>
    <text x="155" y="274" font-size="10" fill="#065f46" text-anchor="middle">Zero Extra Holes / Zero Redundant Seals</text>

    <!-- Zero Tension Zone on Gland -->
    <circle cx="-15" cy="160" r="18" fill="none" stroke="#10b981" stroke-width="2" stroke-dasharray="3,2"/>
    <text x="-25" y="115" font-size="11" fill="#10b981" font-weight="bold">ZERO TENSION ZONE</text>
    <text x="-25" y="128" font-size="10" fill="#047857">Seal Remains 100% Watertight</text>

    <!-- ANNOTATIONS -->
    <!-- Nylon Gland Callout -->
    <line x1="-10" y1="135" x2="-10" y2="80" stroke="#1e293b" stroke-width="1.2" marker-start="url(#arr2)"/>
    <text x="-10" y="65" font-size="12" fill="#0f172a" font-weight="bold" text-anchor="middle">M16 x 1.5 Polyamide (Nylon PA66) Gland</text>
    <text x="-10" y="78" font-size="10" fill="#64748b" text-anchor="middle">IP68 Rated to 5 bar (Sole External Penetration)</text>

    <!-- Captive Washer -->
    <line x1="56" y1="130" x2="56" y2="80" stroke="#1e293b" stroke-width="1" marker-start="url(#arr2)"/>
    <text x="60" y="65" font-size="11" fill="#0f172a">Captive EPDM Sealing Washer</text>

    <!-- Locknut -->
    <line x1="116" y1="132" x2="160" y2="80" stroke="#1e293b" stroke-width="1" marker-start="url(#arr2)"/>
    <text x="165" y="80" font-size="11" fill="#0f172a">M16 Nylon Hex Locknut (Inside)</text>

    <!-- Cable Ties Callout -->
    <line x1="-45" y1="290" x2="-45" y2="400" stroke="#1e293b" stroke-width="1.2" marker-start="url(#arr2)"/>
    <text x="-45" y="415" font-size="12" fill="#1e293b" font-weight="bold">Heavy-Duty Cable Ties (PA12 / Stainless)</text>
    <text x="-45" y="430" font-size="10" fill="#64748b">Strapped to external 140 mm mounting bracket</text>
  </g>
</svg>
"""
    with open(os.path.join(OUTPUT_DIR, "rear_gland_detail.svg"), "w") as f:
        f.write(svg.strip())


def create_wall_mount_detail():
    svg = """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 650" width="100%" height="100%" style="background:#ffffff; font-family:'Helvetica Neue', Arial, sans-serif;">
  <defs>
    <pattern id="grid4" width="20" height="20" patternUnits="userSpaceOnUse">
      <path d="M 20 0 L 0 0 0 20" fill="none" stroke="#f8fafc" stroke-width="1"/>
    </pattern>
    <marker id="arr3" viewBox="0 0 10 10" refX="6" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse">
      <path d="M 0 1 L 8 5 L 0 9 z" fill="#1e293b"/>
    </marker>
  </defs>

  <rect width="100%" height="100%" fill="url(#grid4)"/>

  <!-- Title -->
  <text x="40" y="45" font-size="20" font-weight="bold" fill="#0f172a">4. POOL WALL SUCTION MOUNT &amp; 1-INCH SCUBA BALL JOINT</text>
  <text x="40" y="70" font-size="13" fill="#64748b">Scale: 1:2 | Heavy-Duty Dual Suction Lifter | Underwater Articulation &amp; Anti-Creep Friction Grip</text>

  <g transform="translate(100, 110)">
    <!-- Tiled Pool Wall -->
    <rect x="0" y="20" width="30" height="420" fill="#e2e8f0" stroke="#94a3b8" stroke-width="2"/>
    <line x1="0" y1="120" x2="30" y2="120" stroke="#cbd5e1" stroke-width="1.5"/>
    <line x1="0" y1="220" x2="30" y2="220" stroke="#cbd5e1" stroke-width="1.5"/>
    <line x1="0" y1="320" x2="30" y2="320" stroke="#cbd5e1" stroke-width="1.5"/>
    <text x="12" y="240" font-size="12" fill="#64748b" font-weight="bold" text-anchor="middle" transform="rotate(-90, 12, 240)">SMOOTH CERAMIC POOL TILES</text>

    <!-- Top Suction Pad (Φ 118 mm) -->
    <path d="M 30 50 L 55 70 L 55 130 L 30 150 Z" fill="#0f172a" stroke="#000000" stroke-width="2"/>
    <text x="45" y="100" font-size="10" fill="#ffffff" font-weight="bold" transform="rotate(-90, 45, 100)">EPDM PAD 1</text>
    <!-- Toggle Lever 1 -->
    <rect x="55" y="85" width="25" height="15" fill="#dc2626" rx="2"/>
    <path d="M 80 92 L 120 70" stroke="#dc2626" stroke-width="4" stroke-linecap="round"/>

    <!-- Bottom Suction Pad (Φ 118 mm) -->
    <path d="M 30 290 L 55 310 L 55 370 L 30 390 Z" fill="#0f172a" stroke="#000000" stroke-width="2"/>
    <text x="45" y="340" font-size="10" fill="#ffffff" font-weight="bold" transform="rotate(-90, 45, 340)">EPDM PAD 2</text>
    <!-- Toggle Lever 2 -->
    <rect x="55" y="325" width="25" height="15" fill="#dc2626" rx="2"/>
    <path d="M 80 332 L 120 310" stroke="#dc2626" stroke-width="4" stroke-linecap="round"/>

    <!-- Suction Lifter Handle Bridge (Aluminum Body) -->
    <path d="M 55 90 L 110 130 L 110 290 L 55 330 Z" fill="#94a3b8" stroke="#334155" stroke-width="2"/>
    <text x="100" y="210" font-size="12" fill="#1e293b" font-weight="bold" transform="rotate(-90, 100, 210)">ALUMINUM BRIDGE HANDLE</text>

    <!-- M8 Center Through-Bolt -->
    <rect x="85" y="205" width="45" height="10" fill="#cbd5e1" stroke="#1e293b" stroke-width="1.5"/>
    <line x1="70" y1="210" x2="160" y2="210" stroke="#dc2626" stroke-width="1" stroke-dasharray="4,2"/>

    <!-- 1" SCUBA BALL BASE (Suction Side) -->
    <rect x="110" y="198" width="22" height="24" rx="2" fill="#475569" stroke="#1e293b" stroke-width="1.5"/>
    <circle cx="150" cy="210" r="18" fill="#0284c7" stroke="#0f172a" stroke-width="2"/>
    <!-- Anti-slip EPDM O-Ring -->
    <circle cx="150" cy="210" r="16" fill="none" stroke="#ef4444" stroke-width="3"/>

    <!-- SCUBA DOUBLE-BALL CLAMP ARM (90 mm span) -->
    <g transform="translate(150, 210) rotate(-15)">
      <!-- Clamp Body Side Plate 1 -->
      <path d="M 0 -22 L 110 -22 C 120 -22, 120 22, 110 22 L 0 22 C -10 22, -10 -22, 0 -22 Z" fill="#334155" stroke="#0f172a" stroke-width="2"/>
      <!-- Spring in Center -->
      <line x1="50" y1="-15" x2="50" y2="15" stroke="#94a3b8" stroke-width="3"/>
      <!-- Tightening T-Handle Screw -->
      <circle cx="55" cy="0" r="22" fill="#dc2626" stroke="#7f1d1d" stroke-width="2"/>
      <line x1="38" y1="0" x2="72" y2="0" stroke="#ffffff" stroke-width="4"/>
      <text x="55" y="32" font-size="10" fill="#dc2626" font-weight="bold" text-anchor="middle">QUICK-LOCK</text>

      <!-- Second 1" Ball (Housing Clamp Side) -->
      <circle cx="110" cy="0" r="18" fill="#0284c7" stroke="#0f172a" stroke-width="2"/>
      <circle cx="110" cy="0" r="16" fill="none" stroke="#ef4444" stroke-width="3"/>

      <!-- Housing Bracket Interface & Midpoint Clamp -->
      <g transform="translate(110, 0) rotate(15)">
        <!-- Ball Base & Connection Bracket to Clamp -->
        <rect x="15" y="-12" width="22" height="24" rx="2" fill="#475569" stroke="#1e293b" stroke-width="1.5"/>

        <!-- 140 mm Heavy-Duty Pipe Clamp around Housing Midpoint (x=37 to 59, center=48) -->
        <!-- Clamp Steel Band -->
        <rect x="37" y="-95" width="22" height="190" rx="4" fill="#64748b" stroke="#1e293b" stroke-width="2"/>
        <!-- EPDM Rubber Profile Lining -->
        <rect x="40" y="-90" width="16" height="180" fill="#0f172a"/>
        <text x="48" y="118" font-size="11" fill="#1e293b" font-weight="bold" text-anchor="middle">140 mm PIPE CLAMP</text>

        <!-- Housing Body Silhouette (Horizontal Cylinder passing through Center Clamp) -->
        <!-- Main PVC-U Pressure Pipe Body (da = 140 mm) -->
        <rect x="-45" y="-77" width="175" height="154" fill="#475569" stroke="#1e293b" stroke-width="2"/>

        <!-- REAR HOUSING SECTION (Facing Pool Wall / Left) -->
        <!-- PVC-U Klebekappe (Rear solvent cap) -->
        <rect x="-65" y="-82" width="20" height="164" rx="3" fill="#334155" stroke="#1e293b" stroke-width="2"/>
        <!-- Centered M16 IP68 Cable Gland -->
        <rect x="-85" y="-15" width="20" height="30" fill="#d97706" stroke="#92400e" stroke-width="1.5"/>
        <rect x="-98" y="-10" width="13" height="20" rx="2" fill="#b45309" stroke="#78350f" stroke-width="1.5"/>
        <!-- S/FTP Network Cable & Strain Relief Loop to Clamp -->
        <path d="M -98 0 L -120 0 C -135 0, -135 -92, -65 -92 L 37 -92" fill="none" stroke="#2563eb" stroke-width="4"/>
        <rect x="40" y="-96" width="6" height="12" rx="1" fill="#dc2626"/>
        <rect x="50" y="-96" width="6" height="12" rx="1" fill="#dc2626"/>
        <text x="-65" y="-98" font-size="11" fill="#334155" font-weight="bold" text-anchor="middle">Rear Sealed Cap &amp; Gland</text>

        <!-- FRONT HOUSING SECTION (Facing Into Pool / Right) -->
        <!-- PVC Bundbuchse Collar & Losflansch DN 125 -->
        <rect x="130" y="-98" width="25" height="196" rx="3" fill="#94a3b8" stroke="#334155" stroke-width="2"/>
        <!-- M16 Flange Clamping Bolts -->
        <rect x="125" y="-85" width="35" height="12" rx="2" fill="#cbd5e1" stroke="#1e293b" stroke-width="1"/>
        <rect x="125" y="73" width="35" height="12" rx="2" fill="#cbd5e1" stroke="#1e293b" stroke-width="1"/>
        <!-- Cast PMMA Optical Window (8 mm) -->
        <rect x="155" y="-98" width="10" height="196" rx="2" fill="#7dd3fc" fill-opacity="0.8" stroke="#0284c7" stroke-width="2"/>
        <text x="175" y="-5" font-size="12" fill="#0284c7" font-weight="bold">Front Viewport</text>
        <text x="175" y="10" font-size="10" fill="#64748b">(Facing Pool Action)</text>
      </g>
    </g>

    <!-- CALLOUTS & TORQUE ANNOTATIONS -->
    <!-- Suction Callout -->
    <line x1="120" y1="70" x2="180" y2="40" stroke="#1e293b" stroke-width="1" marker-start="url(#arr3)"/>
    <text x="185" y="45" font-size="12" fill="#0f172a" font-weight="bold">Dual Quick-Release Suction Pads</text>
    <text x="185" y="60" font-size="11" fill="#64748b">Instant underwater detachment &amp; repositioning by snorkelers</text>

    <!-- Ball O-Ring Callout -->
    <line x1="150" y1="192" x2="220" y2="120" stroke="#ef4444" stroke-width="1.5" marker-start="url(#arr3)"/>
    <text x="225" y="120" font-size="12" fill="#ef4444" font-weight="bold">EPDM Friction O-Ring (Crucial for Underwater Holding)</text>
    <text x="225" y="135" font-size="11" fill="#475569">Maintains &gt; 3.5 N·m holding torque; overcomes buoyancy lever creep</text>

    <!-- Center of Buoyancy Alignment -->
    <line x1="305" y1="120" x2="305" y2="45" stroke="#2563eb" stroke-width="1.5" marker-start="url(#arr3)"/>
    <text x="315" y="45" font-size="12" fill="#2563eb" font-weight="bold">Clamp Located at Longitudinal Center of Buoyancy (CoB)</text>
    <text x="315" y="60" font-size="11" fill="#475569">Grips housing cylinder at midpoint; pitch lever arm L ≈ 0 (Torque &lt; 0.25 N·m)</text>

    <!-- Articulation Degrees -->
    <text x="230" y="320" font-size="14" fill="#0f172a" font-weight="bold">2-AXIS ARTICULATION SPECIFICATIONS:</text>
    <text x="230" y="345" font-size="12" fill="#334155">• Horizontal Pan: ±45° continuous</text>
    <text x="230" y="365" font-size="12" fill="#334155">• Vertical Tilt: ±45° continuous</text>
    <text x="230" y="385" font-size="12" fill="#334155">• Operational: Toolless, single-handed friction tensioning</text>
  </g>
</svg>
"""
    with open(os.path.join(OUTPUT_DIR, "wall_mount_detail.svg"), "w") as f:
        f.write(svg.strip())


def create_camera_cradle_detail():
    svg = """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 680" width="100%" height="100%" style="background:#ffffff; font-family:'Helvetica Neue', Arial, sans-serif;">
  <defs>
    <pattern id="grid5" width="20" height="20" patternUnits="userSpaceOnUse">
      <path d="M 20 0 L 0 0 0 20" fill="none" stroke="#f1f5f9" stroke-width="1"/>
    </pattern>
    <marker id="arr-cradle" viewBox="0 0 10 10" refX="6" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse">
      <path d="M 0 1 L 8 5 L 0 9 z" fill="#1e293b"/>
    </marker>
    <marker id="arr-blue5" viewBox="0 0 10 10" refX="6" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse">
      <path d="M 0 1 L 8 5 L 0 9 z" fill="#0284c7"/>
    </marker>
    <linearGradient id="cameraGrad" x1="0%" y1="0%" x2="100%" y2="0%">
      <stop offset="0%" stop-color="#e2e8f0"/>
      <stop offset="100%" stop-color="#cbd5e1"/>
    </linearGradient>
    <linearGradient id="lensGrad5" x1="0%" y1="0%" x2="100%" y2="0%">
      <stop offset="0%" stop-color="#38bdf8"/>
      <stop offset="100%" stop-color="#0284c7"/>
    </linearGradient>
    <pattern id="silicaDots" width="8" height="8" patternUnits="userSpaceOnUse">
      <circle cx="4" cy="4" r="2.5" fill="#f97316"/>
    </pattern>
  </defs>

  <rect width="100%" height="100%" fill="url(#grid5)"/>

  <!-- Title Block -->
  <text x="40" y="42" font-size="20" font-weight="bold" fill="#0f172a">5. 3D-PRINTED CAMERA RETENTION CRADLE (OPENSCAD MODEL)</text>
  <text x="40" y="66" font-size="13" fill="#64748b">Scale: 1:1 Metric Layout | Longitudinal Section A-A &amp; Front Axial View B-B | Source: camera_cradle.scad</text>

  <!-- ==================== SECTION A-A: LONGITUDINAL PROFILE ==================== -->
  <g transform="translate(40, 85)">
    <text x="0" y="20" font-size="14" font-weight="bold" fill="#334155">SECTION A-A: LONGITUDINAL CROSS-SECTION (INTERNAL PACKAGING)</text>

    <!-- PVC Pipe Wall Boundaries (Reference di=129.2 mm) -->
    <line x1="20" y1="38" x2="430" y2="38" stroke="#94a3b8" stroke-width="1.5" stroke-dasharray="4,3"/>
    <line x1="20" y1="298" x2="430" y2="298" stroke="#94a3b8" stroke-width="1.5" stroke-dasharray="4,3"/>
    <text x="435" y="42" font-size="10" fill="#64748b">PVC Pipe Inner Wall (Φ 129.2 mm)</text>
    <text x="435" y="302" font-size="10" fill="#64748b">1.0 mm Radial Sliding Fit</text>

    <!-- CRADLE SLEEVE BODY (L = 145 mm, OD = 128.2 mm) -->
    <!-- Scale: S = 2.0 px/mm. L = 290 px (x=40 to 330), OD = 256.4 px (y=40 to 296.4) -->

    <!-- Top Wall Section (x=40 to 330, y=40 to 46.2) -->
    <path d="M 40 40 L 330 40 L 330 46.2 L 45 46.2 L 45 51.2 L 40 51.2 Z" fill="#475569" stroke="#1e293b" stroke-width="1.5"/>

    <!-- Anti-Rotation Indexing Tab (12 o'clock, x=40 to 52, y=34.8 to 40) -->
    <rect x="40" y="34.8" width="12" height="5.2" rx="1" fill="#dc2626" stroke="#991b1b" stroke-width="1.2"/>
    <line x1="46" y1="34" x2="46" y2="10" stroke="#dc2626" stroke-width="1" marker-start="url(#arr-cradle)"/>
    <text x="46" y="5" font-size="9" fill="#dc2626" font-weight="bold" text-anchor="middle">Anti-Rotation Tab (6×2.5 mm)</text>

    <!-- DAHUA TURRET ASSEMBLY (x=45 to 243, length 99 mm) -->
    <!-- Rear Base Mounting Collar (x=165 to 243, OD 121.9 mm, y=46.2 to 290.2) -->
    <rect x="165" y="46.2" width="78" height="244" rx="4" fill="url(#cameraGrad)" stroke="#334155" stroke-width="2"/>
    <text x="204" y="160" font-size="10" fill="#1e293b" font-weight="bold" text-anchor="middle">Base Collar</text>

    <!-- Spherical Front Eyeball (x=45 to 165, OD ~95 mm, y=73 to 263) -->
    <path d="M 45 100 C 20 120, 20 216, 45 236 L 165 263 L 165 73 Z" fill="#cbd5e1" stroke="#475569" stroke-width="1.8"/>
    <!-- Central Lens Port & Glass (2.8 mm fixed) -->
    <rect x="36" y="148" width="14" height="40" rx="3" fill="#1e293b" stroke="#0f172a" stroke-width="1.5"/>
    <circle cx="43" cy="168" r="14" fill="url(#lensGrad5)" stroke="#0284c7" stroke-width="1.5"/>
    <text x="105" y="164" font-size="11" fill="#1e293b" font-weight="bold" text-anchor="middle">Dahua IPC-HDW5842TM</text>
    <text x="105" y="178" font-size="9" fill="#475569" text-anchor="middle">Turret Eyeball (Φ 95 mm)</text>

    <!-- Internal Alignment Guide Ribs (Top & Bottom) -->
    <rect x="65" y="46.2" width="140" height="2.4" fill="#64748b" stroke="#334155" stroke-width="1"/>

    <!-- Thermal Convection Windows (Cutouts at x=110 to 230) -->
    <rect x="110" y="80" width="120" height="20" rx="4" fill="#ffffff" stroke="#0284c7" stroke-width="1.5" stroke-dasharray="4,2"/>
    <text x="170" y="94" font-size="9" fill="#0284c7" font-weight="bold" text-anchor="middle">4× THERMAL CONVECTION WINDOWS</text>

    <!-- LOWER FORWARD COMPARTMENT: ADHESIVE BALANCE STRIPS (Under Eyeball, x=65 to 160) -->
    <rect x="65" y="270" width="95" height="24" rx="2" fill="#cbd5e1" stroke="#475569" stroke-width="1.5"/>
    <!-- 5g segment lines -->
    <line x1="84" y1="270" x2="84" y2="294" stroke="#64748b" stroke-width="1"/>
    <line x1="103" y1="270" x2="103" y2="294" stroke="#64748b" stroke-width="1"/>
    <line x1="122" y1="270" x2="122" y2="294" stroke="#64748b" stroke-width="1"/>
    <line x1="141" y1="270" x2="141" y2="294" stroke="#64748b" stroke-width="1"/>
    <rect x="75" y="274" width="75" height="15" rx="2" fill="#ffffff" fill-opacity="0.9"/>
    <text x="112" y="285" font-size="9" fill="#1e293b" font-weight="bold" text-anchor="middle">ADHESIVE BALLAST (200–240g)</text>

    <!-- REAR WIRING & SERVICE CAVITY (x=243 to 330, length 46 mm) -->
    <rect x="243" y="46.2" width="87" height="244" fill="#f8fafc" stroke="#94a3b8" stroke-width="1" stroke-dasharray="3,3"/>

    <!-- REAR LOWER TRAY: SILICA GEL DESICCANT POUCH (x=248 to 325, y=244 to 286) -->
    <rect x="248" y="244" width="77" height="42" rx="3" fill="#fff7ed" stroke="#ea580c" stroke-width="1.5"/>
    <rect x="252" y="248" width="69" height="34" rx="2" fill="url(#silicaDots)"/>
    <rect x="256" y="254" width="61" height="22" rx="2" fill="#ffffff" fill-opacity="0.9"/>
    <text x="286" y="268" font-size="9" fill="#c2410c" font-weight="bold" text-anchor="middle">20g Silica Gel</text>
    <!-- Cable Slot Pass-Through (28 mm width, upper section) -->
    <rect x="243" y="46.2" width="87" height="56" fill="#f1f5f9" stroke="#2563eb" stroke-width="1.5"/>
    <text x="286" y="78" font-size="9" fill="#2563eb" font-weight="bold" text-anchor="middle">CABLE PASS-THROUGH</text>

    <!-- Pigtail Cable and RJ45 Coupling Loop -->
    <path d="M 243 170 C 275 170, 275 110, 310 110 L 350 110" fill="none" stroke="#2563eb" stroke-width="4"/>
    <rect x="290" y="103" width="30" height="14" rx="2" fill="#10b981" stroke="#047857" stroke-width="1.5"/>
    <text x="305" y="114" font-size="8" fill="#ffffff" font-weight="bold" text-anchor="middle">RJ45</text>
    <text x="286" y="210" font-size="10" fill="#64748b" font-weight="bold" text-anchor="middle">Service Loop</text>
    <text x="286" y="224" font-size="9" fill="#94a3b8" text-anchor="middle">Cavity (46 mm)</text>

    <!-- DIMENSIONS (Section A-A) -->
    <!-- Total Cradle Length = 145 mm -->
    <line x1="40" y1="330" x2="330" y2="330" stroke="#1e293b" stroke-width="1.5"/>
    <line x1="40" y1="324" x2="40" y2="336" stroke="#1e293b" stroke-width="1.5"/>
    <line x1="330" y1="324" x2="330" y2="336" stroke="#1e293b" stroke-width="1.5"/>
    <text x="185" y="348" font-size="12" fill="#1e293b" font-weight="bold" text-anchor="middle">Total Cradle Length L = 145 mm</text>

    <!-- Camera Cavity Depth = 99 mm -->
    <line x1="45" y1="315" x2="243" y2="315" stroke="#475569" stroke-width="1.2"/>
    <line x1="45" y1="310" x2="45" y2="320" stroke="#475569" stroke-width="1.2"/>
    <line x1="243" y1="310" x2="243" y2="320" stroke="#475569" stroke-width="1.2"/>
    <text x="144" y="312" font-size="10" fill="#475569" font-weight="bold" text-anchor="middle">Camera Depth = 99 mm</text>

    <!-- Front Stop Lip = 2.5 mm -->
    <line x1="40" y1="20" x2="45" y2="20" stroke="#dc2626" stroke-width="1.5"/>
    <line x1="40" y1="15" x2="40" y2="25" stroke="#dc2626" stroke-width="1.5"/>
    <line x1="45" y1="15" x2="45" y2="25" stroke="#dc2626" stroke-width="1.5"/>
    <text x="42" y="12" font-size="9" fill="#dc2626" font-weight="bold" text-anchor="middle">2.5 mm Lip</text>
  </g>

  <!-- ==================== VIEW B-B: FRONT AXIAL APERTURE & SECTION ==================== -->
  <g transform="translate(560, 85)">
    <text x="60" y="20" font-size="14" font-weight="bold" fill="#334155">VIEW B-B: FRONT AXIAL APERTURE &amp; CONCENTRIC FIT</text>

    <!-- Center is at (200, 168.2) -->
    <!-- PVC-U Pipe Inner Wall (di = 129.2 mm -> R = 129.2 px) -->
    <circle cx="200" cy="168" r="129.2" fill="none" stroke="#94a3b8" stroke-width="2" stroke-dasharray="5,3"/>

    <!-- Cradle Outer Shell (OD = 128.2 mm -> R = 128.2 px) -->
    <circle cx="200" cy="168" r="128.2" fill="#334155" stroke="#1e293b" stroke-width="2"/>

    <!-- Bundbuchse Collar Mating Keyway Notch (at 12 o'clock, x=194 to 206, y=34 to 42) -->
    <rect x="194" y="34.8" width="12" height="6" rx="1" fill="#f8fafc" stroke="#94a3b8" stroke-width="1.5" stroke-dasharray="3,2"/>

    <!-- Anti-Rotation Indexing Tab (at 12 o'clock, seated in notch) -->
    <rect x="194" y="34.8" width="12" height="5.2" rx="1" fill="#dc2626" stroke="#991b1b" stroke-width="1.2"/>
    <line x1="200" y1="34" x2="200" y2="12" stroke="#dc2626" stroke-width="1" marker-start="url(#arr-cradle)"/>
    <text x="200" y="6" font-size="10" fill="#dc2626" font-weight="bold" text-anchor="middle">12 o'clock Anti-Rotation Tab (In Collar Notch)</text>

    <!-- Camera Cavity (camera_diameter = 122 mm -> R = 122 px) -->
    <circle cx="200" cy="168" r="122" fill="#cbd5e1" stroke="#334155" stroke-width="1.5"/>

    <!-- Front Retaining Lip (Aperture = 117 mm -> R = 117 px) -->
    <circle cx="200" cy="168" r="117" fill="#f8fafc" stroke="#dc2626" stroke-width="1.5"/>

    <!-- 4× Thermal Convection Cutouts (at 45°, 135°, 225°, 315°) -->
    <g transform="translate(200, 168)">
      <rect x="105" y="-15" width="25" height="30" rx="3" fill="#ffffff" stroke="#0284c7" stroke-width="1.5" transform="rotate(45)"/>
      <rect x="105" y="-15" width="25" height="30" rx="3" fill="#ffffff" stroke="#0284c7" stroke-width="1.5" transform="rotate(135)"/>
      <rect x="105" y="-15" width="25" height="30" rx="3" fill="#ffffff" stroke="#0284c7" stroke-width="1.5" transform="rotate(225)"/>
      <rect x="105" y="-15" width="25" height="30" rx="3" fill="#ffffff" stroke="#0284c7" stroke-width="1.5" transform="rotate(315)"/>

      <!-- 4× Internal Alignment Guide Ribs (at 60°, 120°, 240°, 300°) -->
      <rect x="119" y="-2.5" width="3" height="5" fill="#f59e0b" stroke="#b45309" stroke-width="0.8" transform="rotate(60)"/>
      <rect x="119" y="-2.5" width="3" height="5" fill="#f59e0b" stroke="#b45309" stroke-width="0.8" transform="rotate(120)"/>
      <rect x="119" y="-2.5" width="3" height="5" fill="#f59e0b" stroke="#b45309" stroke-width="0.8" transform="rotate(240)"/>
      <rect x="119" y="-2.5" width="3" height="5" fill="#f59e0b" stroke="#b45309" stroke-width="0.8" transform="rotate(300)"/>

      <!-- Left Finger Extraction Notch (9 o'clock) -->
      <rect x="-132" y="-24" width="24" height="48" fill="#ffffff" stroke="#dc2626" stroke-width="1.5"/>
      <text x="-120" y="4" font-size="8" fill="#dc2626" font-weight="bold" text-anchor="middle" transform="rotate(-90, -120, 0)">NOTCH</text>

      <!-- Right Finger Extraction Notch (3 o'clock) -->
      <rect x="108" y="-24" width="24" height="48" fill="#ffffff" stroke="#dc2626" stroke-width="1.5"/>
      <text x="120" y="4" font-size="8" fill="#dc2626" font-weight="bold" text-anchor="middle" transform="rotate(90, 120, 0)">NOTCH</text>

      <!-- Lower Adhesive Ballast Pocket Profile (48 mm wide x 12 mm high, under eyeball) -->
      <rect x="-48" y="106" width="96" height="24" rx="2" fill="#cbd5e1" stroke="#475569" stroke-width="1.5"/>
      <text x="0" y="122" font-size="9" fill="#1e293b" font-weight="bold" text-anchor="middle">ADHESIVE BALLAST POCKET</text>

      <!-- Rear Desiccant Tray (Dashed projection behind camera) -->
      <rect x="-44" y="65" width="88" height="34" rx="2" fill="#fff7ed" stroke="#ea580c" stroke-width="1.2" stroke-dasharray="4,2"/>
      <text x="0" y="86" font-size="8" fill="#c2410c" font-weight="bold" text-anchor="middle">REAR DESICCANT TRAY (20g)</text>

      <!-- Center Optical Reticle / Dahua Lens Port -->
      <circle cx="0" cy="0" r="16" fill="url(#lensGrad5)" stroke="#0284c7" stroke-width="1.5"/>
      <line x1="-25" y1="0" x2="25" y2="0" stroke="#0284c7" stroke-width="1" stroke-dasharray="2,2"/>
      <line x1="0" y1="-25" x2="0" y2="25" stroke="#0284c7" stroke-width="1" stroke-dasharray="2,2"/>
      <text x="0" y="-30" font-size="11" fill="#0284c7" font-weight="bold" text-anchor="middle">Φ 117 mm Clear Aperture</text>
    </g>

    <!-- Diameter Callouts -->
    <line x1="335" y1="168" x2="375" y2="120" stroke="#1e293b" stroke-width="1" marker-start="url(#arr-cradle)"/>
    <text x="380" y="120" font-size="11" fill="#1e293b" font-weight="bold">Cradle OD = Φ 128.2 mm</text>
    <text x="380" y="134" font-size="10" fill="#64748b">Wall Thickness = 3.1 mm</text>

    <line x1="330" y1="168" x2="375" y2="180" stroke="#94a3b8" stroke-width="1" marker-start="url(#arr-cradle)"/>
    <text x="380" y="180" font-size="11" fill="#64748b" font-weight="bold">Pipe ID = Φ 129.2 mm</text>
    <text x="380" y="194" font-size="10" fill="#64748b">1.0 mm Radial Clearance</text>
  </g>

  <!-- ==================== 3D PRINT SPECIFICATIONS & SLICER PARAMETERS ==================== -->
  <g transform="translate(40, 480)">
    <rect x="0" y="0" width="920" height="170" rx="6" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1.5"/>

    <!-- Header bar -->
    <path d="M 0 6 C 0 2.7, 2.7 0, 6 0 L 914 0 C 917.3 0, 920 2.7, 920 6 L 920 32 L 0 32 Z" fill="#334155"/>
    <text x="20" y="21" font-size="13" font-weight="bold" fill="#ffffff">PARAMETRIC 3D PRINTING SPECIFICATIONS &amp; SLICER RECOMMENDATIONS (FDM / SLS)</text>

    <!-- Column 1: Material & Chemistry -->
    <g transform="translate(25, 50)">
      <text x="0" y="0" font-size="12" font-weight="bold" fill="#0f172a">1. Material &amp; Pool Chemistry</text>
      <text x="0" y="20" font-size="11" fill="#334155">• <tspan font-weight="bold">Primary Choice:</tspan> PETG (Polyethylene Terephthalate Glycol)</text>
      <text x="0" y="38" font-size="11" fill="#334155">• <tspan font-weight="bold">Alternative:</tspan> ASA or PA12 (SLS Nylon via Craftcloud)</text>
      <text x="0" y="56" font-size="11" fill="#334155">• <tspan font-weight="bold">Chlorine Resistance:</tspan> 100% stable in chlorinated pool water</text>
      <text x="0" y="74" font-size="11" fill="#334155">• <tspan font-weight="bold">Hydrophobicity:</tspan> Zero water absorption; no dimensional swelling</text>
      <text x="0" y="92" font-size="11" fill="#dc2626">• <tspan font-weight="bold">Strictly Prohibited:</tspan> PLA (biodegrades/deforms in pool environments)</text>
    </g>

    <!-- Column 2: Slicer Profile -->
    <g transform="translate(330, 50)">
      <text x="0" y="0" font-size="12" font-weight="bold" fill="#0f172a">2. FDM Slicer Settings</text>
      <text x="0" y="20" font-size="11" fill="#334155">• <tspan font-weight="bold">Layer Height:</tspan> 0.20 mm (0.4 mm nozzle)</text>
      <text x="0" y="38" font-size="11" fill="#334155">• <tspan font-weight="bold">Perimeters / Walls:</tspan> 4 solid loops (minimum 1.6 mm shell)</text>
      <text x="0" y="56" font-size="11" fill="#334155">• <tspan font-weight="bold">Infill Density:</tspan> 35% Gyroid (isotropic compressive strength)</text>
      <text x="0" y="74" font-size="11" fill="#334155">• <tspan font-weight="bold">Print Temp:</tspan> 240–245 °C (PETG for max interlayer adhesion)</text>
      <text x="0" y="92" font-size="11" fill="#334155">• <tspan font-weight="bold">Part Cooling Fan:</tspan> 20–30% (low fan avoids layer separation)</text>
    </g>

    <!-- Column 3: Clearances & Tolerances -->
    <g transform="translate(630, 50)">
      <text x="0" y="0" font-size="12" font-weight="bold" fill="#0f172a">3. Packaging &amp; Clearances</text>
      <text x="0" y="20" font-size="11" fill="#334155">• <tspan font-weight="bold">Anti-Rotation Key:</tspan> 6×2.5 mm tab at 12 o'clock in collar notch</text>
      <text x="0" y="38" font-size="11" fill="#334155">• <tspan font-weight="bold">Sliding Clearance:</tspan> 1.0 mm radial fit in 140 mm pipe</text>
      <text x="0" y="56" font-size="11" fill="#334155">• <tspan font-weight="bold">Front Lip Setback:</tspan> 2.5 mm air gap to PMMA window</text>
      <text x="0" y="74" font-size="11" fill="#334155">• <tspan font-weight="bold">Service Cavity:</tspan> 46 mm rear depth with 28 mm cable slot</text>
      <text x="0" y="92" font-size="11" fill="#334155">• <tspan font-weight="bold">Source Code:</tspan> Fully parametric in <tspan font-family="monospace">camera_cradle.scad</tspan></text>
    </g>
  </g>
</svg>
"""
    with open(os.path.join(OUTPUT_DIR, "camera_cradle_detail.svg"), "w") as f:
        f.write(svg.strip())


def create_flange_washer_detail():
    svg = """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 720" width="100%" height="100%" style="background:#ffffff; font-family:'Helvetica Neue', Arial, sans-serif;">
  <defs>
    <pattern id="grid6" width="20" height="20" patternUnits="userSpaceOnUse">
      <path d="M 20 0 L 0 0 0 20" fill="none" stroke="#f1f5f9" stroke-width="1"/>
    </pattern>
    <marker id="arr6" viewBox="0 0 10 10" refX="6" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse">
      <path d="M 0 1 L 8 5 L 0 9 z" fill="#1e293b"/>
    </marker>
    <marker id="arr-green" viewBox="0 0 10 10" refX="6" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse">
      <path d="M 0 1 L 8 5 L 0 9 z" fill="#059669"/>
    </marker>
    <marker id="arr-blue6" viewBox="0 0 10 10" refX="6" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse">
      <path d="M 0 1 L 8 5 L 0 9 z" fill="#0284c7"/>
    </marker>
    <linearGradient id="pmmaGrad6" x1="0%" y1="0%" x2="100%" y2="0%">
      <stop offset="0%" stop-color="#bae6fd" stop-opacity="0.85"/>
      <stop offset="100%" stop-color="#7dd3fc" stop-opacity="0.85"/>
    </linearGradient>
    <linearGradient id="washerGrad" x1="0%" y1="0%" x2="0%" y2="100%">
      <stop offset="0%" stop-color="#e2e8f0"/>
      <stop offset="100%" stop-color="#94a3b8"/>
    </linearGradient>
  </defs>

  <rect width="100%" height="100%" fill="url(#grid6)"/>

  <!-- Title Block -->
  <text x="40" y="38" font-size="20" font-weight="bold" fill="#0f172a">6. FLANGE BOLT WASHER SEATING &amp; HOLE-TO-EDGE CLEARANCE</text>
  <text x="40" y="60" font-size="13" fill="#64748b">Scale: 5:1 Magnification (5 mm = 1 mm) | Metric Bolt Stack Engineering Sizing &amp; Surface Bearing Clearance</text>

  <!-- ==================== MAIN CROSS-SECTION (ZOOM DETAIL) ==================== -->
  <g transform="translate(60, 90)">
    <text x="0" y="15" font-size="14" font-weight="bold" fill="#334155">DETAIL A: BOLT STACK CROSS-SECTION (Φ 250 mm DISC + DIN 125A WASHER)</text>

    <!-- Centerline of M16 Bolt (PCD R=105 mm -> x=195) -->
    <line x1="195" y1="25" x2="195" y2="290" stroke="#dc2626" stroke-width="1.5" stroke-dasharray="8,3,2,3"/>
    <text x="195" y="20" font-size="11" fill="#dc2626" font-weight="bold" text-anchor="middle">M16 Bolt Centerline (PCD Φ 210 mm | R = 105.0 mm)</text>

    <!-- 1. BACKING FLANGE: LOSFLANSCH DN 125 (OD 250 mm -> x=20 to 295, y=170 to 235, Thickness 24 mm = 35 px) -->
    <path d="M 20 170 L 295 170 L 295 235 L 20 235 Z" fill="#94a3b8" stroke="#334155" stroke-width="2"/>
    <!-- Bolt Hole through Losflansch (x=150 to 240, Φ 18 mm) -->
    <rect x="150" y="170" width="90" height="65" fill="#f8fafc" stroke="#94a3b8" stroke-width="1"/>
    <text x="70" y="205" font-size="11" fill="#1e293b" font-weight="bold">PVC-U LOSFLANSCH DN 125 (OD Φ 250 mm)</text>

    <!-- 2. FIXED COLLAR: BUNDBUCHSE 140 mm (OD 188 mm -> x=20 to 140, y=140 to 170) -->
    <path d="M 20 140 L 140 140 L 140 170 L 20 170 Z" fill="#475569" stroke="#1e293b" stroke-width="2"/>
    <text x="70" y="158" font-size="10" fill="#ffffff" font-weight="bold">BUNDBUCHSE (OD 188 mm)</text>

    <!-- 2b. 3D-PRINTED FLANGE BACKING SPACER RING (OD 250, ID 194 -> x=140 to 295, y=138 to 170, Thickness 17 mm) -->
    <path d="M 140 138 L 295 138 L 295 170 L 140 170 Z" fill="#64748b" stroke="#1e293b" stroke-width="1.5"/>
    <rect x="150" y="138" width="90" height="32" fill="#f8fafc" stroke="#64748b" stroke-width="1"/>
    <text x="210" y="157" font-size="9" fill="#ffffff" font-weight="bold">17.0 mm BACKING SPACER RING</text>

    <!-- 3. PRIMARY GASKET: EPDM DN 125 (OD 192 mm -> x=20 to 150, y=130 to 140, Thickness 3 mm = 10 px) -->
    <rect x="20" y="130" width="130" height="10" fill="#1e293b" stroke="#000000" stroke-width="1.5"/>
    <text x="70" y="138" font-size="9" fill="#38bdf8" font-weight="bold">EPDM PRIMARY GASKET (OD 192 mm)</text>

    <!-- 3b. REAR EPDM BUFFER WASHER (D-Profile, Thickness 3 mm -> x=150 to 270, y=130 to 138) -->
    <!-- Trimmed flat along R=96.5 mm (x=150) to provide zero overlap with primary gasket -->
    <rect x="150" y="130" width="120" height="8" fill="#0f172a" stroke="#000000" stroke-width="1"/>
    <rect x="150" y="130" width="90" height="8" fill="#f8fafc" stroke="#0f172a" stroke-width="0.5"/>
    <text x="210" y="136" font-size="8" fill="#38bdf8" font-weight="bold">3 mm EPDM D-WASHER (ZERO OVERLAP)</text>

    <!-- Zero Overlap Interface Callout -->
    <line x1="150" y1="130" x2="150" y2="85" stroke="#059669" stroke-width="1.2" marker-start="url(#arr-green)"/>
    <text x="150" y="78" font-size="9" fill="#059669" font-weight="bold" text-anchor="middle">Zero Overlap Interface: D-Profile Flat Chord (R = 96.5 mm)</text>

    <!-- 4. OPTICAL VIEWPORT: CAST PMMA DISC (8 mm thick = 30 px, y=100 to 130) -->
    <!-- OD Φ 250 mm -> x=20 to 295 (Full width matching Losflansch 1:1) -->
    <path d="M 20 100 L 295 100 L 295 130 L 20 130 Z" fill="url(#pmmaGrad6)" stroke="#0284c7" stroke-width="2"/>
    <!-- M16 Clearance Hole (Φ 18 mm -> x=150 to 240) -->
    <rect x="150" y="100" width="90" height="30" fill="#ffffff" stroke="#0284c7" stroke-width="1.5"/>
    <text x="70" y="118" font-size="11" fill="#0369a1" font-weight="bold">8.0 mm CAST PMMA DISC (OD Φ 250 mm)</text>

    <!-- 5. EPDM BUFFER CUSHION (1.5 mm thick = 6 px, y=94 to 100, x=120 to 270) -->
    <rect x="120" y="94" width="150" height="6" fill="#0f172a" stroke="#000000" stroke-width="1"/>

    <!-- 6. FLANGE WASHER: DIN 125A MEDIUM WASHER (OD 30 mm -> x=120 to 270, y=82 to 94, Thickness 3 mm = 12 px) -->
    <rect x="120" y="82" width="150" height="12" rx="1.5" fill="url(#washerGrad)" stroke="#334155" stroke-width="1.5"/>
    <!-- Hole through Washer (x=152 to 238) -->
    <rect x="152" y="82" width="86" height="12" fill="#ffffff" stroke="#334155" stroke-width="1"/>
    <text x="210" y="74" font-size="11" fill="#0f172a" font-weight="bold">DIN 125A WASHER (OD Φ 30 mm | R = 15 mm)</text>

    <!-- 7. BOLT SHAFT & HEAD -->
    <!-- M16 Bolt Shaft (x=155 to 235, diameter 16 mm = 80 px) -->
    <rect x="155" y="38" width="80" height="230" fill="#e2e8f0" stroke="#475569" stroke-width="1.5"/>
    <!-- M16 Hex Bolt Head (y=38 to 78) -->
    <path d="M 135 38 L 255 38 L 245 82 L 145 82 Z" fill="#94a3b8" stroke="#1e293b" stroke-width="2"/>
    <text x="195" y="64" font-size="12" fill="#0f172a" font-weight="bold" text-anchor="middle">M16 BOLT</text>

    <!-- Rear Nut & Washer -->
    <rect x="120" y="235" width="150" height="12" fill="url(#washerGrad)" stroke="#334155" stroke-width="1.5"/>
    <rect x="135" y="247" width="120" height="28" rx="3" fill="#94a3b8" stroke="#1e293b" stroke-width="2"/>
    <circle cx="230" cy="261" r="5" fill="#2563eb"/> <!-- Nylon insert -->

    <!-- ==================== CLEARANCE & OVERHANG ANNOTATIONS ==================== -->
    <!-- Web Margin Dimension (x=240 to 295 -> 11.0 mm) -->
    <line x1="240" y1="138" x2="295" y2="138" stroke="#059669" stroke-width="2" marker-start="url(#arr-green)" marker-end="url(#arr-green)"/>
    <line x1="240" y1="130" x2="240" y2="148" stroke="#059669" stroke-width="1.5"/>
    <line x1="295" y1="130" x2="295" y2="148" stroke="#059669" stroke-width="1.5"/>
    <text x="267" y="156" font-size="11" fill="#059669" font-weight="bold" text-anchor="middle">11.0 mm SOLID WEB</text>
    <text x="267" y="167" font-size="9" fill="#047857" text-anchor="middle">(Structural Edge Margin)</text>

    <!-- Washer Margin to Disc Edge (x=270 to 295 -> 5.0 mm) -->
    <line x1="270" y1="72" x2="295" y2="72" stroke="#0284c7" stroke-width="1.5" marker-start="url(#arr-blue6)" marker-end="url(#arr-blue6)"/>
    <line x1="270" y1="68" x2="270" y2="82" stroke="#0284c7" stroke-width="1"/>
    <line x1="295" y1="68" x2="295" y2="100" stroke="#0284c7" stroke-width="1"/>
    <text x="282" y="62" font-size="10" fill="#0284c7" font-weight="bold" text-anchor="middle">5.0 mm Edge Margin</text>

    <!-- Radial Metric Dimension Scale across bottom of Detail A -->
    <g transform="translate(0, 275)">
      <line x1="20" y1="0" x2="295" y2="0" stroke="#1e293b" stroke-width="1.5"/>
      <line x1="20" y1="-5" x2="20" y2="5" stroke="#1e293b" stroke-width="1.5"/>
      <text x="20" y="15" font-size="9" fill="#1e293b" text-anchor="middle">R=70</text>

      <line x1="120" y1="-5" x2="120" y2="5" stroke="#1e293b" stroke-width="1"/>
      <text x="120" y="15" font-size="9" fill="#1e293b" text-anchor="middle">R=90</text>

      <line x1="150" y1="-5" x2="150" y2="5" stroke="#1e293b" stroke-width="1"/>
      <text x="150" y="15" font-size="9" fill="#1e293b" text-anchor="middle">R=96</text>

      <line x1="195" y1="-5" x2="195" y2="5" stroke="#dc2626" stroke-width="1.5"/>
      <text x="195" y="15" font-size="10" fill="#dc2626" font-weight="bold" text-anchor="middle">R=105 (PCD)</text>

      <line x1="240" y1="-5" x2="240" y2="5" stroke="#1e293b" stroke-width="1"/>
      <text x="240" y="15" font-size="9" fill="#1e293b" text-anchor="middle">R=114</text>

      <line x1="270" y1="-5" x2="270" y2="5" stroke="#0284c7" stroke-width="1.5"/>
      <text x="270" y="15" font-size="9" fill="#0284c7" font-weight="bold" text-anchor="middle">R=120</text>

      <line x1="295" y1="-5" x2="295" y2="5" stroke="#059669" stroke-width="2"/>
      <text x="295" y="15" font-size="10" fill="#059669" font-weight="bold" text-anchor="middle">R=125 (OD 250)</text>

      <text x="157" y="28" font-size="10" fill="#64748b" text-anchor="middle">Radial Position from Axis of Housing (mm)</text>
    </g>
  </g>

  <!-- ==================== ENGINEERING SPECIFICATION PANELS ==================== -->
  <g transform="translate(40, 420)">
    <!-- Specifications Table Card -->
    <rect x="0" y="0" width="440" height="260" rx="6" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1.5"/>
    <path d="M 0 6 C 0 2.7, 2.7 0, 6 0 L 434 0 C 437.3 0, 440 2.7, 440 6 L 440 30 L 0 30 Z" fill="#334155"/>
    <text x="15" y="20" font-size="12" font-weight="bold" fill="#ffffff">FLANGE STACK METRIC SPECIFICATIONS &amp; CLEARANCES</text>

    <g transform="translate(15, 45)">
      <text x="0" y="15" font-size="11" font-weight="bold" fill="#475569">Feature / Component</text>
      <text x="240" y="15" font-size="11" font-weight="bold" fill="#059669">Engineering Specification</text>
      <line x1="0" y1="22" x2="410" y2="22" stroke="#cbd5e1" stroke-width="1"/>

      <text x="0" y="42" font-size="11" fill="#1e293b">Optical Viewport Disc</text>
      <text x="240" y="42" font-size="11" font-weight="bold" fill="#059669">Cast PMMA, Φ 250.0 mm (R = 125.0 mm)</text>

      <text x="0" y="64" font-size="11" fill="#1e293b">Losflansch Backing Ring</text>
      <text x="240" y="64" font-size="11" fill="#1e293b">PVC-U DN 125, Φ 250.0 mm (1:1 Match)</text>

      <text x="0" y="86" font-size="11" fill="#1e293b">Backing Spacer Ring</text>
      <text x="240" y="86" font-size="11" font-weight="bold" fill="#059669">17.0 mm (OD 250 / ID 194 mm, 3D PETG)</text>

      <text x="0" y="108" font-size="11" fill="#1e293b">Bolt Pitch Circle (PCD)</text>
      <text x="240" y="108" font-size="11" fill="#1e293b">PCD Φ 210.0 mm (Radius R = 105.0 mm)</text>

      <text x="0" y="130" font-size="11" font-weight="bold" fill="#1e293b">Solid Edge Web Margin</text>
      <text x="240" y="130" font-size="11" font-weight="bold" fill="#059669">11.0 mm (Safe &amp; Robust Web)</text>

      <text x="0" y="152" font-size="11" fill="#1e293b">Flange Washer Standard</text>
      <text x="240" y="152" font-size="11" fill="#1e293b">DIN 125A M16 (OD Φ 30 mm, V4A)</text>

      <text x="0" y="174" font-size="11" fill="#1e293b">EPDM Buffer Washers</text>
      <text x="240" y="174" font-size="11" fill="#1e293b">Front (1.5 mm) &amp; Rear D-Profile (3.0 mm)</text>

      <text x="0" y="196" font-size="11" font-weight="bold" fill="#1e293b">Washer Bearing Contact</text>
      <text x="240" y="196" font-size="11" font-weight="bold" fill="#059669">100% Flat Bearing (Zero Gasket Overlap)</text>

      <text x="0" y="218" font-size="11" fill="#1e293b">Bolt Length &amp; Margin</text>
      <text x="240" y="218" font-size="11" font-weight="bold" fill="#059669">M16 × 80 mm (+5.0 mm Edge Margin)</text>
    </g>
  </g>

  <!-- Mechanics & Stress Distribution Panel -->
  <g transform="translate(500, 420)">
    <rect x="0" y="0" width="460" height="260" rx="6" fill="#f8fafc" stroke="#cbd5e1" stroke-width="1.5"/>
    <path d="M 0 6 C 0 2.7, 2.7 0, 6 0 L 454 0 C 457.3 0, 460 2.7, 460 6 L 460 30 L 0 30 Z" fill="#334155"/>
    <text x="15" y="20" font-size="12" font-weight="bold" fill="#ffffff">CLAMPING MECHANICS &amp; PRELOAD DISTRIBUTION</text>

    <g transform="translate(18, 48)">
      <text x="0" y="12" font-size="11" font-weight="bold" fill="#0f172a">1. Symmetrical Planar Preload (Zero Bending):</text>
      <text x="0" y="30" font-size="10.5" fill="#334155">• <tspan font-weight="bold">Rigid 17 mm Spacer Ring:</tspan> Bridges the collar step to back the PMMA disc continuously.</text>
      <text x="0" y="46" font-size="10.5" fill="#334155">• <tspan font-weight="bold">Pure Axial Compression:</tspan> Eliminates unsupported cantilever spans; bending stress = 0 MPa.</text>
      <text x="0" y="62" font-size="10.5" fill="#334155">• <tspan font-weight="bold">Zero Edge Shear:</tspan> The 5.0 mm outer margin prevents edge pinching or chipping.</text>

      <text x="0" y="92" font-size="11" font-weight="bold" fill="#0f172a">2. Two-Stage Compliance &amp; Sealing Priority:</text>
      <text x="0" y="110" font-size="10.5" fill="#334155">• <tspan font-weight="bold">Primary Gasket Compression:</tspan> Inner DN 125 gasket seals first under 100% initial preload.</text>
      <text x="0" y="126" font-size="10.5" fill="#334155">• <tspan font-weight="bold">Zero Gasket Interference:</tspan> D-washers trim the inner 6 mm chord, preventing overlap with the IBC seal.</text>
      <text x="0" y="142" font-size="10.5" fill="#334155">• <tspan font-weight="bold">Stress Attenuation:</tspan> Peak contact stress is limited to &lt; 10 MPa (far below crazing limits).</text>

      <text x="0" y="170" font-size="11" font-weight="bold" fill="#0f172a">3. Structural Perimeter Alignment:</text>
      <text x="0" y="188" font-size="10.5" fill="#334155">• <tspan font-weight="bold">Robust 11.0 mm Web:</tspan> Substantial solid acrylic margin between hole and perimeter.</text>
      <text x="0" y="204" font-size="10.5" fill="#334155">• <tspan font-weight="bold">1:1 Flange Match:</tspan> PMMA disc, spacer ring, and Losflansch share Φ 250 mm OD.</text>
    </g>
  </g>
</svg>
"""
    with open(os.path.join(OUTPUT_DIR, "flange_washer_detail.svg"), "w") as f:
        f.write(svg.strip())


if __name__ == "__main__":
    create_system_overview()
    create_front_seal_detail()
    create_rear_gland_detail()
    create_wall_mount_detail()
    create_camera_cradle_detail()
    create_flange_washer_detail()
    print("Successfully generated all 6 technical SVG diagrams in cam-body-diy/design/diagrams/")
