# 测试与验证 / Testing & Verification — Win10 LTSC 2019 Install Kit

## 简体中文

### 发布前静态校验

| 检查 | 结果 |
| --- | --- |
| `tests/check_kit.py`：必需文件齐全且非空 | ✅ 通过 |
| 全部 Markdown 严格按 UTF-8 解码；相对链接目标存在 | ✅ 通过 |
| README 保持 `## 简体中文` / `## English` 双段及 16 + 16 个三级标题 | ✅ 通过 |
| `.bat` 为 GBK/GB18030 编码、纯 CRLF、无 UTF-8 BOM，且可被非 UTF-8 方式解码 | ✅ 通过 |
| `一键优化.bat` 关键断言：`.NET 3.5` 注册表检查、确认提示、按物理内存计算虚拟内存、逐项警告、快速启动兜底、电源计划缺失时保持当前计划不报错 | ✅ 通过 |
| `装完验收.bat` 关键断言：无 `wmic` 直接追加、PowerShell CIM 查询、ANSI/GBK 报告、`%SystemDrive%\hiberfil.sys`、激活状态过滤、CPU / 内存摘要、`firmware_type` 固件模式与磁盘 `PartitionStyle` 分区样式、`Get-Partition` / `Get-Volume` 分区与卷核对 | ✅ 通过 |
| 小众机型画像静态核对：白牌 N5105 / 单盘 C·D·E 多分区 / 无 TPM / Secure Boot 关闭 / 无有线网口 / Intel Wireless-AC 9461 场景已覆盖保留数据模式、离线 Wi-Fi 驱动、BIOS 按键与 LTSC 2019 驱动风险提示 | ✅ 通过（静态画像，不操作实机） |
| 文档一致性断言：Legacy + MBR / UEFI + GPT 双路线与低端机建议、OOBE 离线入口与 `bypassnro.cmd` 路径、Rufus 双路线启动盘、`sources\sxs`、GPT / MBR / 0x7B 处理、Intel/AMD 芯片组、官方运行库、回滚命令、官方软件与开荒清单关键内容、编程工具链（Python / Git / VS Code / Node.js / Eclipse Temurin） | ✅ 通过 |
| 软件与开荒清单外链官方域名白名单（豆包、微信、微信输入法、Chrome、7-Zip、LibreOffice、VLC、HiBit、Everything、图吧工具箱、驱动总裁、Rufus、Notepad++、qBittorrent、腾讯会议、微软官方，以及 Python `python.org`、Git `git-scm.com`、VS Code `code.visualstudio.com`、Node.js `nodejs.org`、Adoptium `adoptium.net` 等） | ✅ 通过 |
| 过时表述与敏感模式扫描（旧引用、个人路径等） | ✅ 0 命中 |
| `.editorconfig` 无全局 UTF-8；`.gitattributes` 的 `working-tree-encoding=GBK eol=crlf` 让 Git 存 UTF-8、检出为 GBK + CRLF | ✅ 通过 |
| 版本一致性（README 徽章 / CHANGELOG / SECURITY / AGENTS 均为 1.0.6） | ✅ 通过 |
| 官方软件版本二次核验（2027-01-02）：Chrome `160.0.8195.45`、LibreOffice `26.2.3`、微信输入法 `3.0.5.25`、Notepad++ `8.9.9.1`（2026-11-12）、qBittorrent `5.3.2` 等全部条目按官网 / 官方仓库复核，旧版本字符串已加回归防护 | ✅ 通过（仅官方页面静态核对，未实机安装） |

### 测试边界

以上仅为**静态校验**：解析文件编码、检查链接、扫描关键字与断言脚本文本。CI（`.github/workflows/ci.yml`）在 `windows-latest` 上运行同一检查器，同样**不执行**任何 `.bat` 文件。

以下项目**未**在真实 Windows 10 Enterprise LTSC 2019 x64 环境验证，需在虚拟机或测试机上人工验收：

- 真实制作启动 U 盘并按主清单分别完成 Legacy + MBR 与 UEFI + GPT 安装与 OOBE（低端机 / 机械硬盘也需实机复核耗时）；白牌 N5105 这类“单盘多分区 + 无有线网口”机器仅做了画像级静态核对，**未在该实机上执行安装或分区操作**；
- DISM 离线启用 `.NET 3.5`；
- 运行 `一键优化.bat`（含 `.NET 3.5` 检测、按物理内存计算虚拟内存、服务/计划任务与电源计划调整；包括无高性能计划的机型）及重启效果；
- 运行 `装完验收.bat` 并确认 `验收报告.txt` 在记事本中无乱码、各项数据可读（含 `firmware_type` 与 `PartitionStyle`）。
- 软件与开荒清单中的 2027-01-02 版本号来自官网页面 / 官方更新日志核对，未逐款下载并在真实 LTSC 2019 上安装验证；其中 Python 3.15.3、Git for Windows 2.56.1(2)、Visual Studio Code 1.151.1、Node.js 26.15.1 LTS、Eclipse Temurin JDK 25 LTS 25.0.5.1+2 仅核对官方页面与安装要求，1809 兼容性以官网安装器提示为准；第三方安装器的实际捆绑 / 兼容行为可能随版本变化，安装前仍需核对数字签名与系统要求。

