# Figure 转视频说明

这个仓库用于把 `Figure/` 里的按序图片转成 `GIF/` 和 `MP4/` 视频文件。

## 目录约定

脚本会自动识别两种常见结构：

1. `Figure/某个序列/` 下直接放 `.jpg` 图片。
2. `Figure/某个日期或主题/` 下再包含多个 `SER_*` 子目录，每个子目录里放一组 `.jpg` 图片。

输出结果会写到仓库根目录的 `GIF/` 和 `MP4/` 文件夹。

## 前置条件

需要先安装 `ffmpeg`。

macOS 可以用 Homebrew 安装：

```bash
brew install ffmpeg
```

如果你要运行 `create_media.py` 这类 Python 脚本，还需要一个 Python 环境，并安装这些依赖：

- `Pillow`
- `opencv-python`
- `numpy`

## 配置 Python 环境

需要使用 conda 创建独立环境，避免污染系统 Python。

### 1. 创建 conda 环境

```bash
conda create -n figure-video python=3.11 -y
```

### 2. 激活环境

```bash
conda activate figure-video
```

### 3. 安装依赖

```bash
conda install -c conda-forge pillow opencv numpy -y
```

### 4. 验证安装

```bash
python -c "from PIL import Image; import cv2; import numpy; print('Python env OK')"
```

以后每次进入仓库后，先执行 `conda activate figure-video` 再运行脚本。

### Windows 版本

如果你在 Windows 上使用，可以用 PowerShell 完成同样的流程。

#### 1. 安装 ffmpeg

如果你安装了 `winget`：

```powershell
winget install Gyan.FFmpeg
```

如果你使用 `choco`：

```powershell
choco install ffmpeg
```

#### 2. 创建并激活 conda 环境

```powershell
conda create -n figure-video python=3.11 -y
conda activate figure-video
```

#### 3. 安装依赖

```powershell
conda install -c conda-forge pillow opencv numpy -y
```

#### 4. 验证安装

```powershell
python -c "from PIL import Image; import cv2; import numpy; print('Python env OK')"
```

## 生成全部 Figure 视频

推荐直接运行批处理脚本，它会扫描整个 `Figure/` 目录，并为每个图片序列生成视频：

```bash
bash batch_generate.sh
```

默认会生成两个帧率版本：`5fps` 和 `10fps`。

## 只处理单个文件夹

如果你只想处理某一个新的 `Figure` 文件夹，可以用下面两种方式之一：

### 方式一：修改 `create_media.sh`

把脚本中的 `IMAGE_FOLDER` 改成你的新图片文件夹路径，然后运行：

```bash
bash create_media.sh
```

它会为同一组图片生成多个帧率版本的 `GIF` 和 `MP4`。

### 方式二：修改 `create_5fps.sh`

如果你只需要 5 FPS 版本，修改 `IMAGE_FOLDER` 后运行：

```bash
bash create_5fps.sh
```

## 输出命名规则

文件名通常会按下面的格式生成：

```text
[文件夹名]_5fps.gif
[文件夹名]_5fps.mp4
[文件夹名]_10fps.gif
[文件夹名]_10fps.mp4
```

如果来源是 `SER_*` 子目录，脚本会把上层目录名和子目录名一起拼进输出名。

## 新增一个 Figure 文件夹时怎么做

1. 把图片按顺序放进 `Figure/新文件夹/` 或 `Figure/新文件夹/SER_1/` 这类目录。
2. 确保图片后缀是 `.jpg`，并且文件名可以按排序正确排列。
3. 运行 `bash batch_generate.sh`。
4. 到 `GIF/` 和 `MP4/` 里查看生成结果。

## 注意

`Figure/`、`GIF/`、`MP4/` 和 `Archive.zip` 这类大文件/生成物已经被加入 `.gitignore`，避免误提交到 GitHub。