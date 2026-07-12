# Endoscopy Diagnostic System

AI-assisted endoscopy video analysis using the trained **ResNet18** model from the Colab notebook (`_Res18_with_cropping_ROI_(layers).ipynb`).

## Features

- English medical interface with required patient information form
- Upload endoscopy videos (MP4, AVI, MOV, MKV, WMV, and more)
- Automatic video format conversion when needed
- Frame extraction with ROI crop + CLAHE preprocessing (matching the notebook)
- Binary classification: **Positive Inflammation** / **Negative Inflammation**
- Display of confidence score, extracted frames, and best representative frames
- Automatic PDF medical report generation with interpretation and recommendations

## Project Structure

```
endoscopy-app/
├── app.py
├── config.py
├── models/
│   └── resnet18_endoscopy.pth   ← required
├── src/
│   ├── preprocessing.py
│   ├── model.py
│   ├── video_processor.py
│   ├── video_converter.py
│   ├── predictor.py
│   └── report_generator.py
└── requirements.txt
```

## Step 1: Export Model from Colab

Run this in your Colab notebook after `res_model` is trained:

```python
import torch

torch.save(
    {
        "model_state_dict": res_model.state_dict(),
        "hidden_size": 347,
        "dropout": 0.5,
        "architecture": "resnet18",
        "positive_class": 1,
        "negative_class": 0,
        "img_size": 224,
    },
    "/content/drive/MyDrive/resnet18_endoscopy.pth",
)
```

Download the file and place it here:

```
endoscopy-app/models/resnet18_endoscopy.pth
```

## Step 2: Install Dependencies

```powershell
cd "C:\Users\CM\OneDrive\Desktop\endoscopy-app"
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
```

## Step 3: Run the App

```powershell
streamlit run app.py
```

Or double-click `run.bat`.

## Usage

1. Enter **Patient Name** and **Phone Number** (required)
2. Upload an endoscopy video under **Upload the Video**
3. Click **Analyze Video**
4. Review classification results, frames, and medical interpretation
5. Click **Download Report** for the PDF

## Notes

- Inference pipeline matches the notebook: ROI crop (0.85) → 224×224 → CLAHE → Normalize → ResNet18
- Final decision uses majority vote across analyzed frames
- This tool supports clinical review but does not replace specialist diagnosis
# AI-Driven-Application-for-Automated-Gastric-Inflammation-Diagnosis
# AI-Driven-Application-for-Automated-Gastric-Inflammation-Diagnosis
