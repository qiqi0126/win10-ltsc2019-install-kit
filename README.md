# Win10 LTSC 2019 Install Kit · 装机与优化套件 / Setup & Tuning Kit

<p align="center">
  <img src="https://cdn.jsdelivr.net/gh/qiqi0126/win10-ltsc2019-install-kit@main/assets/icon.png" alt="Win10 LTSC 2019 Install Kit icon" width="180" height="180">
</p>

<p align="center">
  <strong>面向 Windows 10 Enterprise LTSC 2019 x64 的分步装机清单（Legacy + MBR / UEFI + GPT 双路线，含低端机与特殊机型 / 保留数据适配）、驱动核对、一键优化、验收脚本、官方软件与开荒清单及 A4 速查页。</strong><br>
  <strong>Step-by-step setup guides (Legacy + MBR and UEFI + GPT routes, with low-end and special-machine / data-preserving guidance), driver checklists, one-click tuning, acceptance checks, official software / first-boot checklist and printable A4 quick cards for Windows 10 Enterprise LTSC 2019 x64.</strong>
</p>

<p align="center">
  <a href="LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-2563EB.svg"></a>
  <a href="CHANGELOG.md"><img alt="Version: v1.0.5" src="https://img.shields.io/badge/version-v1.0.5-7C3AED.svg"></a>
  <a href="docs/ARCHITECTURE.md"><img alt="Platform: Windows 10 LTSC 2019 x64" src="https://img.shields.io/badge/platform-Windows%2010%20LTSC%202019%20x64-0078D6.svg"></a>
  <a href="docs/ARCHITECTURE.md"><img alt="Runtime: Batch + PowerShell" src="https://img.shields.io/badge/runtime-Batch%20%2B%20PowerShell-5391FE.svg"></a>
  <a href="docs/ARCHITECTURE.md"><img alt="Stack: Setup Docs + Tuning + Print" src="https://img.shields.io/badge/stack-Setup%20Docs%20%2B%20Tuning%20%2B%20Print-512BD4.svg"></a>
  <a href="#文档索引"><img alt="Docs: Bilingual 中/EN" src="https://img.shields.io/badge/docs-Bilingual%20%E4%B8%AD%2FEN-10B981.svg"></a>
</p>

<p align="center">
  <a href="#简体中文">简体中文</a> · <a href="#english">English</a> · <a href="docs/ARCHITECTURE.md">架构 ARCHITECTURE.md</a> · <a href="docs/FAQ.md">常见问题 FAQ</a>
</p>

---

## 简体中文

### 项目简介

**Win10 LTSC 2019 Install Kit（Windows 10 Enterprise LTSC 2019 装机与优化套件）** 是一套面向简体中文环境、适用于 x64 版 Windows 10 Enterprise LTSC 2019 的装机资料与批处理脚本合集：

- 中文分步文档：从制作启动 U 盘、Legacy + MBR / UEFI + GPT 双路线选择、BIOS 设置、安装到首次进桌面，并含低端机 / 老机器适配建议与单盘多分区保留数据安装说明；
- 驱动下载与核对清单：官方来源、老机 / 低端机驱动说明、安装顺序与验证方法；
- 官方必备软件与开荒清单：2027-01-02 核验的最新官方版本（含 Python / Git / Visual Studio Code / Node.js / Eclipse Temurin JDK 编程工具链）、官方入口、防流氓软件铁律与进桌面后的开荒步骤；
- 两个管理员批处理脚本：一键优化（`.NET 3.5` 前置检查、休眠、按物理内存计算虚拟内存、搜索索引 / 遥测 / OneDrive 自启、电源计划——支持时切高性能，不支持则保持当前）与装完验收（生成 GBK 文本报告，含 CPU / 内存摘要、固件模式与磁盘分区样式）；
- 三页 A4 打印速查卡：装机步骤（含双路线）、故障对照表与软件 / 开荒速查。

仓库只包含文字文档、可审阅的批处理脚本（GBK 编码）、Python 静态校验脚本与图标，不包含任何 ISO、驱动二进制、软件安装包或真实机器信息。

### 核心特性

