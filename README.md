# Win10 LTSC 2019 Install Kit · 装机与优化套件 / Setup & Tuning Kit

<p align="center">
  <img src="https://cdn.jsdelivr.net/gh/qiqi0126/win10-ltsc2019-install-kit@main/assets/icon.png" alt="Win10 LTSC 2019 Install Kit icon" width="180" height="180">
</p>

<p align="center">
  <strong>面向 Windows 10 Enterprise LTSC 2019 x64 的分步装机清单、驱动核对、一键优化、验收脚本与 A4 速查页。</strong><br>
  <strong>Step-by-step setup guides, driver checklists, one-click tuning, acceptance checks and printable A4 quick cards for Windows 10 Enterprise LTSC 2019 x64.</strong>
</p>

<p align="center">
  <a href="LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-2563EB.svg"></a>
  <a href="CHANGELOG.md"><img alt="Version: v1.0.0" src="https://img.shields.io/badge/version-v1.0.0-7C3AED.svg"></a>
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

- 中文分步文档：从准备 U 盘、BIOS 设置、安装到首次进桌面；
- 驱动下载与核对清单：官方来源、安装顺序与验证方法；
- 两个管理员批处理脚本：一键优化（`.NET 3.5` 检查、休眠、虚拟内存、搜索索引 / 遥测 / OneDrive 自启、电源计划）与装完验收（生成文本报告）；
- 三页 A4 打印速查卡：装机步骤、故障对照表与软件清单建议。

仓库只包含文字文档与可审阅的批处理脚本（GBK 编码），不包含任何 ISO、驱动二进制或真实机器信息。

### 核心特性

- **分步装机清单**：`docs/装系统分步清单.md` 覆盖启动介质制作、BIOS / UEFI 设置、分区、安装、首次进入桌面与收尾。
- **驱动核对清单**：`docs/驱动下载清单.md` 列出官方来源、核对方式与安装顺序建议。
- **一键优化批处理**：`scripts/一键优化.bat` 提供 `.NET 3.5` 提示、关闭休眠、虚拟内存设置、搜索索引 / 遥测 / OneDrive 自启处理与高性能电源计划切换。
- **装完验收批处理**：`scripts/装完验收.bat` 汇总系统版本、驱动状态、虚拟内存、磁盘与网络信息到同目录文本报告。
- **A4 打印页**：`print/` 下 3 份 Markdown 速查卡，可直接转 PDF / 打印。
- **通用脱敏模板**：全部文档使用通用步骤与占位示例，不含任何真实账号、序列号、设备名或密钥。

### 实测验证摘要

发布前校验（详见 [docs/TESTING.md](docs/TESTING.md)）：

| 检查 | 结果 |
| --- | --- |
| Python 校验脚本 `tests/check_kit.py`（文件完整、文档 UTF-8、批处理 GBK / GB18030 可解码） | ✅ 通过 |
| 文档交叉引用修正（移除对不存在的旧文档的引用） | ✅ 已修正为 README 与本清单 / 驱动清单 |
| 敏感信息扫描 | ✅ 0 命中 |
| 实际重装系统 / 运行批处理 | ⏸ 发布前不在真机重装或执行修改系统的批处理；请在虚拟机 / 测试机验证 |

### 系统要求 / Requirements

- **目标系统**：Windows 10 Enterprise LTSC 2019 x64（简体中文）
- **安装环境**：可正常使用的 Windows 电脑（制作 U 盘时不要把目标 U 盘当存储盘）、8 GB 以上 U 盘、可联网的设备
- **脚本运行**：管理员权限批处理（脚本开头使用 `fltmc` 检查权限）
- **注意**：脚本使用 `chcp 936` 与 GBK 编码，编辑时请保持编码以免中文乱码

### 安装与启用

1. 获取仓库：

```powershell
git clone https://github.com/qiqi0126/win10-ltsc2019-install-kit.git
```

2. 阅读 `docs/装系统分步清单.md` 与 `docs/驱动下载清单.md`，按顺序准备 U 盘、下载官方镜像与 `.NET 3.5` 离线源（如需要）。
3. 安装完成后，将 `scripts/` 整个目录复制到新系统（保持两个 `.bat` 在同一文件夹）。
4. 分别右键 `scripts\一键优化.bat` 与 `scripts\装完验收.bat`，选择“以管理员身份运行”；先阅读脚本内容再执行。
5. 如需纸质清单，把 `print/` 下的 Markdown 导出 PDF 后按 A4 打印。

### 快速开始

