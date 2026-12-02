# Frame Extraction & Roboflow Dataset Workflow

This guide provides clear, step-by-step instructions for extracting training frames from new Underwater Rugby (UWR) match video footage (`.mp4`) using the project's existing utility script (`scripts/extract_frames.py`), curating the images, and adding them to your existing project on [Roboflow](https://roboflow.com).

---

## 📋 Overview of the Pipeline

```
+--------------------+      scripts/extract_frames.py       +--------------------+
|  New MP4 Match     |  ==================================> |  Extracted Frames  |
|  Video Footage     |         (e.g., 0.5 - 1.0 FPS)        |   (JPEG quality 95)|
+--------------------+                                      +---------+----------+
                                                                      |
                                                              Curate / Prune
                                                                      |
                                                                      v
+--------------------+            Web UI or API             +--------------------+
| Roboflow Project   | <==================================  | Selected Training  |
| (Annotation/Train) |    (uwrballdetection/                | & Negative Samples |
+--------------------+     underwater-rugby-ball-detection) +--------------------+
```

---

## 🛠️ Prerequisites & Environment Setup

The extraction script requires Python with OpenCV (`cv2`). The **`uwr-cam-engine`** virtual environment already contains OpenCV and all required dependencies.

From the root directory of the repository (`uwr-cam/`), activate the virtual environment:

```bash
# Option A: Activate the virtual environment in your shell
source uwr-cam-engine/.venv/bin/activate

# Option B: Run commands directly with the venv python binary
./uwr-cam-engine/.venv/bin/python3 scripts/extract_frames.py --help
```

---

## 1. Preparing the Video & Extracting Frames

### How `scripts/extract_frames.py` Works

- **Input**: The script expects `--input-dir` pointing to a **directory** containing one or more `.mp4` video files.
  > ⚠️ **Important Pitfall**: `scripts/extract_frames.py` scans a directory (`*.mp4`). Do **not** pass the video file path directly as `--input-dir /path/video.mp4`; pass the directory containing the video instead.
- **Output**: Full-resolution JPEGs (JPEG quality 95) saved to `--output-dir` (default: `datasets/raw`), named as:  
  `{video_stem}_frame_{frame_index:06d}.jpg`
- **Sampling Rate (`--fps`)**: Rate of extraction in frames per second (default: `1.0`).
  - **`1.0` FPS**: Standard choice. For a 10-minute video, extracts ~600 frames.
  - **`0.5` FPS**: Recommended for full matches (one frame every 2 seconds). Extracts ~150 frames per 5 minutes to avoid redundant consecutive frames.
  - **`2.0` FPS**: Useful for short, dynamic goal scrum clips with fast ball movement.

---

### Step 1.1: Organize Your Video File

Create a dedicated folder for your incoming video so other simulator files are not unintentionally processed:

```bash
# Create a dedicated input folder
mkdir -p datasets/incoming_video

# Copy or move your new MP4 video into this folder
cp /path/to/your_new_match.mp4 datasets/incoming_video/
```

---

### Step 1.2: Run the Extraction Script

Run the extraction script, specifying your input directory, target output directory, and desired FPS:

```bash
./uwr-cam-engine/.venv/bin/python3 scripts/extract_frames.py \
  --input-dir datasets/incoming_video \
  --output-dir datasets/new_video_frames \
  --fps 0.5
```

**Expected Log Output:**
```
2026-11-25 23:00:00 [INFO] Found 1 MP4 file(s) in /Users/.../uwr-cam/datasets/incoming_video
2026-11-25 23:00:00 [INFO] Processing your_new_match.mp4 (18000 frames, 30.0 fps) -> sampling every 60 frames (~0.5 fps)...
2026-11-25 23:00:15 [INFO] Saved 300 frames from your_new_match.mp4
2026-11-25 23:00:15 [INFO] Extraction complete! Total 300 frames saved to /Users/.../uwr-cam/datasets/new_video_frames
```

---

## 2. Curating the Extracted Frames (Recommended)

Before uploading to Roboflow, spend 2–3 minutes quickly reviewing the images in Finder or your image viewer:

1. **Delete non-gameplay frames**: Remove frames taken before the camera was submerged, during half-time breaks, or when the view was completely blocked by a stationary diver's back.
2. **Keep Diverse Views**:
   - Clear views of the white/partially marked ball in open water.
   - Goal basket defense action and bottom-of-the-pool scrums.
   - Long shots (where the ball is small) and close-ups.
3. **Keep Negative Examples (Crucial)**:
   - **Do not delete all frames without a ball!**
   - Keep 10–20% frames showing player scrums, white caps, water reflections, surface bubbles, and the metal basket **where no ball is present**.
   - These are uploaded unannotated as **negative background samples**, teaching the YOLO model not to generate false-positive detections on white swim caps or air bubbles.

---

## 3. Adding Extracted Frames to Roboflow

