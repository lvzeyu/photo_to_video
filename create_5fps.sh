#!/bin/bash
# 生成 5 FPS 版本

IMAGE_FOLDER="/Users/ryotakusakai/Hengli/11-4ĥŻÂöĈÚ"
BASE_NAME="[11-4动脉期]"
FPS=5

echo "正在生成 5 FPS 版本..."

# MP4
ffmpeg -framerate $FPS -pattern_type glob -i "$IMAGE_FOLDER/*.jpg" -c:v libx264 -pix_fmt yuv420p -y "$IMAGE_FOLDER/${BASE_NAME}_${FPS}fps.mp4" 2>&1 | tail -5

# GIF
ffmpeg -framerate $FPS -pattern_type glob -i "$IMAGE_FOLDER/*.jpg" -vf "split[s0][s1];[s0]palettegen[p];[s1][p]paletteuse" -y "$IMAGE_FOLDER/${BASE_NAME}_${FPS}fps.gif" 2>&1 | tail -5

echo ""
echo "✅ 完成!"
ls -lh "$IMAGE_FOLDER/${BASE_NAME}_5fps".*
