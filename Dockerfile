
FROM python:3.10-slim

ENV DEBIAN_FRONTEND=noninteractive
ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    git \
    wget \
    cmake \
    libgl1 \
    libglib2.0-0 \
    libsm6 \
    libxext6 \
    libxrender1 \
    libopenblas0 \
    libgomp1 \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir \
    torch==1.12.0+cpu \
    torchvision==0.13.0+cpu \
    --extra-index-url https://download.pytorch.org/whl/cpu

RUN git clone https://github.com/Girish-Krishnan/Wavelet-CLIP.git /app/Wavelet_CLIP

RUN pip install --no-cache-dir \
    numpy==1.21.5 \
    pandas==1.4.2 \
    Pillow==9.0.1 \
    imageio==2.9.0 \
    imgaug==0.4.0 \
    tqdm==4.61.0 \
    scipy==1.7.3 \
    seaborn==0.11.2 \
    pyyaml==6.0 \
    imutils==0.5.4 \
    opencv-python==4.6.0.66 \
    scikit-image==0.19.2 \
    scikit-learn==1.0.2 \
    albumentations==1.1.0 \
    timm==0.6.12 \
    einops \
    transformers \
    simplejson \
    pytorch_wavelets \
    git+https://github.com/openai/CLIP.git

COPY . .

# Keep the container running temporarily
CMD ["python", "-m", "http.server", "10000", "--bind", "0.0.0.0"]
