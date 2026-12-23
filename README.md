# 微信视频号下载器（开箱即用版）

把 [ltaoo/wx_channels_download](https://github.com/ltaoo/wx_channels_download) v261123 的 Windows 版、
所需的 FFmpeg、默认配置和中文使用文档打包在一起。克隆或下载本仓库后，两步即可使用，
不必再去找 Release、装 ffmpeg 或踩音频导出失败的坑。

> 仅用于个人离线保存自己有权观看的内容。请尊重创作者版权，不要二次分发或商用。

## 快速开始

1. 获取项目（二选一）：
   ```bash
   git clone https://github.com/xizhu-xizhu/wechat_shi_pin_hao_download.git
   ```
   或在仓库页面点 **Code → Download ZIP** 并解压。
2. 双击 `run.bat`：自动请求管理员权限、**自动解压 `ffmpeg.exe` 并加入 PATH**、启动工具；
   看到"代理服务启动成功"后保持窗口开着。
   （`setup.bat` 是可选的自检脚本，只想提前解压 ffmpeg 时才需要跑。）
3. 在 PC 微信里打开想保存的视频号视频，播放几秒后暂停，点页面上多出来的"下载"按钮。
4. 用完在工具窗口按 **Ctrl+C** 退出（不要直接关窗口，否则系统代理可能残留）。

> `ffmpeg.exe` 是"下载音频/mp3"的必需组件。换到新目录、重新 clone 或重新解压 ZIP 后，
> 也要从**那个新目录**启动 `run.bat`，它会自动再把 ffmpeg 准备好。

详细步骤见下方文档。

## 文档

| 文档 | 内容 |
|---|---|
| [安装指南](docs/01-安装指南.md) | 环境要求、获取项目、setup.bat、证书与系统代理、目录说明、升级 |
| [操作手册](docs/02-操作手册.md) | 完整下载流程、清晰度档位选择、音频导出、批量下载、正确退出 |
| [常见问题与排错](docs/03-常见问题与排错.md) | 下载按钮不出现、音频失败、代理残留、档位大小差异等实战排错 |

## 目录结构

```
wechat_shi_pin_hao_download/
├── README.md                 本文件
├── CHECKSUMS.md              文件校验值
├── setup.bat                 可选：提前解压 ffmpeg + 自检
├── run.bat                   一键启动：自检/解压 ffmpeg、提权、注入 PATH
├── wx_video_download.exe     主程序（v261123 Windows x86_64）
├── config.yaml               默认配置（下载目录、代理端口等）
├── LICENSE                   上游项目 MIT 许可证
├── assets/
│   ├── ffmpeg.zip            FFmpeg v9.0.2 压缩包（解压后才是 ffmpeg.exe）
│   ├── wx_video_download_v261123_windows_x86_64.zip   官方原始分发包
│   └── wx_video_download_checksums.txt                 上游官方校验文件
└── docs/                     三份中文文档
```

运行时会生成 `data.db*`、`cache/` 等文件（含浏览历史与临时密钥），已在 `.gitignore` 中排除，
**不要提交这些内容**。

## 工作原理（简版）

工具在本机启动一个 HTTPS 代理（默认 `127.0.0.1:2023`），首次运行自动安装根证书并修改系统代理；
随后在微信视频号页面中注入脚本，拦截接口响应里的视频地址与 `decode_key`，
用 Isaac64 生成的 128 KB 密钥流 XOR 解密视频前 128 KB，边下载边写出 mp4。
因为视频号不提供独立音频流，"下载音频"是先下载完整视频、再用 ffmpeg 提取音轨转 mp3。

## 版本与来源

- 主程序：`wx_channels_download` v261123，MIT（见 `LICENSE`），
  [上游 Releases](https://github.com/ltaoo/wx_channels_download/releases)。
- `ffmpeg.exe`：来自 [`imageio-ffmpeg` 0.8.2](https://pypi.org/project/imageio-ffmpeg/) 附带的
  FFmpeg v9.0.2 Windows 静态构建（`9.0.2-essentials_build-www.gyan.dev`，含 libmp3lame，GPL 构建）。
  构建来源见 [gyan.dev FFmpeg Builds](https://www.gyan.dev/ffmpeg/builds/)，
  源码与许可证见 [FFmpeg 官网](https://ffmpeg.org/legal.html)。
  为规避 GitHub 单文件 100 MB 上限，仓库内存的是 `assets/ffmpeg.zip`，
  由 `run.bat`（或 `setup.bat`）自动解压，并在启动时把项目目录加入 PATH。
- 文档与脚本由本仓库整理，记录了一次完整实战（含三个清晰度档位的实测数据与音频失败原因）。
