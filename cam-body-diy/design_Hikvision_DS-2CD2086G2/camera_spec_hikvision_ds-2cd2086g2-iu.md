# Camera Technical Specification: Hikvision DS-2CD2086G2-IU/C

*Document created for evaluation during the design phase of `uwr-cam` DIY housing.*
*Source datasheet: [Hikvision DS-2CD2086G2-IU/C V5.5.112_20230217](https://assets.hikvision.com/prd/public/all/doc/sm000059118/DS-2CD2086G2-IU-C_Datasheet_V5.5.112_20230217.pdf)*

---

## 1. Overview & Models

* **Product Description:** 8 MP AcuSense Powered-by-DarkFighter Fixed Mini Bullet Network Camera
* **Product Line:** Hikvision EasyIP 2.0+ / 3.0 (AcuSense Gen 2)
* **Model Variants:**
  * `DS-2CD2086G2-I`: Without microphone
  * `/C`: Hardware revision suffix

---

## 2. Mechanical Specifications per Data Sheet

| Parameter | Specification | Notes |
| :--- | :--- | :--- |
| **Form Factor** | Mini Bullet with integrated 3-axis mounting foot | Metal body and bracket |
| **Outer Diameter (Body)** | **Ø 70.0 mm** (2.76 in) | Cylinder front/main barrel |
| **Total Length** | **161.7 mm** (6.37 in) | From front glass face to base mount heel |
| **Barrel Length (Front)** | **89.7 mm** (3.53 in) | Main cylindrical optical body |
| **Footprint / Base Mount** | Ø 70.0 mm base plate, 3× Ø 4.5 mm holes on PCD Ø 55.0 mm | Integrated pivot arm |
| **Weight** | **Approx. 485 g** (1.1 lb) | Net camera assembly (excl. packaging) |
| **Bracket Adjustment Range** | Pan: 0° to 360°, Tilt: 0° to 90°, Rotation: 0° to 360° | Locking collar / joint |
| **Ingress Protection** | IP67 (IEC 60529-2013) | Factory seal for outdoor atmospheric use |
| **Materials** | ADC12 Aluminium Alloy body | Metallic chassis acts as heatsink |

---

## Mechanical Specifications MEASURED

### Outer Diameter Body (main barrel)
- Rear end: 68.0 mm
- Largest diameter: 70.0 mm at mid-length
- Front end: 68.0 mm

### Total Length
- Core body: 89.56 mm (front face to rear face)
- Cable hole length: 8 mm
- Cable hole diameter: 17.5 mm
- Total length: 98.3 mm (front face to cable-hole end)

### Core Body Screw Holes on Rear Face
- Can be used to fixate a cradle and prevent rotation: 3× Ø 6.5 mm, depth > 8 mm

### Bracket and Pigtail
- The bracket mounting foot can be removed.
- The factory pigtail connector is cut off; a standard 8P8C RJ45 plug is crimped to the camera cable
  (T568B). The DC branch is cut and sealed. Measure the conductor count/gauge, jacket OD, colour code
  and connector length before cutting.
- Require at least 5 cm of room behind the camera for the cable connection and service loop; 10 cm is preferred. The housing provides 112 mm.

### Weight
- Main barrel, without pigtail: 365 g


## 3. Optical & Sensor Specifications

| Parameter | Specification | Notes |
| :--- | :--- | :--- |
| **Image Sensor** | 1/1.8" Progressive Scan CMOS | Powered by DarkFighter |
| **Min. Illumination** | Color: 0.003 Lux @ (F1.6, AGC ON), B/W: 0 Lux with IR | High underwater light sensitivity |
| **Dynamic Range** | 120 dB True WDR | Compensates for pool surface glare |
| **Shutter Speed** | 1/3 s to 1/100,000 s | Supports slow shutter |
| **Lens Mount & Aperture** | M12, Fixed Iris, **F1.6** | Fixed hyperfocal distance |
| **Target Focal Length** | **2.8 mm** (standard wide option) | (4 mm and 6 mm also available) |
| **Horizontal FOV (Air)** | **111°** (2.8 mm lens) | Vertical FOV: 59°, Diagonal FOV: 131° |
| **Underwater HFOV (Flat Port)** | **≈ 76.4°** | Calculated via Snell's Law ($n_{\text{water}} = 1.333$) |
| **IR Illuminator** | 850 nm wavelength, range up to 40 m | **Must be disabled** in housing to prevent flare |

### 3.1 Field of View Derivation for 2.8 mm Lens (Underwater Flat Port)
* Air half-angle: $\theta_{\text{air}} = 111^\circ / 2 = 55.5^\circ$
* Snell's Law: $n_{\text{water}} \cdot \sin(\theta_{\text{water}}) = n_{\text{air}} \cdot \sin(\theta_{\text{air}})$
* $\sin(\theta_{\text{water}}) = \frac{\sin(55.5^\circ)}{1.333} = \frac{0.8241}{1.333} \approx 0.6182$
* $\theta_{\text{water}} = \arcsin(0.6182) \approx 38.18^\circ$
* **$\text{HFOV}_{\text{water}} = 2 \cdot 38.18^\circ \approx 76.4^\circ$** (Ideal fit for the 70°–80° UWR requirement).

---

## 4. Video, Encoding & Audio

| Parameter | Specification | Notes |
| :--- | :--- | :--- |
| **Max Resolution** | 3840 × 2160 (8 MP / 4K) | Native 16:9 aspect ratio |
| **Main Stream (50 Hz)** | **25 fps** (3840×2160, 3200×1800, 2688×1520, 1920×1080, 1280×720) | Meets live broadcast 25 fps minimum |
| **Main Stream (60 Hz)** | **24 fps** (3840×2160); 30 fps at ≤ 3200×1800 | 4K limited to 24 fps in 60 Hz mode |
| **Sub Stream** | 50 Hz: 25 fps; 60 Hz: 30 fps (1280×720, 640×480, 640×360) | Used for low-latency engine processing |
| **Third Stream** | 50/60 Hz: 10 fps (1920×1080 down to 640×360) | Diagnostic / monitoring stream |
| **Video Compression** | Main: H.265 / H.264 / H.265+ / H.264+<br>Sub: H.265 / H.264 / MJPEG | Supports low-latency CBR encoding |
| **Video Bitrate** | 32 Kbps to 16 Mbps | Supports CBR and VBR |
| **Built-in Microphone (-U)** | Yes (Mono) with environmental noise filtering | Fulfills optional audio requirement |
| **Audio Compression** | G.711ulaw / G.711alaw / G.722.1 / G.726 / MP2L2 / PCM / MP3 / AAC-LC | 8 kHz to 48 kHz sampling rates |

---

## 5. Electrical & Thermal Specifications

| Parameter | Specification | Notes |
| :--- | :--- | :--- |
| **Power Supply** | **PoE: 802.3af**, Class 3 (36 V to 57 V), 0.2 A to 0.13 A<br>DC: 12 VDC ± 25% (Ø 5.5 mm coaxial plug) | Single-cable PoE deployment |
| **Power Consumption** | **Max. 7.2 W** (PoE) / Max. 6.0 W (12 VDC) | Noticeably lower than Dahua (7–12 W) |
| **Operating Temperature** | **-30 °C to +60 °C** (-22 °F to 140 °F) | Maximum safe ambient air rating |
| **Operating Humidity** | ≤ 95% (non-condensing) | Desiccant pouch required inside tube |
| **Reset Provisions** | Physical hardware reset button on camera body + software reset | Accessible before closing housing |

---

## 6. Connectivity & Interfaces

* **Network Interface:** 1× RJ45 10M/100M self-adaptive Ethernet port on the camera pigtail cable; the factory connector is replaced by a field-crimped RJ45 plug.
* **Storage Interface:** Built-in micro SD/microSDHC/microSDXC slot, up to 512 GB.
* **Network Protocols:** TCP/IP, ICMP, HTTP, HTTPS, FTP, DHCP, DNS, DDNS, RTP, RTSP, NTP, UPnP, SMTP, IGMP, 802.1X, QoS, IPv4, IPv6, UDP, Bonjour, SSL/TLS, PPPoE, SNMP, ARP, WebSocket.
* **APIs:** Open Network Video Interface (Profile S, Profile G, Profile T), ISAPI, SDK.
* **Web Browser Access (Plug-in free):** Chrome 57.0+, Firefox 52.0+, Edge 89+. Configurable via standard web UI without proprietary browser plugins.

---

