#!/bin/bash
# 生成 GIF 和 MP4 文件

IMAGE_FOLDER="/Users/ryotakusakai/Hengli/11-4ĥŻÂöĈÚ"
OUTPUT_FOLDER="$IMAGE_FOLDER"
BASE_NAME="[11-4动脉期]"

# FPS 列表
FPS_LIST="10 24 30"

echo "开始处理图片序列..."
echo "图片文件夹: $IMAGE_FOLDER"
echo ""

for fps in $FPS_LIST; do
    echo "正在处理 $fps FPS..."
    
    # 生成 MP4
    MP4_PATH="$OUTPUT_FOLDER/${BASE_NAME}_${fps}fps.mp4"
    /opt/homebrew/bin/ffmpeg -framerate $fps \
        -pattern_type glob -i "$IMAGE_FOLDER/*.jpg" \
        -c:v libx264 \
        -pix_fmt yuv420p \
        -y \
        "$MP4_PATH" 2>&1 | grep -E "(error|Error|frame=|video:)"
    
    if [ -f "$MP4_PATH" ]; then
        echo "✓ MP4 已生成: $(basename "$MP4_PATH")"
    fi
    
    # 生成 GIF (使用 ffmpeg)
    GIF_PATH="$OUTPUT_FOLDER/${BASE_NAME}_${fps}fps.gif"
    /opt/homebrew/bin/ffmpeg -framerate $fps \
        -pattern_type glob -i "$IMAGE_FOLDER/*.jpg" \
        -vf "split[s0][s1];[s0]palettegen[p];[s1][p]paletteuse" \
        -y \
        "$GIF_PATH" 2>&1 | grep -E "(error|Error|frame=|video:)"
    
    if [ -f "$GIF_PATH" ]; then
        echo "✓ GIF 已生成: $(basename "$GIF_PATH")"
    fi
    
    echo ""
done

echo "=================================================="
echo "✅ 全部生成完成!"
echo "=================================================="
echo ""
echo "生成的文件:"
for fps in $FPS_LIST; do
    echo "  • ${BASE_NAME}_${fps}fps.gif"
    echo "  • ${BASE_NAME}_${fps}fps.mp4"
done
