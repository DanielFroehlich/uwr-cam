# Context

This file contains the requirements for a DIY camera housing to host an IP camera in a pool up to 5.25 m deep for live broadcasting underwater rugby games.
Commercially available underwater cameras are prohibitively expensive or lack the required resolution, framerate, and low latency.
Camera bodies from diving equipment do not work due to the need for a continuous network cable for live broadcasting and Power over Ethernet (PoE).

This file specifies **WHAT** the housing must achieve — functional and performance requirements, kept solution-neutral.
Initial first-principles analysis established during requirements engineering is recorded in [`requirements_decision.md`](requirements_decision.md). The design phase is initiated via [`design_prompt.md`](design_prompt.md), which logs all concrete design-phase choices into a fresh [`design_decisions.md`](../design/design_decisions.md).

# Requirements

## Environment & Endurance

1. MUST sustain continuous immersion in chlorinated pool water (26–28 °C) at up to 5.25 m depth for more than 12 hours without water ingress.
1. All materials exposed to pool water MUST tolerate repeated chlorine exposure without degradation that compromises sealing, optics, or mounting.

## Optical Performance

1. Underwater horizontal field of view MUST be between 70° and 80° (≈ 9–11 m visible width at the 6.5 m action distance), balancing 3-camera overlap against pixel density on players.
1. Image MUST be acceptably sharp across the working range of ~1–12 m, given the camera's fixed-focus hyperfocal setting (no underwater refocusing is possible).
1. The full specified field of view MUST be usable: no vignetting, and no part of the housing visible in frame.
1. In the target 12.5 m × 12.5 m pool with goals situated Left and Right along the long axis, the 3 cameras distributed along the side wall MUST cover their assigned sectors:
   - **Goal Left Camera:** Stationed along the side wall in the left sector, oriented to frame the Left goal basket and defensive perimeter on the pool bottom.
   - **Center Camera:** Stationed at the midfield short axis, oriented perpendicular to the long axis (looking straight across the pool) to frame midfield play and surface transitions.
   - **Goal Right Camera:** Stationed along the side wall in the right sector, oriented to frame the Right goal basket and defensive perimeter on the pool bottom.

## Interfaces

1. Target camera MUST be the Dahua IPC-HDW5842TM-ASE-S3 with 2.8 mm lens, housed as the complete turret assembly including its factory pigtail. The housing MUST clear the camera's physically measured envelope with assembly margins — final dimensions to be confirmed by measurement once the camera arrives.
1. Network and power interface MUST be a single S/FTP PIMF cable, 4×2×AWG26/7 (7 × 0.160 mm) CU, outer diameter Ø 6.2 mm, carrying PoE. This is the only external connection.
1. The housing MUST attach to smooth tiled pool walls in both horizontal and vertical orientation, underwater, without damaging the tiles or leaving residues, and MUST be repositionable and detachable underwater by a snorkeling operator.

## Mechanical & Functional

1. The housing MUST be re-openable for camera installation, inspection, and maintenance without destroying or cutting any component; seals MUST be replaceable as wear parts. The design SHOULD use simple, commercially available off-the-shelf caps or closures.
1. The design MUST minimize the number of sealed openings (re-openable closures and penetrations) to maximize hydrostatic sealing reliability and eliminate unnecessary failure points.
1. The cable entry MUST seal around the 6.2 mm cable at the rated depth and duration, and SHOULD allow the cable to be re-terminated or replaced later without destroying the housing.
1. The cable entry assembly MUST provide mechanical strain relief capable of withstanding accidental axial pulling forces (e.g., from swimmers or line snags) without transmitting mechanical load to the internal RJ45 connection or breaking the hydrostatic seal. This could be achieved, e.g., using cable ties before the seal.
1. The internal volume MUST accommodate the camera assembly, its pigtail with a service loop, the in-housing cable termination, and a condensation-management provision.
1. The camera pigtail MAY be shortened and re-terminated inside the housing (modification is permitted, not required).
1. Camera pointing MUST be adjustable underwater by a snorkeling operator, quickly and single-handed, by ±45° in BOTH horizontal and vertical axes.
1. The set pointing MUST hold without slipping, creeping, or drifting under (a) the static torque resulting from the assembly's net buoyancy acting on the articulation joint and (b) dynamic water turbulence from nearby swimmers.
1. The complete assembly (housing, camera, mounting fixture, hardware) MUST be slightly positively buoyant, between +200 g and +400 g net lift, so it slowly floats to the surface if it detaches (the cable can be ignored in this calculation).
1. The viewport MUST withstand incidental contact from players and the ball at game speed without loss of watertightness or optical quality.

## Thermal Management

1. The steady-state internal air and component temperature inside the sealed housing MUST NOT exceed the camera's maximum rated operating temperature of +60 °C.
1. The optical path MUST remain free of internal condensation for the full deployment duration (>12 h) in pool water (26–28 °C) with the camera dissipating 7–12 W.

## Verification

1. Watertightness MUST be verifiable before the camera is installed, by a method that does not put the camera at risk.

## Build & Sourcing Constraints

1. MUST be constructible with handheld tools (e.g., hand drill, saw); network cable tooling (crimping tool, RJ45 connectors) is available.
1. Parts MUST follow European/DIN metric standards and be readily available from German/EU hardware stores or online EU suppliers.
1. The design MUST avoid custom-manufactured or bespoke order parts, strictly prioritizing standard off-the-shelf catalog components.
1. IF 3D printed parts are required, they MUST be orderable from an online print service, manufactured from a pool-water (chlorine) resistant material, and provided with parametric OpenSCAD source code.