- **分步装机清单**：`docs/装系统分步清单.md` 覆盖启动 U 盘制作（Rufus，Legacy + MBR 与 UEFI + GPT 双路线）、两套 BIOS 设置、整盘新建与**保留数据模式**、安装、OOBE、首次进入桌面与排障，并附低端机 / 老机器适配建议。
- **特殊机型与保留数据适配**：`docs/特殊机型适配.md` 专门处理白牌公模 N5105 / Jasper Lake、单盘 C/D/E 多分区只格式化 C、无 TPM / Secure Boot 关闭、无有线网口离线准备 Intel Wireless-AC 9461 无线驱动、白牌 AMI 启动键候选与 LTSC 2019 核显驱动风险。
- **驱动核对清单**：`docs/驱动下载清单.md` 列出官方来源、核对方式、安装顺序与老机驱动说明。
- **官方软件与开荒清单**：`docs/必备软件与开荒清单.md` 汇总豆包、微信、微信输入法、Chrome、Microsoft Edge（可选）、7-Zip、LibreOffice、SumatraPDF、VLC、HiBit Uninstaller、Everything、图吧工具箱、驱动总裁、Rufus、Notepad++、qBittorrent、腾讯会议、微软官方 VC++ / DirectX 运行库，以及编程工具链 Python 3.15.3、Git for Windows 2.56.1(2)、Visual Studio Code 1.151.1、Node.js 26.15.1 LTS、Eclipse Temurin JDK 25 LTS 等官方入口与 2027-01-02 核验版本，配套防流氓软件铁律、开荒顺序、编程工具安装与验证命令、隐私 / 启动项 / Defender 设置与验收表；只提供官网链接，不托管安装包，不推荐破解版、精简版、绿色修改版或激活工具。
- **一键优化批处理**：`scripts/一键优化.bat` 先检查 `.NET 3.5` 并请求确认，再执行关闭休眠、按物理内存计算虚拟内存（初始 = 内存/2，最大 = 内存×1.5，带上下限）、搜索索引 / 遥测 / OneDrive 自启处理与电源计划切换（机型有高性能计划时切换；没有时保持当前计划并给出提示，不计警告）；休眠、虚拟内存、服务配置、电源计划与快速启动等关键步骤检查返回码并汇总警告。
- **装完验收批处理**：`scripts/装完验收.bat` 通过 PowerShell CIM 汇总系统版本、硬件摘要（CPU / 内存）、固件模式（`firmware_type`：UEFI 或 Legacy）、磁盘分区样式（`PartitionStyle`：GPT 或 MBR）、分区与卷（`Get-Partition` / `Get-Volume`，便于核对保留数据分区仍在）、驱动状态、虚拟内存、休眠文件、磁盘、网络与激活状态，统一以 ANSI/GBK 写入同目录报告，避免 WMIC 混合编码乱码。
- **A4 打印页**：`print/` 下 3 份 Markdown 速查卡，可直接转 PDF / 打印。
- **通用脱敏模板**：全部文档使用通用步骤与占位示例，不含任何真实账号、序列号、设备名或密钥。

### 发布前校验摘要

发布前校验（详见 [docs/TESTING.md](docs/TESTING.md)）：

| 检查 | 结果 |
| --- | --- |
| Python 校验脚本 `tests/check_kit.py`（必需文件、全量 Markdown UTF-8 与相对链接、软件清单外链官方域名白名单、批处理 GBK/GB18030 + CRLF、脚本关键静态断言、敏感模式扫描） | ✅ 通过 |
| 文档与脚本一致性（Legacy + MBR / UEFI + GPT 双路线、低端机建议、特殊机型 / 保留数据模式、U 盘制作、OOBE 离线入口、安装顺序、`.NET 3.5` 前置检查、动态虚拟内存、验收报告编码与固件 / 分区信息、官方软件与开荒清单、编程工具链） | ✅ 已同步 |
| 小众机型画像静态核对（白牌 N5105 / 单盘 C·D·E / 无 TPM / Secure Boot 关闭 / 无有线网口 / Intel Wireless-AC 9461） | ✅ 已覆盖（画像级静态测试，不操作实机） |
| 敏感信息模式扫描 | ✅ 0 命中 |
| 实际重装系统 / 运行批处理 | ⏸ 未在真实 Windows 10 LTSC 2019 上执行；请在虚拟机 / 测试机验证 |

### 系统要求 / Requirements

- **目标系统**：Windows 10 Enterprise LTSC 2019 x64（简体中文），自带 Windows PowerShell 5.1
- **安装环境**：可正常使用的 Windows 电脑（制作 U 盘时不要把目标 U 盘当存储盘）、8 GB 以上 U 盘（还要放驱动 / 软件建议 16 GB 以上）、可联网的设备
- **机型适配**：老机 / 新机按固件选择 **Legacy + MBR** 或 **UEFI + GPT** 路线，两条路线不能混用；单盘多分区且要保留 D/E 时走 `docs/特殊机型适配.md` 的保留数据模式（只格式化 C）；x64 镜像要求设备支持 Intel / AMD 的 x86-64 架构，极少数仅支持 32 位 UEFI 的早期平板 / 上网本以及 ARM64 设备不适用
- **低端机**：2GB 内存可安装但较卡，4GB 内存 / 机械硬盘可轻办公；建议加内存、换 SSD 并参考主清单末尾的低端机适配建议
- **脚本运行**：管理员权限批处理（脚本开头使用 `fltmc` 检查权限；`装完验收.bat` 非管理员也可运行，但部分信息可能读取不全）
- **注意**：脚本使用 `chcp 936` 与 GBK 编码，编辑时请保持编码以免中文乱码

### 安装与启用

1. 获取仓库：

```powershell
git clone https://github.com/qiqi0126/win10-ltsc2019-install-kit.git
```

