# ThreatLens AI – Intelligent Deepfake Detection System

**AI-Powered Cybersecurity | Image Authenticity Detection | Deep Learning**

## About the Project

ThreatLens AI is an intelligent cybersecurity application designed to identify manipulated and AI-generated images using deep learning techniques.

With the increasing use of artificial intelligence to create realistic fake images, detecting digital manipulation has become an important cybersecurity challenge.

ThreatLens AI analyzes uploaded images and classifies them as **Real or Fake** using trained deep learning models. It aims to help users identify potentially manipulated digital content and improve digital media authenticity awareness.

## Key Features

- **AI-Based Deepfake Detection:** Identifies potentially manipulated images using deep learning.
- **Multiple Model Support:** Supports different architectures such as CNN, ResNet, Inception, ViT and Xception.
- **Image Classification:** Classifies uploaded images as Real or Fake.
- **Performance Analysis:** Evaluates model performance using accuracy and ROC-AUC.
- **Model Training:** Allows training and validation using real and fake image datasets.
- **Scalable Architecture:** Supports experimentation with different deep learning models.

## Repository Structure

```text
threatlens-ai/
│
├── deepfake_detection/
│   ├── dataset.py       # Dataset definitions
│   ├── main.py          # Main application entry point
│   ├── models.py        # Deep learning model architectures
│   └── train.py         # Model training utilities
│
├── requirements.txt     # Python dependencies
├── Dockerfile           # Docker environment configuration
├── Project_Report.pdf   # Project documentation
└── README.md            # Project overview
```

## Technologies Used

- **Programming Language:** Python
- **Deep Learning Framework:** PyTorch
- **Model Library:** timm
- **Models:** CNN, ResNet, Inception, Vision Transformer (ViT), Xception and Wavelet-CLIP
- **Evaluation Metrics:** Accuracy and ROC-AUC
- **Dataset:** DFWild Cup Dataset
- **Environment:** Docker

## Dataset

The project uses the DFWild Cup dataset, containing real and manipulated images.

The dataset should be arranged into the following directory structure:

```text
dataset/
│
├── train_real/
├── train_fake/
├── valid_real/
└── valid_fake/
```

- `train_real/` – Real images used for training.
- `train_fake/` – Fake images used for training.
- `valid_real/` – Real images used for validation.
- `valid_fake/` – Fake images used for validation.

## Installation

Clone the repository:

```bash
git clone https://github.com/YOUR-USERNAME/threatlens-ai.git
```

Navigate to the project directory:

```bash
cd threatlens-ai
```

Install the required dependencies:

```bash
pip install -r requirements.txt
```

## Model Training

ThreatLens AI supports multiple deep learning architectures.

Example command for training a ResNet model:

```bash
python -m deepfake_detection.main \
    --model resnet \
    --train-real path/to/train_real \
    --train-fake path/to/train_fake \
    --val-real path/to/valid_real \
    --val-fake path/to/valid_fake \
    --epochs 20 \
    --batch-size 32 \
    --save-model resnet.pth
```

## Supported Models

| Model | Description |
|---|---|
| Basic CNN | Basic convolutional neural network |
| ResNet | Residual neural network |
| Inception | Multi-scale feature extraction |
| ViT | Vision Transformer |
| Xception | Depthwise separable convolution architecture |
| Wavelet-CLIP | Wavelet-based and CLIP-related approach |

## Model Evaluation

The system evaluates trained models using:

- Accuracy
- ROC-AUC
- Validation performance
- Real vs Fake classification results

These metrics help assess how effectively the models distinguish between authentic and manipulated images.

## Future Enhancements

- Real-time deepfake image detection.
- Video deepfake detection.
- Audio authenticity analysis.
- Explainable AI for identifying manipulated image regions.
- User-friendly web interface for image uploads.
- Confidence scores and detailed detection reports.
- Digital media verification dashboard.

## Project Objective

The primary objective of ThreatLens AI is to strengthen digital media security by using artificial intelligence and deep learning to identify potentially manipulated images and support digital authenticity verification.

## License and Acknowledgements

This project adapts ideas and baseline implementations from publicly available deepfake detection research.

Original implementation and research credits should be retained and acknowledged in accordance with the original repository's MIT License.

**Project Name:** ThreatLens AI  
**Category:** Cybersecurity / Artificial Intelligence / Deep Learning  
**Repository:** `threatlens-ai`