Your existing Roboflow project details:
- **Workspace**: `uwrballdetection`
- **Project**: `underwater-rugby-ball-detection`
- **Project URL**: [https://app.roboflow.com/uwrballdetection/underwater-rugby-ball-detection](https://app.roboflow.com/uwrballdetection/underwater-rugby-ball-detection)
- **Target Class**: `ball`

You can add your images either through the **Web UI** (recommended for ease of visual review) or via the **Python SDK / CLI**.

---

### Option A: Upload via Roboflow Web UI (Recommended)

1. **Open the Project Dashboard**:
   - Navigate to [https://app.roboflow.com/uwrballdetection/underwater-rugby-ball-detection](https://app.roboflow.com/uwrballdetection/underwater-rugby-ball-detection).
2. **Open the Upload Screen**:
   - Click the **"Upload Data"** button in the left sidebar or the top-right button.
3. **Select Your Frames**:
   - Drag and drop the folder `datasets/new_video_frames/` (or select all curated `.jpg` files) into the drop zone.
   - Roboflow will calculate file hashes and automatically ignore any exact duplicate images.
4. **Choose Split / Assignment**:
   - **Option 1 (Auto-Split)**: Keep "Split Images Between Train/Valid/Test" checked (default ratio: 70% Train, 20% Valid, 10% Test).
   - **Option 2 (Unassigned)**: If you want to annotate them first before assigning splits, select "Assign to an Annotation Job" or leave unassigned.
5. **Confirm Upload**:
   - Click **"Save and Continue"**. The images are uploaded to your project cloud.

---

### Option B: Upload via Roboflow Python SDK (Scripted)

If you have a large batch or prefer a command-line script:

1. **Install Roboflow SDK** in the engine virtualenv:
   ```bash
   ./uwr-cam-engine/.venv/bin/pip install roboflow
   ```

2. **Retrieve Your Private API Key**:
   - Go to [Roboflow Account Settings](https://app.roboflow.com/account) -> **Roboflow API** -> Copy your Private API Key.

3. **Upload Using a Short Python Command**:
   ```bash
   ./uwr-cam-engine/.venv/bin/python3 - << 'EOF'
   import os
   from pathlib import Path
   from roboflow import Roboflow

   API_KEY = os.environ.get("ROBOFLOW_API_KEY", "YOUR_ROBOFLOW_API_KEY")
   rf = Roboflow(api_key=API_KEY)
   project = rf.workspace("uwrballdetection").project("underwater-rugby-ball-detection")

   frames_dir = Path("datasets/new_video_frames")
   images = list(frames_dir.glob("*.jpg"))
   print(f"Uploading {len(images)} images to Roboflow...")

   for idx, img_path in enumerate(images, start=1):
       print(f"[{idx}/{len(images)}] Uploading {img_path.name}...")
       project.upload(
           image_path=str(img_path),
           num_retry_uploads=3
       )

   print("Upload complete!")
   EOF
   ```

---

## 4. Annotation Best Practices for Underwater Rugby

When annotating in Roboflow:

1. **Bounding Box Fit**:
   - Draw a tight bounding box around the spherical boundary of the ball.
   - Label class: **`ball`** (exact match to existing dataset classes).
2. **Partial Occlusions**:
   - When the ball is partially obscured by a player's arm or body, draw the box around the *visible portion* of the ball if at least ~30% is visible.
   - If the ball is completely buried under bodies and invisible, **do not annotate** that frame.
3. **Motion Blur & Caustics**:
   - Fast underwater passes often cause motion streaks or light caustics across the ball surface.
   - If human eyes can still identify it as the ball, annotate it. This teaches YOLO to handle high-speed play.
4. **Negative Frames**:
   - When reviewing frames with no ball, approve them with **0 annotations**. Roboflow automatically treats them as negative background samples.

---

## 5. Next Steps: Generating a New Dataset Version & Retraining

Once your annotations are completed in Roboflow:

### 5.1. Generate a New Version
1. In Roboflow, navigate to **"Generate"** in the sidebar.
2. Select **Preprocessing**:
   - Auto-Orient: `On`
   - Resize: `Stretch to 640x640`
3. Select **Augmentations** (optional, recommended for pool lighting variations):
   - Brightness: `±15%`
   - Contrast: `±15%`
4. Click **"Generate"** (e.g. Version 3).

### 5.2. Download and Extract to `model-training/`
1. Click **"Export Dataset"** -> Select format **"YOLOv8"** -> Download zip.
2. Unzip into `model-training/`:
   ```bash
   unzip "Underwater Rugby Ball Detection.v3-*.zip" -d model-training/
   ```
3. Update the `dataset` symlink to point to the new version:
   ```bash
   ln -sfn "Underwater Rugby Ball Detection.v3-*" model-training/dataset
   ```

### 5.3. Retrain Using Apple Silicon Metal Acceleration (MPS)
Run the project's training script using hardware acceleration:

```bash
./uwr-cam-engine/.venv/bin/python3 scripts/train_yolo.py \
  --data model-training/dataset/data.yaml \
  --model yolov8n.pt \
  --epochs 100 \
  --batch 16 \
  --imgsz 640 \
  --device mps \
  --name yolov8n_uwr_ball_v3
```

The resulting weights will be saved to `weights/custom_ball/yolov8n_uwr_ball_v3/weights/best.pt`.
You can evaluate its accuracy on your match footage using:

```bash
./uwr-cam-engine/.venv/bin/python3 scripts/eval_yolo.py \
  --video datasets/incoming_video/your_new_match.mp4 \
  --weights weights/custom_ball/yolov8n_uwr_ball_v3/weights/best.pt \
  --device mps
```
