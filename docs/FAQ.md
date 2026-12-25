# 常见问题 / FAQ — Win10 LTSC 2019 Install Kit

## 简体中文

### Q：批处理打开后中文是乱码还能运行吗？

不能，说明文件编码被改成 UTF-8 或 ANSI 不匹配。请重新下载原始文件，或用支持 GBK 的编辑器另存为 GBK / ANSI 并保持 `chcp 936`。

### Q：为什么一键优化里提示找不到 .NET 3.5 源？

LTSC 2019 默认不含 .NET 3.5；需要准备与系统版本匹配的离线源并在管理员命令行用 DISM 启用，脚本只给出提示与检查，不联网下载。

### Q：`装完验收.bat` 的报告在哪里？

报告写在脚本所在目录（通常是 `scripts\验收报告.txt` 或同目录的文本文件），以管理员身份运行才能读取全部硬件与系统信息。

### Q：安装后缺少驱动怎么办？

按 `docs/驱动下载清单.md` 的官方来源和顺序安装芯片组、显卡、网卡、声卡等驱动；不要使用捆绑的第三方驱动包。

### Q：能用于 Windows 11 吗？

不建议。本套件面向 Windows 10 Enterprise LTSC 2019 x64 的组件与批处理命令编写，Windows 11 的界面、服务名和默认配置可能不同。

### Q：文档里提到的旧引用修正了吗？

旧版曾有一处失效的文档引用，现已在 `docs/装系统分步清单.md` 修正为按本清单与《驱动下载清单》执行，相关验收项也已同步更新。

## English

### Q: Chinese looks garbled when opening the batch file.

Do not run it in that state — the encoding was changed away from GBK. Re-download the original file or re-save as GBK/ANSI in a GBK-aware editor while keeping `chcp 936`.

### Q: One-click tuning says the .NET 3.5 source is missing.

LTSC 2019 does not include .NET 3.5 by default. Prepare an offline source matching your build and enable it with DISM in an elevated prompt; the script only checks and prompts, it does not download.

### Q: Where is the acceptance report?

It is written beside the script (normally a text file in `scripts\`). Run as administrator so all hardware and system information can be read.

### Q: Drivers are missing after install.

Use the official sources and order in `docs/驱动下载清单.md` for chipset, GPU, NIC and audio drivers; avoid bundled third-party driver packs.

### Q: Can I use it on Windows 11?

Not recommended. The kit targets Windows 10 Enterprise LTSC 2019 x64 components and batch commands; Windows 11 UI, service names and defaults may differ.

### Q: Does any doc still mention the ordering document?

An older revision had a stale reference; `docs/装系统分步清单.md` now points to this guide plus the driver checklist, and the related checklist items were updated.
