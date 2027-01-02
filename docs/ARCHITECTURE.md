# 架构总览 / Architecture Overview — Win10 LTSC 2019 Install Kit

## 简体中文

### 仓库分层

| 目录 | 内容 | 是否直接修改系统 |
| --- | --- | --- |
| `docs/` | 主流程文档、特殊机型适配、驱动核对清单与官方软件 / 开荒清单 | 否 |
| `scripts/` | `一键优化.bat`（修改设置，执行前需确认）、`装完验收.bat`（仅读取并写报告） | 仅 `一键优化.bat` 会修改设置 |
| `print/` | A4 速查卡、故障对照表、软件与开荒速查卡 | 否 |
| `tests/` | `check_kit.py`：编码、文件完整性、Markdown 链接、软件外链官方域名白名单、脚本静态断言、敏感模式与版本一致性校验 | 否 |

### 文档与脚本设计

- 文档按“准备 → 选路线（Legacy + MBR / UEFI + GPT）→ 制作启动 U 盘 → 分区（整盘新建 / 保留数据二选一）→ 安装 → 驱动与 .NET 3.5 → 优化 → 验收 → 开荒与官方软件”顺序组织，另附低端机 / 老机器适配建议与 `docs/特殊机型适配.md`（白牌公模 / 单盘多分区 / 无有线网口），`README` 与 `print/` 均引用主清单，避免重复定义步骤。
- `docs/必备软件与开荒清单.md` 只提供官方入口链接与 2027-01-02 核验的版本说明（含 Python / Git / Visual Studio Code / Node.js / Eclipse Temurin 编程工具链），不托管安装包、不提供网盘分流；`tests/check_kit.py` 对软件与开荒清单、打印页 3 的外链执行官方域名白名单校验（含 `python.org`、`git-scm.com`、`code.visualstudio.com`、`nodejs.org`、`adoptium.net`），并要求保留防流氓软件、取消全部附赠、驱动总裁仅应急、图吧工具箱只认官网等安全提示。
- 两个批处理通过 `chcp 936` 固定中文代码页；仓库 `.gitattributes` 对 `*.bat` 使用 `working-tree-encoding=GBK eol=crlf`（Git 存 UTF-8、检出转 GBK + CRLF），`.editorconfig` 对 `*.bat` 声明 CRLF 且不设置全局 UTF-8。
- `一键优化.bat`：先检查 `.NET 3.5` 注册表启用状态（未启用时提示并询问是否继续），再列出将要修改的项目并等待确认；随后关闭休眠、按物理内存计算虚拟内存（初始 = 内存/2、最大 = 内存×1.5，并限制上下限）、处理搜索索引 / 遥测 / OneDrive 自启，并在机型提供高性能电源计划时切换（没有该计划则保持当前计划并提示，不计警告）；休眠、虚拟内存、服务配置与快速启动等关键步骤检查返回码，并在结尾汇总警告。
- `装完验收.bat` 只读取系统信息（OS、CPU / 内存摘要、`firmware_type` 固件模式、磁盘 `PartitionStyle` 分区样式、分区与卷、驱动、虚拟内存、休眠文件、磁盘、网络、激活状态），通过 PowerShell CIM / Storage 查询并统一以 ANSI/GBK 写入同目录的 `验收报告.txt`，不使用 WMIC 直接追加，也不做系统修改。

### 边界

不包含任何安装镜像、驱动二进制、软件安装包、激活工具或机器专属配置；软件清单只链接官方站点，第三方官网 / 安装器是否出现推广位或附带勾选不由本仓库控制，需按清单说明核对签名并自定义安装；Windows / 驱动 / BIOS 菜单以实际设备为准。

## English

### Repository layers

| Directory | Contents | Modifies the system directly? |
| --- | --- | --- |
| `docs/` | Main walkthrough, special-machine guide, driver checklist and official software / first-boot checklist | No |
| `scripts/` | `一键优化.bat` (changes settings after confirmation), `装完验收.bat` (read-only, writes a report) | Only `一键优化.bat` changes settings |
| `print/` | A4 quick card, troubleshooting table, software / first-boot quick card | No |
| `tests/` | `check_kit.py`: encoding, required files, Markdown links, official-domain allowlist for software links, script static assertions, secret patterns and version consistency | No |

### Guide & script design

- Guides follow “prepare → choose route (Legacy + MBR or UEFI + GPT) → create USB → partitioning (clean-disk or data-preserving) → install → drivers & .NET 3.5 → tune → accept → first-boot & official software”, with low-end / older-hardware guidance and `docs/特殊机型适配.md` for white-label / multi-partition / Wi-Fi-only machines; `README` and `print/` reference the main guide to avoid conflicting steps.
- `docs/必备软件与开荒清单.md` (Chinese) provides official links and versions verified on 2027-01-02 only (including the Python / Git / Visual Studio Code / Node.js / Eclipse Temurin programming toolchain) — no hosted installers or mirrors; `tests/check_kit.py` enforces an official-domain allowlist for links in the software / first-boot checklist and print page 3 (including `python.org`, `git-scm.com`, `code.visualstudio.com`, `nodejs.org` and `adoptium.net`), and asserts that anti-bundleware, custom-install, emergency-only DrvCeo and official-site-only TuBa Toolbox guidance stays present.
- Batch files pin the Chinese code page with `chcp 936`; `.gitattributes` uses `working-tree-encoding=GBK eol=crlf` for `*.bat` (UTF-8 in Git, GBK + CRLF on checkout), and `.editorconfig` sets CRLF without a global UTF-8 charset.
- `一键优化.bat` checks the `.NET 3.5` registry state first (warns and asks before continuing if missing), lists the changes and waits for confirmation, then disables hibernation, computes a RAM-aware page file (initial = RAM/2, max = RAM×1.5 with bounds), adjusts search indexing / telemetry / OneDrive startup and selects the High Performance power plan when the machine provides it (otherwise keeps the current plan with a notice and no warning); key steps (hibernation, page file, service config, Fast Startup) check exit codes and warnings are summarized at the end.
- `装完验收.bat` only reads system information (OS, CPU / RAM summary, `firmware_type` firmware mode, disk `PartitionStyle`, partitions and volumes, drivers, page file, hibernation file, disks, network, activation) through PowerShell CIM / Storage and writes an ANSI/GBK `验收报告.txt` beside itself — no raw WMIC redirection, no system changes.

### Boundaries

No installer images, driver binaries, software installers, activation tools or machine-specific settings are included; the software checklist only links to official sites, and promotions or pre-checked extras on official pages / installers are outside this repository's control — follow the checklist guidance to verify signatures and use custom install; follow your actual firmware and device menus.