```text
1) 用官方媒体创建工具或其他可信方式制作安装 U 盘（覆盖前先备份数据）
2) 按 docs/装系统分步清单.md 设置 BIOS / UEFI → 分区 → 安装 → 首次进桌面
3) 按 docs/驱动下载清单.md 安装芯片组 / 显卡 / 网卡 / 声卡等官方驱动
4) 需要 .NET 3.5 时，用 DISM 指向离线源启用（见文档）
5) 管理员运行 scripts\一键优化.bat
6) 管理员运行 scripts\装完验收.bat，查看同目录生成的验收报告
```

更多细节和故障对照见 `print/打印页2-故障对照表.md`。

### 命令速览

| 文件 / 脚本 | 作用 |
| --- | --- |
| `docs/装系统分步清单.md` | 从 U 盘制作到首次进桌面的完整中文步骤 |
| `docs/驱动下载清单.md` | 驱动来源、核对方法与安装顺序 |
| `scripts/一键优化.bat` | 管理员运行：`.NET 3.5`、休眠、虚拟内存、索引 / 遥测 / OneDrive、电源计划等 |
| `scripts/装完验收.bat` | 管理员运行：生成系统版本、驱动、虚拟内存、磁盘、网络验收报告 |
| `print/打印页1-装机速查卡.md` | A4 装机速查卡 |
| `print/打印页2-故障对照表.md` | 常见启动 / 驱动 / 激活类故障对照 |
| `print/打印页3-软件清单.md` | 通用软件分类建议清单 |
| `python tests/check_kit.py` | 文档与脚本静态校验（CI 使用） |

### 架构总览

仓库按用途分为三层：`docs/` 是可执行的主流程文档，`scripts/` 是安装后的两个管理员批处理，`print/` 是面向打印的摘要卡；`tests/check_kit.py` 与 CI 负责文档编码、必需文件、批处理编码与失效引用检查。详见 [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)。

### 安全与可靠性

- 安装过程会清空目标磁盘，请先备份所有数据并确认启动盘选择正确。
- 仓库不附带 ISO、驱动或激活工具；请只从官方或可信来源获取系统镜像与驱动。
- 两个批处理修改系统设置（休眠、虚拟内存、服务 / 计划任务自启、电源计划等），请先阅读脚本并按需修改后再运行。
- 所有文档与脚本均由通用步骤构成，不包含真实主机、用户、序列号或密钥。
- 若设备使用 BitLocker / 设备加密，重装前请先备份恢复密钥并解密，避免数据不可恢复。

### 目录结构

```text
win10-ltsc2019-install-kit/
├── docs/
│   ├── 装系统分步清单.md
│   └── 驱动下载清单.md
├── scripts/
│   ├── 一键优化.bat          # GBK 编码，管理员运行
│   └── 装完验收.bat          # GBK 编码，管理员运行
├── print/
│   ├── 打印页1-装机速查卡.md
│   ├── 打印页2-故障对照表.md
│   └── 打印页3-软件清单.md
├── tests/check_kit.py        # 静态校验脚本（CI）
├── docs/ARCHITECTURE.md · docs/TESTING.md · docs/FAQ.md
├── assets/icon.png
├── .github/workflows/ci.yml
├── LICENSE · SECURITY.md · CONTRIBUTING.md · CHANGELOG.md · AGENTS.md
└── README.md
```

### 文档索引