2. 阅读 `docs/装系统分步清单.md`、`docs/驱动下载清单.md` 与 `docs/必备软件与开荒清单.md`，按顺序准备 U 盘、从合法渠道获取 LTSC 2019 x64 ISO 镜像与 `.NET 3.5` 离线源（LTSC 2019 ISO 通常自带 `sources\sxs`，请以实际镜像为准）。
3. 安装完成后，将 `scripts/` 整个目录复制到新系统（例如桌面；保持两个 `.bat` 在同一文件夹）。
4. 阅读并了解两个脚本：`scripts\一键优化.bat` 会先检查 `.NET 3.5` 并列出将修改的设置，确认后才执行；`scripts\装完验收.bat` 用于生成 `验收报告.txt`。实际运行时按下一步的开荒顺序执行；先阅读脚本内容再执行。
5. 按 `docs/必备软件与开荒清单.md` 完成开荒与官方软件安装：进桌面先确认系统 / 激活并创建初始还原点，再打满 Windows Update、做隐私 / 基础设置、启用 `.NET 3.5`、装驱动与运行库、运行一键优化与验收；验收通过后安装官方软件并收尾。只从官网下载，安装选自定义并取消全部附赠；不装任何卫士 / 管家 / 清理 / 加速 / 壁纸 / 导航类软件。
6. 如需纸质清单，把 `print/` 下的 Markdown 导出 PDF 后按 A4 打印。

### 快速开始

```text
1) 用 Rufus 等可信工具按目标机型选择 Legacy + MBR 或 UEFI + GPT 制作安装 U 盘（覆盖前先备份数据）
2) 按 docs/装系统分步清单.md 选择对应路线的 BIOS 设置 → 分区 → 安装 → OOBE 进桌面
3) 按 docs/必备软件与开荒清单.md 先确认系统/激活（winver、slmgr.vbs /xpr）并创建初始还原点
4) 打满 Windows Update → 做隐私 / 基础设置 → 管理员 DISM 用 ISO 或 U 盘 sources\sxs 离线启用 .NET 3.5（见 docs/驱动下载清单.md 第 6 节）→ 装官方驱动与运行库
5) 管理员运行 scripts\一键优化.bat（先检查 .NET 3.5，确认后执行）→ 重启 → 运行 scripts\装完验收.bat，查看同目录验收报告
6) 验收通过后按 docs/必备软件与开荒清单.md 安装官方软件（只从官网下载，自定义安装并取消全部附赠）→ 清理启动项 / Defender 复查 → 创建「开荒完成」还原点并备份
```

更多细节和故障对照见 `print/打印页2-故障对照表.md`。

### 命令速览

| 文件 / 脚本 | 作用 |
| --- | --- |
| `docs/装系统分步清单.md` | 从 U 盘制作、双路线 BIOS 设置到首次进桌面的完整中文步骤与低端机建议 |
| `docs/驱动下载清单.md` | 驱动来源、核对方法与安装顺序 |
| `docs/必备软件与开荒清单.md` | 2027-01-02 核验的最新官方必备软件（含 Python / Git / Visual Studio Code / Node.js / Eclipse Temurin 编程工具链）、官方入口、防流氓软件铁律与开荒步骤 |
| `scripts/一键优化.bat` | 管理员运行：`.NET 3.5` 前置检查、休眠、按内存计算虚拟内存、索引 / 遥测 / OneDrive、电源计划（支持时切高性能）等 |
| `scripts/装完验收.bat` | 管理员运行：生成系统版本、CPU / 内存摘要、UEFI / Legacy 固件模式、GPT / MBR 分区样式、驱动、虚拟内存、休眠文件、磁盘、网络、激活状态验收报告（GBK） |
| `print/打印页1-装机速查卡.md` | A4 装机速查卡 |
| `print/打印页2-故障对照表.md` | 常见启动 / 安装 / 驱动类故障对照 |
| `print/打印页3-软件清单.md` | 官方软件与开荒速查卡（打印页 3） |
| `python tests/check_kit.py` | 文档与脚本静态校验（CI 使用） |

### 架构总览

仓库按用途分为三层：`docs/` 是可执行的主流程与核对清单（含双引导路线、低端机建议与官方软件开荒清单），`scripts/` 是安装后的两个管理员批处理，`print/` 是面向打印的摘要卡；`tests/check_kit.py` 与 CI 负责文件完整性、Markdown UTF-8 与相对链接、软件清单外链官方域名白名单、批处理 GBK 编码与 CRLF、关键脚本静态断言及敏感模式检查。详见 [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)。

### 安全与可靠性

