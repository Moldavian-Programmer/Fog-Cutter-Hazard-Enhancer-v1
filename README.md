# Fog-Cutter Hazard Enhancer

A computer vision tool in Python and OpenCV that processes low-visibility road images and videos and highlights the drivable part of the road as a green HUD overlay.

## Features

- Works on images, videos, or a whole folder.
- Pipeline: grayscale, blur, top-hat and Sobel hazard map, thresholding, lane detection, and a road overlay.
- Optional four-panel live debug view.
- Saves the result as an image or video.

## Tech

Python, OpenCV, NumPy. Test videos are tracked with Git LFS.

## Run

```
pip install opencv-python numpy
mkdir outputs
python hazard_enhancer.py --input "data/videos/IMG_9848.mov" --output "outputs/result.mp4" --resize-width 640 --live-debug --threshold-bias -5
```

Press `q` or `Esc` to stop the preview.