| 文档 | 内容 |
| --- | --- |
| [docs/装系统分步清单.md](docs/装系统分步清单.md) | 主装机流程 |
| [docs/驱动下载清单.md](docs/驱动下载清单.md) | 驱动来源与核对清单 |
| [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | 仓库结构与脚本设计边界 |
| [docs/TESTING.md](docs/TESTING.md) | 静态校验结果与手工验收边界 |
| [docs/FAQ.md](docs/FAQ.md) | 装机、驱动、脚本编码与常见故障 |
| [CHANGELOG.md](CHANGELOG.md) · [CONTRIBUTING.md](CONTRIBUTING.md) · [SECURITY.md](SECURITY.md) · [AGENTS.md](AGENTS.md) | 变更、贡献、安全与代理约定 |

### 开发与测试

```bash
python tests/check_kit.py
```

- 校验内容：必需文件存在、Markdown 为 UTF-8、`.bat` 能用 GBK / GB18030 解码且非空、关键交叉引用不指向不存在的文档、`README` / `LICENSE` / 安全文档齐全。
- 修改 `.bat` 时请使用支持 GBK 的编辑器并保持 CRLF；仓库 `.gitattributes` 已声明 `*.bat text eol=crlf`。
- CI 在 `windows-latest` 上运行 Python 校验，不执行批处理。

### 已知限制与注意事项

- 仅面向简体中文 Windows 10 Enterprise LTSC 2019 x64；Windows 11、其他 LTSC 版本或其他语言版本的菜单名称与组件可能不同。
- 未提供 ISO、驱动、激活工具或其他二进制文件，需要自行准备合法来源。
- 文档中的 BIOS 按键、菜单名与分区布局因主板 / 固件而异，请以实际设备为准。
- 批处理脚本不会自动备份数据，也不会检查磁盘上的重要文件；重装与优化前必须自行备份。
- 未在真实新装系统上执行自动化验收；`scripts/装完验收.bat` 的报告字段取决于 WMI / CIM 可用性与系统状态。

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

- a step-by-step Chinese guide from USB preparation and BIOS settings through installation to first login;
- a driver download and verification checklist with official-source and install-order guidance;
- two elevated batch scripts: one-click tuning (`.NET 3.5` check, hibernation, page file, search indexing / telemetry / OneDrive startup, power plan) and post-install acceptance (writes a text report);
- three printable A4 quick cards: setup steps, troubleshooting table and software-list suggestions.

The repo contains text guides and reviewable batch scripts (GBK-encoded) only — no ISO, driver binaries or real machine details are bundled.

### Key Features

- **Step-by-step setup guide**: `docs/装系统分步清单.md` covers boot-media creation, BIOS/UEFI settings, partitioning, installation, first login and wrap-up.
- **Driver checklist**: `docs/驱动下载清单.md` lists official sources, verification methods and install-order guidance.
- **One-click tuning batch**: `scripts/一键优化.bat` prompts for `.NET 3.5`, disables hibernation, sets the page file, handles search indexing / telemetry / OneDrive startup and switches to a high-performance power plan.
- **Acceptance batch**: `scripts/装完验收.bat` collects OS build, drivers, page file, disks and network details into a text report beside the script.
- **A4 print pages**: three Markdown quick cards under `print/` ready for PDF export / printing.
- **Generic, sanitized templates**: every document uses generic steps and placeholder examples — no real accounts, serials, hostnames or keys.

### Verified Test Summary

Pre-release checks (see [docs/TESTING.md](docs/TESTING.md)):

| Check | Result |
| --- | --- |
| Python checker `tests/check_kit.py` (required files, UTF-8 docs, GBK/GB18030 batch decoding) | ✅ Passed |
| Cross-reference fix (removed stale reference to a non-existent ordering document) | ✅ Now points to README plus this guide / driver checklist |
| Sensitive-data scan | ✅ 0 hits |
| Actually reinstalling Windows / running the batch files | ⏸ Not performed on a real host during publication; validate in a VM or lab machine |

### 系统要求 / Requirements

- **Target OS**: Windows 10 Enterprise LTSC 2019 x64 (Simplified Chinese)
- **Authoring environment**: a working Windows PC (do not use the target USB stick as storage while writing it), a USB drive of 8 GB+, internet access for downloads
- **Script runtime**: elevated batch (the scripts check privileges with `fltmc`)
- **Note**: scripts use `chcp 936` and GBK encoding; preserve the encoding when editing or Chinese text will break

### Installation

1. Get the repository:

```powershell
git clone https://github.com/qiqi0126/win10-ltsc2019-install-kit.git
```

2. Read `docs/装系统分步清单.md` and `docs/驱动下载清单.md`; prepare the USB drive, official image and offline `.NET 3.5` source if needed.
3. After installing Windows, copy the whole `scripts/` folder to the new system (keep both `.bat` files in the same folder).
4. Right-click `scripts\一键优化.bat` and `scripts\装完验收.bat`, choose “Run as administrator”, and read each script before running it.
5. For paper copies, export the Markdown files under `print/` to PDF and print on A4.

### Quick Start

```text
1) Build the installer USB with the official media tool or another trusted method (back up data first)
2) Follow docs/装系统分步清单.md: BIOS/UEFI → partitions → install → first login
3) Follow docs/驱动下载清单.md to install official chipset / GPU / NIC / audio drivers
4) If .NET 3.5 is needed, enable it with DISM pointing at an offline source (see guide)
5) Right-click scripts\一键优化.bat → Run as administrator
6) Right-click scripts\装完验收.bat → Run as administrator, then read the report beside it
```

See `print/打印页2-故障对照表.md` for troubleshooting details.

### Command Overview

| File / script | Purpose |
| --- | --- |
| `docs/装系统分步清单.md` | Complete Chinese walkthrough from USB creation to first login |
| `docs/驱动下载清单.md` | Driver sources, verification and install order |
| `scripts/一键优化.bat` | Elevated tuning: `.NET 3.5`, hibernation, page file, indexing/telemetry/OneDrive, power plan |
| `scripts/装完验收.bat` | Elevated acceptance report: OS build, drivers, page file, disks, network |
| `print/打印页1-装机速查卡.md` | A4 setup quick card |
| `print/打印页2-故障对照表.md` | Common boot / driver / activation troubleshooting table |
| `print/打印页3-软件清单.md` | Generic software category checklist |
| `python tests/check_kit.py` | Static documentation/script validation (used by CI) |

### Architecture Overview

The repo has three layers: `docs/` holds the actionable main guides, `scripts/` holds the two post-install elevated batch files, and `print/` holds printable summaries; `tests/check_kit.py` and CI verify encodings, required files, batch encoding and stale references. See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

### Security & Reliability

- Installation erases the target disk; back up all data and double-check the selected boot drive first.
- No ISO, drivers or activation tools are bundled; obtain images and drivers only from official or trusted sources.
- Both batch files change system settings (hibernation, page file, service/scheduled-task startup, power plan); read and adapt them before running.
- Every guide and script uses generic steps — no real hostnames, users, serial numbers or keys.
- If BitLocker / device encryption is on, back up the recovery key and decrypt before reinstalling to avoid unrecoverable data.

### Repository Layout

```text
win10-ltsc2019-install-kit/
├── docs/
│   ├── 装系统分步清单.md
│   └── 驱动下载清单.md
├── scripts/
│   ├── 一键优化.bat          # GBK-encoded, run as administrator
│   └── 装完验收.bat          # GBK-encoded, run as administrator
├── print/
│   ├── 打印页1-装机速查卡.md
│   ├── 打印页2-故障对照表.md
│   └── 打印页3-软件清单.md
├── tests/check_kit.py        # Static checker (CI)
├── docs/ARCHITECTURE.md · docs/TESTING.md · docs/FAQ.md
├── assets/icon.png
├── .github/workflows/ci.yml
├── LICENSE · SECURITY.md · CONTRIBUTING.md · CHANGELOG.md · AGENTS.md
└── README.md
```

### Documentation Index

| Document | Contents |
| --- | --- |
| [docs/装系统分步清单.md](docs/装系统分步清单.md) | Main installation walkthrough |
| [docs/驱动下载清单.md](docs/驱动下载清单.md) | Driver sources and verification checklist |
| [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | Repository layout and script design boundaries |
| [docs/TESTING.md](docs/TESTING.md) | Static check results and manual acceptance scope |
| [docs/FAQ.md](docs/FAQ.md) | Setup, drivers, script encoding and troubleshooting |
| [CHANGELOG.md](CHANGELOG.md) · [CONTRIBUTING.md](CONTRIBUTING.md) · [SECURITY.md](SECURITY.md) · [AGENTS.md](AGENTS.md) | Changelog, contributing, security and agent conventions |

### Development & Testing

```bash
python tests/check_kit.py
```

- Checks: required files exist, Markdown decodes as UTF-8, `.bat` files decode as GBK / GB18030 and are non-empty, key cross-references do not point to missing docs, and README / LICENSE / security docs are present.
- Edit `.bat` files with a GBK-aware editor and keep CRLF; `.gitattributes` declares `*.bat text eol=crlf`.
- CI runs the Python checker on `windows-latest`; batch files are never executed.

### Known Limitations

- Targets Simplified Chinese Windows 10 Enterprise LTSC 2019 x64 only; Windows 11, other LTSC releases or other languages may use different menu names and components.
- No ISO, drivers, activation tools or other binaries are provided; prepare lawful sources yourself.
- BIOS keys, menu labels and partition layouts vary by motherboard/firmware — follow your actual device.
- Batch scripts do not back up data or check for important files; back up before reinstalling or tuning.
- Automated acceptance was not run on a freshly installed system; report fields from `scripts/装完验收.bat` depend on WMI/CIM availability and system state.

### Contributing & Feedback

Issues and PRs are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) and [AGENTS.md](AGENTS.md) first, keep Chinese and English docs in sync, and never submit real serial numbers, host details, direct driver links or activation tools.

### License

This project is released under the **MIT License**. See [LICENSE](LICENSE) for the full text.

### Disclaimer

This kit provides generic setup documentation and reviewable scripts only; it does not supply OS images, drivers or activation circumvention tools. Reinstalling, partitioning and changing system settings risk data loss or unbootable systems; back up data, verify hardware prerequisites, and accept that any loss from use is your responsibility.