- **整盘新建模式**会清空目标磁盘；**保留数据模式**只格式化原系统分区（通常是 C），但仍有选错分区 / 分区表损坏风险，请先备份所有重要数据并核对分区；详见 [特殊机型适配.md](docs/特殊机型适配.md)。
- 仓库不附带 ISO、驱动或激活工具；请只从官方或可信来源获取系统镜像与驱动。
- 软件清单只给官方入口，不托管安装包、不提供网盘分流；不推荐破解版、精简版、绿色修改版或激活工具。第三方官网可能带推广位或安装器附带勾选，务必自定义安装并取消全部附赠，核对数字签名；`驱动总裁` 仅作缺驱动时的应急工具且只装本体。
- `一键优化.bat` 会修改系统设置（休眠、虚拟内存、服务 / 计划任务自启、电源计划等），运行前会列出改动并等待确认；请先阅读脚本，恢复方法见 [docs/FAQ.md](docs/FAQ.md)。电源计划仅在机型提供高性能计划时切换，否则保持当前计划并提示。
- `装完验收.bat` 只读取系统信息并在脚本同目录写入报告，不修改系统设置。
- 所有文档与脚本均由通用步骤构成，不包含真实主机、用户、序列号或密钥。
- 若设备使用 BitLocker / 设备加密，重装前请先备份恢复密钥并解密，避免数据不可恢复。

### 目录结构

```text
win10-ltsc2019-install-kit/
├── docs/
│   ├── 装系统分步清单.md
│   ├── 特殊机型适配.md
│   ├── 驱动下载清单.md
│   └── 必备软件与开荒清单.md
├── scripts/
│   ├── 一键优化.bat          # GBK 编码，管理员运行
│   └── 装完验收.bat          # GBK 编码，管理员运行
├── print/
│   ├── 打印页1-装机速查卡.md
│   ├── 打印页2-故障对照表.md
│   └── 打印页3-软件清单.md
├── tests/check_kit.py        # 静态校验脚本（CI）
├── docs/ARCHITECTURE.md · docs/TESTING.md · docs/FAQ.md · docs/必备软件与开荒清单.md · docs/特殊机型适配.md
├── assets/icon.png
├── .github/workflows/ci.yml
├── LICENSE · SECURITY.md · CONTRIBUTING.md · CHANGELOG.md · AGENTS.md
└── README.md
```

### 文档索引

