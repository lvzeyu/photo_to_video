#!/bin/bash
# 批量生成 GIF 和 MP4 - 支持所有 Figure 文件夹

BASE_DIR="/Users/ryotakusakai/Hengli"
FIGURE_DIR="$BASE_DIR/Figure"
GIF_OUTPUT_DIR="$BASE_DIR/GIF"
MP4_OUTPUT_DIR="$BASE_DIR/MP4"
FPS_LIST="5 10"

# 创建输出文件夹
mkdir -p "$GIF_OUTPUT_DIR" "$MP4_OUTPUT_DIR"

echo "============================================"
echo "批量生成 GIF 和 MP4"
echo "============================================"
echo ""

# 自动发现序列目录：
# 1) 若一级目录下直接有 jpg，则该一级目录是一个序列
# 2) 若一级目录下有 SER_* 子目录，则每个 SER_* 子目录是一个序列
mapfile -t TOP_DIRS < <(find "$FIGURE_DIR" -mindepth 1 -maxdepth 1 -type d | sort)

for top_dir in "${TOP_DIRS[@]}"; do
    folder_name="$(basename "$top_dir")"

    # 情况 1：一级目录直接是图片序列
    root_jpg_count=$(find "$top_dir" -maxdepth 1 -type f -name '*.jpg' | wc -l)
    if [ "$root_jpg_count" -gt 0 ]; then
        image_path="$top_dir"
        output_basename="[$folder_name]"

        echo "正在处理: $output_basename ($root_jpg_count 张图片)"
        for fps in $FPS_LIST; do
            gif_path="$GIF_OUTPUT_DIR/${output_basename}_${fps}fps.gif"
            mp4_path="$MP4_OUTPUT_DIR/${output_basename}_${fps}fps.mp4"

            ffmpeg -framerate $fps \
                -pattern_type glob -i "$image_path/*.jpg" \
                -c:v libx264 \
                -pix_fmt yuv420p \
                -y \
                "$mp4_path" 2>&1 | grep -E "(frame=|video:)" | tail -1

            ffmpeg -framerate $fps \
                -pattern_type glob -i "$image_path/*.jpg" \
                -vf "split[s0][s1];[s0]palettegen[p];[s1][p]paletteuse" \
                -y \
                "$gif_path" 2>&1 | grep -E "(frame=|video:)" | tail -1

            echo "  ✓ ${output_basename}_${fps}fps.gif / .mp4"
        done
        echo ""
    fi

    # 情况 2：SER_* 子目录是图片序列
    mapfile -t SER_DIRS < <(find "$top_dir" -mindepth 1 -maxdepth 1 -type d -name 'SER_*' | sort)
    for ser_dir in "${SER_DIRS[@]}"; do
        ser_name="$(basename "$ser_dir")"
        image_count=$(find "$ser_dir" -maxdepth 1 -type f -name '*.jpg' | wc -l)

        if [ "$image_count" -eq 0 ]; then
            continue
        fi

        image_path="$ser_dir"
        output_basename="${folder_name}_${ser_name}"

        echo "正在处理: $output_basename ($image_count 张图片)"
        for fps in $FPS_LIST; do
            gif_path="$GIF_OUTPUT_DIR/${output_basename}_${fps}fps.gif"
            mp4_path="$MP4_OUTPUT_DIR/${output_basename}_${fps}fps.mp4"

            ffmpeg -framerate $fps \
                -pattern_type glob -i "$image_path/*.jpg" \
                -c:v libx264 \
                -pix_fmt yuv420p \
                -y \
                "$mp4_path" 2>&1 | grep -E "(frame=|video:)" | tail -1

            ffmpeg -framerate $fps \
                -pattern_type glob -i "$image_path/*.jpg" \
                -vf "split[s0][s1];[s0]palettegen[p];[s1][p]paletteuse" \
                -y \
                "$gif_path" 2>&1 | grep -E "(frame=|video:)" | tail -1

            echo "  ✓ ${output_basename}_${fps}fps.gif / .mp4"
        done
        echo ""
    done
done

echo "============================================"
echo "✅ 全部生成完成!"
echo "============================================"
echo ""
echo "📁 输出位置:"
echo "  GIF: $GIF_OUTPUT_DIR"
echo "  MP4: $MP4_OUTPUT_DIR"
echo ""
echo "📊 生成统计:"
echo "  GIF 文件: $(ls -1 "$GIF_OUTPUT_DIR"/*.gif 2>/dev/null | wc -l) 个"
echo "  MP4 文件: $(ls -1 "$MP4_OUTPUT_DIR"/*.mp4 2>/dev/null | wc -l) 个"
