# 文件校验值

下载或克隆后，可用 PowerShell 校验文件完整性：

```powershell
Get-FileHash .\wx_video_download.exe -Algorithm SHA256
Get-FileHash .\assets\ffmpeg.zip -Algorithm SHA256
Get-FileHash .\assets\wx_video_download_v261123_windows_x86_64.zip -Algorithm SHA256
```

| 文件 | 大小（字节） | SHA256 |
|---|---|---|
| `wx_video_download.exe` | 14,855,168 | `5e0a943793f44b22dab938b0a0b49a7ce6c20a5a6119389c93f1495dda082d79` |
| `assets/ffmpeg.zip` | 38,723,153 | `fd7e29eb44fd7d4afd7c2c71e17e6241e1b02db3e2cdb780894805e12490e8a4` |
| `assets/wx_video_download_v261123_windows_x86_64.zip` | 14,856,983 | `f8cdaefafa43f660d5af8609be6fef0ecad097bc353b3c2fd8682113058fb47d` |

官方分发包的校验值与 `assets/wx_video_download_checksums.txt`（上游 v261123 release 附带）中
`wx_video_download_v261123_windows_x86_64.zip` 一行一致，可用于确认程序未被篡改。

`setup.bat` 解压 `assets/ffmpeg.zip` 后得到的 `ffmpeg.exe`
（105,423,872 字节，FFmpeg `9.0.2-essentials_build-www.gyan.dev`）
不直接入库，因为 GitHub 对单个文件有 100 MB 上限。