| 文档 | 内容 |
| --- | --- |
| [docs/装系统分步清单.md](docs/装系统分步清单.md) | 主装机流程（整盘新建 / 保留数据模式） |
| [docs/特殊机型适配.md](docs/特殊机型适配.md) | 白牌公模、N5105、单盘多分区保留数据、无有线网口、无 TPM / Secure Boot 关闭的专项适配 |
| [docs/驱动下载清单.md](docs/驱动下载清单.md) | 驱动来源与核对清单 |
| [docs/必备软件与开荒清单.md](docs/必备软件与开荒清单.md) | 最新官方必备软件（含编程工具链）、官方入口、防流氓软件铁律与开荒步骤 |
| [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | 仓库结构与脚本设计边界 |
| [docs/TESTING.md](docs/TESTING.md) | 静态校验结果与手工验收边界 |
| [docs/FAQ.md](docs/FAQ.md) | 装机、驱动、脚本编码与常见故障 |
| [CHANGELOG.md](CHANGELOG.md) · [CONTRIBUTING.md](CONTRIBUTING.md) · [SECURITY.md](SECURITY.md) · [AGENTS.md](AGENTS.md) | 变更、贡献、安全与代理约定 |

### 开发与测试

```bash
python tests/check_kit.py
```

- 校验内容：必需文件存在、全量 Markdown 为 UTF-8 且相对链接有效、软件与开荒清单只使用官方域名白名单外链（含 `python.org`、`git-scm.com`、`code.visualstudio.com`、`nodejs.org`、`adoptium.net`）、`.bat` 为 GBK/GB18030 可解码且使用 CRLF、关键脚本静态断言（含 `.NET 3.5` 检查、动态虚拟内存、验收报告编码、无 WMIC 直写）、敏感模式扫描与版本号一致性。
- 修改 `.bat` 时请使用支持 GBK 的编辑器并保持 CRLF；仓库 `.gitattributes` 对 `*.bat` 使用 `working-tree-encoding=GBK eol=crlf`：Git 中以 UTF-8 存储便于审阅，clone 检出时自动转换为 GBK + CRLF。若从网页单独下载 raw `.bat` 出现中文乱码，请改用 `git clone`，或用支持 GBK 的编辑器另存为 GBK。
- CI 在 `windows-latest` 上运行 Python 校验，不执行批处理。

### 已知限制与注意事项

- 仅面向简体中文 Windows 10 Enterprise LTSC 2019 x64；Windows 11、其他 LTSC 版本或其他语言版本的菜单名称与组件可能不同。
- 未提供 ISO、驱动、激活工具或其他二进制文件，需要自行准备合法来源。
- 文档中的 BIOS 按键、菜单名与分区布局因主板 / 固件而异，请以实际设备为准；Legacy + MBR 与 UEFI + GPT 两条路线必须与其制作参数、BIOS 设置、启动项和分区表保持一致，不能混用。
- 仅支持 x64：极少数只提供 32 位 UEFI 启动的早期平板 / 上网本无法启动本套件的镜像；2GB 内存可装但较卡，低端机流畅度取决于硬件，软件优化不能替代加内存 / 换 SSD。
- 白牌公模 N5105（Jasper Lake）等较新平台装 LTSC 2019（1809）属于**有条件适配**：N5105 的核显在新版 Intel 官方驱动支持列表中不包含 1809，可能无法完整驱动显示 / 音频 / 芯片组；如可换系统，优先用 Windows 10 LTSC 2021（21H2）或 Win10 22H2；无有线网口必须提前离线准备 Wi-Fi 驱动；单盘多分区必须走保留数据模式，详见 [特殊机型适配.md](docs/特殊机型适配.md)。
- 批处理脚本不会自动备份数据，也不会检查磁盘上的重要文件；重装与优化前必须自行备份。
- 未在真实新装系统上执行自动化验收；`scripts/装完验收.bat` 的报告字段取决于 WMI / CIM 可用性与系统状态（`firmware_type` 在极少数环境可能为空，此时仍会输出磁盘 `PartitionStyle`）。
- 软件清单版本核验于 2027-01-02，官网随时可能更新；LTSC 2019（1809）已停止主流支持，部分最新版软件可能不再兼容，若官方安装器拒绝请使用官网归档兼容版或升级系统，不要从第三方下载旧安装包。编程工具（Python 3.15.3、Git for Windows 2.56.1(2)、Visual Studio Code 1.151.1、Node.js 26.15.1 LTS、Eclipse Temurin JDK 25 LTS）的兼容性以各自官网要求为准。
- 软件清单不托管安装包，也无法替第三方软件未来版本的捆绑 / 弹窗行为作绝对保证；安装前核对数字签名，安装时选自定义并取消全部附赠，发现强制捆绑立即退出并向 Issue 反馈。

### 贡献与反馈

欢迎提交 Issue / PR。请先阅读 [CONTRIBUTING.md](CONTRIBUTING.md) 与 [AGENTS.md](AGENTS.md)，保持中英文档同步，并确保不提交真实序列号、主机信息、驱动下载直链或激活工具。

### 许可证

本项目采用 **MIT License** 开源，完整条款见 [LICENSE](LICENSE)。

### 免责声明

本套件仅提供通用装机资料与可审阅脚本，不提供系统镜像、驱动或任何激活绕过工具。重装系统、分区与修改系统设置存在数据丢失或系统无法启动的风险；请自行备份数据并核对设备条件，因使用本套件造成的任何损失由使用者自行承担。

---

## English

### Overview

**Win10 LTSC 2019 Install Kit** is a practical collection of setup guides and batch scripts for Simplified Chinese Windows 10 Enterprise LTSC 2019 x64:

- a step-by-step Chinese guide from USB creation (Rufus; Legacy + MBR and UEFI + GPT routes), BIOS settings and partitioning through installation, OOBE, first login, troubleshooting, low-end hardware guidance and data-preserving setup on multi-partition disks;
- a driver download and verification checklist with official-source, older-hardware and install-order guidance;
- an official software and first-boot checklist (verified 2027-01-02, including a Python / Git / Visual Studio Code / Node.js / Eclipse Temurin JDK programming toolchain) with official download pages, anti-bundleware rules and a complete post-install first-boot workflow;
- two elevated batch scripts: one-click tuning (`.NET 3.5` precheck, hibernation, RAM-aware page file, search indexing / telemetry / OneDrive startup, power plan — switches to High Performance when available, otherwise keeps the current plan) and post-install acceptance (writes a GBK text report with CPU / RAM summary, firmware mode and disk partition style);
- three printable A4 quick cards: setup steps (both routes), troubleshooting table and software / first-boot checklist.

The repo contains text guides, reviewable batch scripts (GBK-encoded), a Python static checker and an icon only — no ISO, driver binaries, software installers or real machine details are bundled.

### Key Features

- **Step-by-step setup guide**: `docs/装系统分步清单.md` covers boot-media creation (Rufus; Legacy + MBR and UEFI + GPT routes), both BIOS configurations, clean-disk and **data-preserving** partition modes, installation, OOBE, first login, troubleshooting and low-end / older-hardware recommendations.
- **Special-machine & data-preserving guide**: `docs/特殊机型适配.md` covers white-label N5105 / Jasper Lake machines, formatting only C on a single disk split into C/D/E, no TPM / Secure Boot off, offline Intel Wireless-AC 9461 Wi-Fi driver preparation, white-label AMI boot-key candidates and LTSC 2019 graphics-driver risk.
- **Driver checklist**: `docs/驱动下载清单.md` lists official sources, verification methods, install order and older-hardware notes.
- **Official software & first-boot checklist**: `docs/必备软件与开荒清单.md` (Chinese) covers Doubao, WeChat, WeChat Input Method, Chrome, Microsoft Edge (optional), 7-Zip, LibreOffice, SumatraPDF, VLC, HiBit Uninstaller, Everything, TuBa Toolbox, DrvCeo, Rufus, Notepad++, qBittorrent, Tencent Meeting, Microsoft official VC++ / DirectX runtimes, plus a programming toolchain — Python 3.15.3, Git for Windows 2.56.1(2), Visual Studio Code 1.151.1, Node.js 26.15.1 LTS and Eclipse Temurin JDK 25 LTS — with official download pages and versions verified on 2027-01-02, plus anti-bundleware rules, first-boot order, programming-tool install and verification commands, privacy / startup / Defender settings and an acceptance table. It links to official sites only — no installers are hosted, and no cracked, lite, modified or activation tools are recommended.
- **One-click tuning batch**: `scripts/一键优化.bat` checks `.NET 3.5` and asks for confirmation first, then disables hibernation, computes a RAM-aware page file (initial = RAM/2, max = RAM×1.5 with bounds), handles search indexing / telemetry / OneDrive startup and selects the High Performance power plan when the machine provides it (otherwise keeps the current plan with a notice, not a warning); key steps (hibernation, page file, service config, power plan, Fast Startup) check exit codes and summarize warnings.
- **Acceptance batch**: `scripts/装完验收.bat` collects OS build, hardware summary (CPU / RAM), firmware mode (`firmware_type`: UEFI or Legacy), disk partition style (`PartitionStyle`: GPT or MBR), partitions and volumes (`Get-Partition` / `Get-Volume`, useful to confirm preserved data partitions), driver status, page file, hibernation file, disks, network and activation state through PowerShell CIM and writes a consistent ANSI/GBK report beside the script (no raw WMIC redirection).
- **A4 print pages**: three Markdown quick cards under `print/` ready for PDF export / printing.
- **Generic, sanitized templates**: every document uses generic steps and placeholder examples — no real accounts, serials, hostnames or keys.

### Pre-release Check Summary

Pre-release checks (see [docs/TESTING.md](docs/TESTING.md)):

| Check | Result |
| --- | --- |
| Python checker `tests/check_kit.py` (required files, UTF-8 and relative links for all Markdown, official-domain allowlist for software links, GBK/GB18030 + CRLF batch files, key script assertions, secret-pattern scan) | ✅ Passed |
| Doc/script consistency (Legacy + MBR / UEFI + GPT routes, low-end guidance, special-machine / data-preserving mode, USB creation, OOBE offline entry, install order, `.NET 3.5` precheck, RAM-aware page file, report encoding plus firmware / partition info, official software & first-boot checklist, programming toolchain) | ✅ Synced |
| Static niche-machine profile check (white-label N5105 / single disk C·D·E / no TPM / Secure Boot off / Wi-Fi only / Intel Wireless-AC 9461) | ✅ Covered (profile-level static test; no real-machine operation) |
| Sensitive-data pattern scan | ✅ 0 hits |
| Actually reinstalling Windows / running the batch files | ⏸ Not run on a real Windows 10 LTSC 2019 host; validate in a VM or lab machine |

### 系统要求 / Requirements

- **Target OS**: Windows 10 Enterprise LTSC 2019 x64 (Simplified Chinese) with built-in Windows PowerShell 5.1
- **Authoring environment**: a working Windows PC (do not use the target USB stick as storage while writing it), a USB drive of 8 GB+ (16 GB+ recommended if you also store drivers / software), internet access for downloads
- **Hardware coverage**: choose **Legacy + MBR** (older / CSM-only machines) or **UEFI + GPT** (newer / UEFI-only machines, disks >2TB); never mix the routes; on a single disk split into multiple partitions when D/E must be kept, use the data-preserving mode in `docs/特殊机型适配.md` (format C only); the x64 image requires Intel / AMD x86-64 capability, so the very few early tablets / netbooks with 32-bit UEFI only and ARM64 devices are not supported
- **Low-end machines**: 2GB RAM installs but feels sluggish; 4GB RAM + HDD is usable for light work; prefer more RAM / an SSD and follow the low-end guidance at the end of the main guide
- **Script runtime**: elevated batch (both scripts check privileges with `fltmc`; the acceptance script still runs without elevation but may miss some hardware details)
- **Note**: scripts use `chcp 936` and GBK encoding; preserve the encoding when editing or Chinese text will break

### Installation

1. Get the repository:

```powershell
git clone https://github.com/qiqi0126/win10-ltsc2019-install-kit.git
```

2. Read `docs/装系统分步清单.md`, `docs/驱动下载清单.md` and `docs/必备软件与开荒清单.md`; prepare the USB drive, obtain the LTSC 2019 x64 ISO from a lawful source, and prepare the offline `.NET 3.5` source (`sources\sxs` is usually included on the LTSC 2019 ISO — verify your image).
3. After installing Windows, copy the whole `scripts/` folder to the new system (for example to the desktop; keep both `.bat` files together).
4. Review both scripts: when run as administrator, `scripts\一键优化.bat` first checks `.NET 3.5` and lists the settings it will change before asking for confirmation; `scripts\装完验收.bat` writes `验收报告.txt`. Run them in the first-boot order given in the next step; read each script before running it.
5. Follow `docs/必备软件与开荒清单.md` for first-boot setup and official software installation: confirm the OS / activation and create the initial restore point after first login, then apply Windows Update, privacy / basic settings, enable `.NET 3.5`, install drivers and runtimes, run tuning and acceptance, and finally install official software and finish the checklist. Download from official sites only, choose custom install and clear every bundled option; do not install any PC manager, security suite, cleaner, booster, wallpaper/navigation tool or cracked/activation tool.
6. For paper copies, export the Markdown files under `print/` to PDF and print on A4.

### Quick Start

```text
1) Build the installer USB with Rufus or another trusted tool using Legacy + MBR or UEFI + GPT matching the target machine (back up data first)
2) Follow docs/装系统分步清单.md for the matching route: BIOS → partitions → install → OOBE → first login
3) Follow docs/必备软件与开荒清单.md first: confirm OS / activation (winver, slmgr.vbs /xpr) and create the initial restore point
4) Apply all Windows Update updates → privacy / basic settings → enable .NET 3.5 offline with DISM from sources\sxs on the ISO or USB (see driver checklist §6) → install official drivers and runtimes
5) Right-click scripts\一键优化.bat → Run as administrator (checks .NET 3.5, then asks for confirmation) → reboot → run scripts\装完验收.bat and read the report beside it
6) After acceptance passes, follow docs/必备软件与开荒清单.md to install official software (official sites only; custom install, clear every bundled option) → clean startup / review Defender → create a completion restore point and back up
```

See `print/打印页2-故障对照表.md` for troubleshooting details.

### Command Overview

| File / script | Purpose |
| --- | --- |
| `docs/装系统分步清单.md` | Complete Chinese walkthrough from USB creation and both BIOS routes to first login, plus low-end guidance |
| `docs/驱动下载清单.md` | Driver sources, verification and install order |
| `docs/必备软件与开荒清单.md` | Official latest software incl. programming toolchain (verified 2027-01-02), official links, anti-bundleware rules and first-boot workflow (Chinese) |
| `scripts/一键优化.bat` | Elevated tuning: `.NET 3.5` precheck, hibernation, RAM-aware page file, indexing/telemetry/OneDrive, power plan (High Performance when available) |
| `scripts/装完验收.bat` | Elevated acceptance report (GBK): OS build, CPU / RAM summary, UEFI / Legacy firmware mode, GPT / MBR partition style, drivers, page file, hibernation file, disks, network, activation state |
| `print/打印页1-装机速查卡.md` | A4 setup quick card |
| `print/打印页2-故障对照表.md` | Common boot / install / driver troubleshooting table |
| `print/打印页3-软件清单.md` | Official software & first-boot quick card (print page 3) |
| `python tests/check_kit.py` | Static documentation/script validation (used by CI) |

### Architecture Overview

The repo has three layers: `docs/` holds the actionable main guides and checklists (including both boot routes, low-end guidance and the official software / first-boot guide), `scripts/` holds the two post-install elevated batch files, and `print/` holds printable summaries; `tests/check_kit.py` and CI verify file completeness, Markdown UTF-8 and relative links, the official-domain allowlist for software links, batch GBK encoding and CRLF, key script assertions and secret patterns. See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

### Security & Reliability

- **Clean-disk mode** erases the target disk; **data-preserving mode** formats only the old system partition (normally C) but still carries wrong-partition / partition-table risk — back up all important data and verify partitions first; see [特殊机型适配.md](docs/特殊机型适配.md).
- No ISO, drivers or activation tools are bundled; obtain images and drivers only from official or trusted sources.
- The software list links to official sites only and hosts no installers or mirrors; no cracked, lite, modified or activation tools are recommended. Official pages or installers may show promotions or pre-checked extras — always use custom install, clear every bundled option and verify the digital signature; `驱动总裁` (DrvCeo) is an emergency-only driver tool and only its main program should be installed.
- `一键优化.bat` changes system settings (hibernation, page file, service/scheduled-task startup, power plan); it lists the changes and waits for confirmation before running. Read it first; see [docs/FAQ.md](docs/FAQ.md) for rollback steps. The power plan is switched only when the machine provides High Performance; otherwise the current plan stays with a notice.
- `装完验收.bat` only reads system information and writes a report beside itself; it does not change system settings.
- Every guide and script uses generic steps — no real hostnames, users, serial numbers or keys.
- If BitLocker / device encryption is on, back up the recovery key and decrypt before reinstalling to avoid unrecoverable data.

### Repository Layout

```text
win10-ltsc2019-install-kit/
├── docs/
│   ├── 装系统分步清单.md
│   ├── 驱动下载清单.md
│   └── 必备软件与开荒清单.md
├── scripts/
│   ├── 一键优化.bat          # GBK-encoded, run as administrator
│   └── 装完验收.bat          # GBK-encoded, run as administrator
├── print/
│   ├── 打印页1-装机速查卡.md
│   ├── 打印页2-故障对照表.md
│   └── 打印页3-软件清单.md
├── tests/check_kit.py        # Static checker (CI)
├── docs/ARCHITECTURE.md · docs/TESTING.md · docs/FAQ.md · docs/必备软件与开荒清单.md
├── assets/icon.png
├── .github/workflows/ci.yml
├── LICENSE · SECURITY.md · CONTRIBUTING.md · CHANGELOG.md · AGENTS.md
└── README.md
```

### Documentation Index

| Document | Contents |
| --- | --- |
| [docs/装系统分步清单.md](docs/装系统分步清单.md) | Main installation walkthrough (clean-disk / data-preserving modes) |
| [docs/特殊机型适配.md](docs/特殊机型适配.md) | White-label / N5105 / single-disk multi-partition / Wi-Fi-only / no-TPM / Secure-Boot-off adaptations |
| [docs/驱动下载清单.md](docs/驱动下载清单.md) | Driver sources and verification checklist |
| [docs/必备软件与开荒清单.md](docs/必备软件与开荒清单.md) | Official latest software incl. programming toolchain, official links, anti-bundleware rules and first-boot workflow (Chinese) |
| [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | Repository layout and script design boundaries |
| [docs/TESTING.md](docs/TESTING.md) | Static check results and manual acceptance scope |
| [docs/FAQ.md](docs/FAQ.md) | Setup, drivers, script encoding and troubleshooting |
| [CHANGELOG.md](CHANGELOG.md) · [CONTRIBUTING.md](CONTRIBUTING.md) · [SECURITY.md](SECURITY.md) · [AGENTS.md](AGENTS.md) | Changelog, contributing, security and agent conventions |

### Development & Testing

```bash
python tests/check_kit.py
```

- Checks: required files exist, all Markdown decodes as UTF-8 with valid relative links, software links use the official-domain allowlist (including `python.org`, `git-scm.com`, `code.visualstudio.com`, `nodejs.org` and `adoptium.net`), `.bat` files decode as GBK/GB18030 and use CRLF, key script assertions (`.NET 3.5` check, RAM-aware page file, report encoding, no raw WMIC writes), secret-pattern scan and version consistency.
- Edit `.bat` files with a GBK-aware editor and keep CRLF; `.gitattributes` uses `working-tree-encoding=GBK eol=crlf` for `*.bat`: Git stores UTF-8 for review and checks out GBK + CRLF on clone. If a single raw `.bat` downloaded from the web looks garbled, use `git clone` or re-save it as GBK in a GBK-aware editor.
- CI runs the Python checker on `windows-latest`; batch files are never executed.

### Known Limitations

- Targets Simplified Chinese Windows 10 Enterprise LTSC 2019 x64 only; Windows 11, other LTSC releases or other languages may use different menu names and components.
- No ISO, drivers, activation tools or other binaries are provided; prepare lawful sources yourself.
- BIOS keys, menu labels and partition layouts vary by motherboard/firmware — follow your actual device; the Legacy + MBR and UEFI + GPT routes must match the USB options, BIOS settings, boot entry and target partition style, and must never be mixed.
- x64 only: the very few early tablets / netbooks with 32-bit UEFI only cannot boot this kit's image; 2GB RAM installs but is slow, and low-end performance depends on hardware — software tuning cannot replace adding RAM or an SSD.
- White-label N5105 (Jasper Lake) and similar newer platforms running LTSC 2019 (1809) are **conditionally supported**: Intel's newer official graphics driver support table does not include 1809, so display / audio / chipset drivers may be incomplete; prefer Windows 10 LTSC 2021 (21H2) or Win10 22H2 when possible; Wi-Fi-only machines require an offline wireless driver; single-disk multi-partition machines must use the data-preserving mode — see [特殊机型适配.md](docs/特殊机型适配.md).
- Batch scripts do not back up data or check for important files; back up before reinstalling or tuning.
- Automated acceptance was not run on a freshly installed system; report fields from `scripts/装完验收.bat` depend on WMI/CIM availability and system state (`firmware_type` may be blank in rare environments, while disk `PartitionStyle` is still reported).
- Software versions were verified on 2027-01-02 and may change any time; Windows 10 LTSC 2019 (1809) is past mainstream support, so some latest releases may no longer be compatible. If the official installer refuses to run, use an archived compatible build from the official site or upgrade Windows — never download old installers from third-party sites. Compatibility of the programming tools (Python 3.15.3, Git for Windows 2.56.1(2), Visual Studio Code 1.151.1, Node.js 26.15.1 LTS, Eclipse Temurin JDK 25 LTS) is subject to each vendor's official requirements.
- The software list hosts no installers and cannot make an absolute guarantee about future bundling or pop-up behavior of third-party releases; verify digital signatures, use custom install and clear every bundled option, and exit immediately if forced bundling appears. Report issues via GitHub Issues.

### Contributing & Feedback

Issues and PRs are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) and [AGENTS.md](AGENTS.md) first, keep Chinese and English docs in sync, and never submit real serial numbers, host details, direct driver links or activation tools.

### License

This project is released under the **MIT License**. See [LICENSE](LICENSE) for the full text.

### Disclaimer

This kit provides generic setup documentation and reviewable scripts only; it does not supply OS images, drivers or activation circumvention tools. Reinstalling, partitioning and changing system settings risk data loss or unbootable systems; back up data, verify hardware prerequisites, and accept that any loss from use is your responsibility.
