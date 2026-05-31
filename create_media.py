#!/usr/bin/env python3
"""
将按编号顺序排列的图片生成 GIF 和 MP4 文件
"""

import os
import subprocess
from pathlib import Path
from PIL import Image
import cv2
import numpy as np

def get_sorted_images(folder_path):
    """获取按编号顺序排列的图片列表"""
    images = sorted(Path(folder_path).glob("*.jpg"))
    return [str(img) for img in images]

def create_gif(image_list, output_path, fps):
    """使用 PIL 创建 GIF"""
    frames = [Image.open(img) for img in image_list]
    duration = int(1000 / fps)  # 毫秒
    frames[0].save(
        output_path,
        save_all=True,
        append_images=frames[1:],
        duration=duration,
        loop=0,  # 无限循环
        optimize=False
    )
    print(f"✓ GIF 已生成: {output_path}")

def create_mp4(image_list, output_path, fps):
    """使用 OpenCV 创建 MP4"""
    img = cv2.imread(image_list[0])
    height, width = img.shape[:2]
    
    fourcc = cv2.VideoWriter_fourcc(*'mp4v')
    out = cv2.VideoWriter(output_path, fourcc, fps, (width, height))
    
    for img_path in image_list:
        frame = cv2.imread(img_path)
        out.write(frame)
    
    out.release()
    print(f"✓ MP4 已生成: {output_path}")

def main():
    # 配置
    image_folder = "/Users/ryotakusakai/Hengli/11-4ĥŻÂöĈÚ"
    output_folder = image_folder  # 输出到同一文件夹
    base_name = "[11-4动脉期]"
    fps_list = [10, 24, 30]
    
    # 获取图片列表
    image_list = get_sorted_images(image_folder)
    print(f"找到 {len(image_list)} 张图片\n")
    
    if not image_list:
        print("❌ 没有找到图片!")
        return
    
    # 为每个 FPS 生成 GIF 和 MP4
    for fps in fps_list:
        print(f"\n正在处理 {fps} FPS...")
        
        # GIF
        gif_path = os.path.join(output_folder, f"{base_name}_{fps}fps.gif")
        create_gif(image_list, gif_path, fps)
        
        # MP4
        mp4_path = os.path.join(output_folder, f"{base_name}_{fps}fps.mp4")
        create_mp4(image_list, mp4_path, fps)
    
    print("\n" + "="*50)
    print("✅ 全部生成完成!")
    print("="*50)
    print("\n生成的文件:")
    for fps in fps_list:
        print(f"  • {base_name}_{fps}fps.gif")
        print(f"  • {base_name}_{fps}fps.mp4")

if __name__ == "__main__":
    main()
