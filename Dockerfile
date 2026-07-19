# Fog-Cutter Hazard Enhancer
# Runs the processing headless (no preview window) and saves the result.

FROM python:3.11-slim

# OpenCV runtime dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
        libgl1 \
        libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN pip install --no-cache-dir opencv-python-headless numpy

COPY hazard_enhancer.py .

ENTRYPOINT ["python", "hazard_enhancer.py"]