### 复现命令

```bash
python tests/check_kit.py
```

## English

### Pre-release static checks

| Check | Result |
| --- | --- |
| `tests/check_kit.py`: required files exist and are non-empty | ✅ Passed |
| All Markdown decodes strictly as UTF-8; relative link targets exist | ✅ Passed |
| README keeps `## 简体中文` / `## English` sections with 16 + 16 level-three headings | ✅ Passed |
| `.bat` files are GBK/GB18030, CRLF-only, no UTF-8 BOM, and do not decode as valid UTF-8 | ✅ Passed |
| `一键优化.bat` assertions: `.NET 3.5` registry check, confirmation prompt, RAM-aware page file, per-step warnings, Fast Startup fallback, keeps current power plan when High Performance is absent | ✅ Passed |
| `装完验收.bat` assertions: no direct `wmic` append, PowerShell CIM queries, ANSI/GBK report, `%SystemDrive%\hiberfil.sys`, activation filter, CPU / RAM summary, `firmware_type`, disk `PartitionStyle`, and `Get-Partition` / `Get-Volume` partition / volume checks | ✅ Passed |
| Static niche-machine profile check: white-label N5105 / single disk split into C·D·E / no TPM / Secure Boot off / no Ethernet / Intel Wireless-AC 9461 covers data-preserving mode, offline Wi-Fi driver, BIOS key candidates and LTSC 2019 driver-risk warning | ✅ Passed (static profile only, no real-machine operation) |
| Doc consistency assertions: Legacy + MBR / UEFI + GPT routes and low-end guidance, OOBE offline entry and `bypassnro.cmd` path, Rufus dual-route USB creation, `sources\sxs`, GPT / MBR / 0x7B handling, Intel/AMD chipset, official runtimes, rollback commands, key content of the official software / first-boot checklist, and the programming toolchain (Python / Git / VS Code / Node.js / Eclipse Temurin) | ✅ Passed |
| Official-domain allowlist for software / first-boot checklist links (Doubao, WeChat, WeChat Input Method, Chrome, 7-Zip, LibreOffice, VLC, HiBit, Everything, TuBa Toolbox, DrvCeo, Rufus, Notepad++, qBittorrent, Tencent Meeting, Microsoft official, plus Python `python.org`, Git `git-scm.com`, VS Code `code.visualstudio.com`, Node.js `nodejs.org`, Adoptium `adoptium.net`, etc.) | ✅ Passed |
| Stale-phrase and secret-pattern scan (old references, personal paths, etc.) | ✅ 0 hits |
| `.editorconfig` has no global UTF-8; `.gitattributes` uses `working-tree-encoding=GBK eol=crlf` so Git stores UTF-8 and checks out GBK + CRLF | ✅ Passed |
| Version consistency (README badge / CHANGELOG / SECURITY / AGENTS all 1.0.6) | ✅ Passed |
| Second official-version audit (2027-01-02): Chrome `160.0.8195.45`, LibreOffice `26.2.3`, WeChat Input Method `3.0.5.25`, Notepad++ `8.9.9.1` (2026-11-12), qBittorrent `5.3.2` and every other entry re-checked against official pages / repositories, with regression guards for stale version strings | ✅ Passed (static official-page audit only, no real-host install) |

### Test boundary

All of the above are **static checks only**: encoding parsing, link validation, keyword scans and text assertions on scripts. CI (`.github/workflows/ci.yml`) runs the same checker on `windows-latest` and likewise **does not execute** any `.bat` file.

The following are **not** verified on a real Windows 10 Enterprise LTSC 2019 x64 host and require manual acceptance in a VM or test machine:

- building the USB installer and completing installation / OOBE with the main guide on both Legacy + MBR and UEFI + GPT machines (including low-end / HDD timing checks); the white-label N5105 scenario (single disk with multiple partitions, Wi-Fi-only) was checked only as a static profile, **no install or partition operation was performed on that machine**;
- enabling `.NET 3.5` offline with DISM;
- running `一键优化.bat` (`.NET 3.5` check, RAM-aware page file, service/scheduled-task and power plan changes, including machines without a High Performance plan) and verifying after reboot;
- running `装完验收.bat` and confirming `验收报告.txt` opens cleanly in Notepad with readable values (including `firmware_type` and `PartitionStyle`).
- installing every software package listed in the 2027-01-02 checklist on a real LTSC 2019 host: version numbers were verified against official pages / changelogs only, including Python 3.15.3, Git for Windows 2.56.1(2), Visual Studio Code 1.151.1, Node.js 26.15.1 LTS and Eclipse Temurin JDK 25 LTS 25.0.5.1+2, whose 1809 compatibility is subject to each vendor's installer notes; third-party installer bundling and compatibility may change, so verify signatures and system requirements before installing.

### Reproduce

```bash
python tests/check_kit.py
```
