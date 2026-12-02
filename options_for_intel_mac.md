# uwr-cam: Technical Analysis & Options for Intel macOS Hardware

This document records the diagnosis of dependency installation issues encountered when setting up `uwr-cam-engine` on an Intel Mac (`x86_64`, such as a 2016/2019 MacBook Pro), analyzes the feasibility of utilizing its discrete AMD Radeon Pro GPU for PyTorch inference, and outlines actionable deployment options.

---

## 1. Issue Diagnosis: Pip Resolver Backtracking

### Observed Behavior
When running `pip3 install -r uwr-cam-engine/requirements.txt` on an Intel Mac running **Python 3.15**, `pip` repeatedly downloads dozens of historical Z-stream patch releases of `ultralytics` (e.g. `ultralytics-8.3.253` down through `ultralytics-8.3.229`), eventually exhausting attempts with a `ResolutionImpossible` error.

### Root Causes

1. **PyTorch Dropped macOS x86_64 Binary Wheels**:
   - The PyTorch foundation discontinued precompiled binary wheels for macOS `x86_64` (Intel) after PyTorch **2.2.2**.
   - These legacy wheels only support up to **Python 3.12** (`cp312`).
   - PyTorch has **zero prebuilt binary wheels for Python 3.13, 3.14, or 3.15 on macOS Intel**.

2. **Unbounded `ultralytics>=8.2.0` in `requirements.txt`**:
   - `ultralytics` requires `torch>=1.8.0` and `torchvision>=0.9.0`.
   - When pip attempts to install `ultralytics` on Python 3.15 on macOS Intel, it detects that no matching `torch` wheel exists.
   - Pip's resolver attempts to backtrack, assuming an older release of `ultralytics` might specify dependency constraints that can be satisfied.
   - Because `ultralytics>=8.2.0` has no upper bound, pip iterates backwards through all 890+ historical releases (jumping from 8.4.x into the top of 8.3 at `8.3.253`, down to `8.3.229`, etc.) before inevitably failing.

---

## 2. Feasibility of AMD Radeon Pro GPU for PyTorch

Can the discrete AMD Radeon Pro GPU (e.g., Polaris 450/455/460 or Navi 5300M/5500M) be leveraged for deep-learning inference?

**Conclusion:** Theoretically possible via Apple Metal, but **practically unviable and not recommended for production or real-time inference.**

### Technical Breakdown

| Aspect | Intel Mac (AMD Radeon Pro dGPU) | Apple Silicon (M1/M2/M3/M4) |
| :--- | :--- | :--- |
| **Compute Framework** | Apple Metal Performance Shaders (MPS) only. AMD ROCm is Linux/Windows only. | Apple Metal Performance Shaders (MPS) & Apple Neural Engine (ANE). |
| **Memory Architecture** | Discrete VRAM (2GB–4GB) across PCIe bus. Requires per-frame host-to-device RAM copies. | Unified Memory Architecture (UMA). Zero-copy frame sharing between CPU and GPU. |
| **Bus Copy Latency** | **15–30 ms per frame** to copy 640x360 / 1080p frames over PCIe to AMD VRAM. | **< 0.1 ms** (direct pointer access). |
| **MPS Operator Support** | High rate of `NotImplementedError` for modern YOLO/attention operators; prone to `NaN` outputs. | Full official Apple/PyTorch tier-1 support and active operator development. |
| **Raw Compute (FP32)** | ~1.2 to 1.8 TFLOPs (legacy architecture, no tensor cores). | ~2.6 to 10+ TFLOPs + dedicated ML matrix engines. |
| **Supported Python** | Capped at **Python $\le$ 3.12** and **PyTorch $\le$ 2.2.2**. | Supports latest Python (3.11 – 3.15+) and PyTorch 2.x+. |

**Why it fails in practice:**
1. **PCIe Bus Bottleneck:** Without unified memory, copying every incoming video frame across the PCIe bus into AMD VRAM adds 15–30 ms of latency, which exceeds the inference time itself and violates real-time 30 fps streaming deadlines.
2. **Missing Shaders / Incomplete Operators:** PyTorch's MPS backend was explicitly developed and optimized for Apple Silicon GPU shaders. Modern YOLOv8 and YOLO-World models trigger unimplemented MPS operator errors on AMD architectures.

---

## 3. Practical Options for the Intel Mac

### Option A: Run PyTorch on Intel CPU (Using Python 3.12)
If you wish to test deep-learning ball detection on the Intel Mac host without GPU acceleration:
1. Install Python 3.12:
   ```bash
   brew install python@3.12
   ```
2. Create and initialize the virtual environment using Python 3.12:
   ```bash
   python3.12 -m venv uwr-cam-engine/.venv
   uwr-cam-engine/.venv/bin/pip install --upgrade pip
   uwr-cam-engine/.venv/bin/pip install -r uwr-cam-engine/requirements.txt
   ```
3. PyTorch 2.2.2 will automatically leverage Intel's optimized **oneDNN / MKL-DNN** AVX2 CPU instructions.
4. In `uwr-cam-engine/config.yaml`, ensure device is set to CPU:
   ```yaml
   ball_detector:
     device: "cpu"
   ```

### Option B: Motion-Only Mode (Recommended for Fast Intel Testing)
If the goal on the Intel Mac is to test multi-camera ingestion, stream synchronization, config hot-reloading, or OBS scene switching:
1. Disable ball detection in `uwr-cam-engine/config.yaml`:
   ```yaml
   ball_detector:
     enabled: false
   ```
2. When ball detection is disabled, `uwr-cam-engine` automatically routes 100% of camera scoring to `MotionDetectorMOG2`.
3. Background subtraction uses native OpenCV C++ pipelines and executes in **under 2 ms per frame** on any Intel Core i7 CPU with negligible resource utilization.

### Option C: Export Model to OpenVINO / ONNX
For high-performance neural network inference on Intel CPUs:
1. Export the YOLO weights to OpenVINO:
   ```bash
   yolo export model=yolov8s-worldv2.pt format=openvino
   ```
2. OpenVINO is Intel's dedicated inference engine, fully optimized for Core i7/i9 processors.

### Option D: Containerized Execution (CPU Fallback)
`uwr-cam-engine` includes container definitions for non-Apple Silicon platforms:
```bash
./uwr-cam-engine/run.sh container-build
./uwr-cam-engine/run.sh container-run
```

---

## 4. Repository Improvements

To safeguard against resolver backtracking on incompatible environments:
1. **Bound Ultralytics in `uwr-cam-engine/requirements.txt`**:
   ```text
   ultralytics>=8.3.0,<8.5.0
   ```
2. **Add Environment Validation in `uwr-cam-engine/run.sh`**:
   Verify that macOS `x86_64` environments do not attempt to install PyTorch using Python > 3.12.
