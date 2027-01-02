# Changelog · 更新日志

## 1.0.6 — 2027-01-02

### 中文

- **二次逐项核验官方软件版本**：重新核对 `docs/必备软件与开荒清单.md` 中全部官方软件与编程工具条目的官网页面 / 官方仓库 / 官方更新日志，确认没有遗漏核心类别，也没有加入任何软件管家、安全卫士、捆绑推广、破解版、精简版、绿色修改版或激活工具。
- **修正 Google Chrome 版本**：由 `159.0.8154.113` 更新为 `160.0.8195.45`（2026-12-16 稳定版补丁；2027-01-02 按 Google Chrome VersionHistory 稳定通道复核；官网在线安装器会自动更新）。
- **修正 LibreOffice 版本**：由 `26.8.4`（并去除 `27.2.0.1` RC 的无官网依据描述）更正为 `26.2.3`（2027-01-02 官网下载页当前最新稳定版，Windows x86-64 提供 MSI；`25.8.7` 为旧版），并同步说明官网系统要求标注 Windows 10 / 11、未单独列出 1809。
- **澄清微信输入法与 Notepad++ 版本/日期**：微信输入法 `3.0.5.25` 经官网 Windows 下载入口当前安装包 `WeTypeSetup_3.0.5.25_3.exe` 复核确认，官网更新日志页当前仍公示 `3.0.4`（2026-12-11）；Notepad++ `8.9.9.1` 的官方发布日期修正为 `2026-11-12`。
- **确认其余软件版本无误**：豆包电脑版（官网最新版，自动更新）、微信 Windows `4.2.2`、7-Zip `26.07`、SumatraPDF `3.6.1`、VLC `3.0.24`、腾讯会议 `3.50.0.441`、HiBit Uninstaller `4.0.10`、Everything `1.4.1.1032`、图吧工具箱 `2027.01`、驱动总裁 `2.22.0.0`、Rufus `4.16`、Notepad++ `8.9.9.1`、qBittorrent `5.3.2`，以及 Python `3.15.3`、Git for Windows `2.56.1(2)`、Visual Studio Code `1.151.1`、Node.js `26.15.1 LTS`、Eclipse Temurin JDK `25 LTS 25.0.5.1+2` 均与官方页面一致；Microsoft Edge（可选）与微软官方 VC++ / DirectX 运行库继续只给官方入口。
- **文档、打印页与静态校验同步**：`print/打印页3-软件清单.md` 更新 Chrome 与 LibreOffice 版本；`README.md` 徽章、`SECURITY.md`、`AGENTS.md`、`docs/TESTING.md` 同步到 1.0.6；`tests/check_kit.py` 增加当前版本断言，并阻止旧版 Chrome / LibreOffice 版本字符串回流到软件清单与打印页 3。
- 本版仍只做官方页面与仓库的静态核对，**未在真实 Windows 10 LTSC 2019 上逐款下载安装**；官网可能随时更新，实际下载以官网当前页面为准。

### English

- **Second full official-version audit**: re-checked every official software and programming-tool entry in `docs/必备软件与开荒清单.md` against vendor pages, official repositories and official changelogs; confirmed no core category is missing and no PC manager, security-suite bundleware, cracked/lite/modified build or activation tool was added.
- **Fixed Google Chrome version**: corrected `159.0.8154.113` to `160.0.8195.45` (stable patch dated 2026-12-16; re-verified via Google Chrome VersionHistory stable channel on 2027-01-02; the official online installer updates automatically).
- **Fixed LibreOffice version**: corrected `26.8.4` (and removed the inaccurate `27.2.0.1` RC claim) to `26.2.3` (the current latest stable release on the official download page on 2027-01-02, with a Windows x86-64 MSI; `25.8.7` is the older version), and clarified that the official system requirements list Windows 10 / 11 without explicitly naming 1809.
- **Clarified WeChat Input Method version / Notepad++ date**: WeChat Input Method `3.0.5.25` was confirmed through the current official Windows download `WeTypeSetup_3.0.5.25_3.exe`, while the official changelog page still lists `3.0.4` (2026-12-11); Notepad++ `8.9.9.1` official release date corrected to `2026-11-12`.
- **Confirmed all other versions**: Doubao Desktop (official latest, auto-updating), WeChat for Windows `4.2.2`, 7-Zip `26.07`, SumatraPDF `3.6.1`, VLC `3.0.24`, Tencent Meeting `3.50.0.441`, HiBit Uninstaller `4.0.10`, Everything `1.4.1.1032`, TuBa Toolbox `2027.01`, DrvCeo `2.22.0.0`, Rufus `4.16`, Notepad++ `8.9.9.1`, qBittorrent `5.3.2`, plus Python `3.15.3`, Git for Windows `2.56.1(2)`, Visual Studio Code `1.151.1`, Node.js `26.15.1 LTS` and Eclipse Temurin JDK `25 LTS 25.0.5.1+2` all match their official pages; Microsoft Edge (optional) and Microsoft official VC++ / DirectX runtimes remain official-link-only.
- **Docs, print card and static checks synced**: `print/打印页3-软件清单.md` updated for Chrome and LibreOffice; the `README.md` badge, `SECURITY.md`, `AGENTS.md` and `docs/TESTING.md` bumped to 1.0.6; `tests/check_kit.py` now asserts the current versions and blocks the stale Chrome / LibreOffice version strings from returning to the software checklist or print page 3.
- This release remains a static audit against official pages and repositories only; **no software was downloaded and installed one by one on a real Windows 10 LTSC 2019 host**. Official pages may change at any time — always use the current official download page.

## 1.0.5 — 2027-01-02

### 中文

- **补全编程工具链与官方必备软件**：在 `docs/必备软件与开荒清单.md` 新增 1.5 节「编程与开发工具」，补充 Python 3.15.3（`python.org`）、Git for Windows 2.56.1(2)（`git-scm.com`）、Visual Studio Code 1.151.1（`code.visualstudio.com`）、Node.js 26.15.1 LTS（`nodejs.org`）、Eclipse Temurin JDK 25 LTS 25.0.5.1+2（`adoptium.net`）的官方入口、核验版本、安装选项与验证命令；原有豆包、微信、微信输入法、Chrome、7-Zip、LibreOffice、SumatraPDF、VLC、腾讯会议、HiBit Uninstaller、Everything、图吧工具箱、驱动总裁、Rufus、Notepad++、qBittorrent、Microsoft Edge（可选）与微软官方运行库全部保留并核对，全部只给官网入口，不收破解版 / 精简版 / 绿色修改版 / 激活工具。
- **开荒流程加入编程工具安装与验收**：`docs/必备软件与开荒清单.md` 的 2.6 / 2.7 / 2.9 节新增编程工具安装顺序与验收项，并新增 2.11 节，明确 Python 勾选 `Add python.exe to PATH`、VS Code 勾选 Add to PATH 与仅用官方 Marketplace、Git 的 PATH 与默认编辑器选项、Node.js 不勾选自动安装额外工具、Temurin JDK 的 MSI 安装与 `JAVA_HOME` 检查，以及 `python --version` / `git --version` / `code --version` / `node -v` / `npm -v` / `java -version` / `javac -version` 统一验收命令。
- **文档、打印页与 FAQ 同步**：`docs/装系统分步清单.md` §⑩ / §⑪、`print/打印页3-软件清单.md`、`docs/FAQ.md` 中英文、`docs/TESTING.md`、`docs/ARCHITECTURE.md`、`SECURITY.md`、`AGENTS.md` 与 `README.md` 中英文同步新增编程工具链；打印页 3 增加 5 项编程工具速查行与验收提示。
- **扩充静态校验**：`tests/check_kit.py` 的官方域名白名单加入 `python.org`、`git-scm.com`、`code.visualstudio.com`、`nodejs.org`、`adoptium.net`，并断言软件清单 / 打印页 / FAQ / README 中的编程工具、版本号、官方入口与验证命令；版本一致性更新至 1.0.5。
- 本版仅依据 2027-01-02 官方页面核对版本与官方下载入口，并完成静态校验；**未在真实 Windows 10 LTSC 2019 上逐款下载安装上述编程工具**，1809 兼容性以各官网安装器与支持说明为准，详见 `docs/TESTING.md`。

### English

- **Expanded programming toolchain and official essential software**: added section 1.5 “Programming & development tools” to `docs/必备软件与开荒清单.md`, covering Python 3.15.3 (`python.org`), Git for Windows 2.56.1(2) (`git-scm.com`), Visual Studio Code 1.151.1 (`code.visualstudio.com`), Node.js 26.15.1 LTS (`nodejs.org`) and Eclipse Temurin JDK 25 LTS 25.0.5.1+2 (`adoptium.net`) with official links, verified versions, install options and verification commands; all previous entries — Doubao, WeChat, WeChat Input Method, Chrome, 7-Zip, LibreOffice, SumatraPDF, VLC, Tencent Meeting, HiBit Uninstaller, Everything, TuBa Toolbox, DrvCeo, Rufus, Notepad++, qBittorrent, Microsoft Edge (optional) and Microsoft official runtimes — were reviewed and retained, with official links only and no cracked, lite, modified or activation tools.
- **Programming tools in first-boot setup and acceptance**: updated sections 2.6 / 2.7 / 2.9 and added section 2.11, covering Python's `Add python.exe to PATH`, VS Code's Add to PATH and official Marketplace only, Git PATH and default editor choices, Node.js automatic extra-tools opt-out, Temurin JDK MSI and `JAVA_HOME` checks, plus a unified verification list: `python --version`, `git --version`, `code --version`, `node -v`, `npm -v`, `java -version` and `javac -version`.
- **Docs, print card and FAQ synced**: updated `docs/装系统分步清单.md` §⑩ / §⑪, `print/打印页3-软件清单.md`, `docs/FAQ.md` (Chinese and English), `docs/TESTING.md`, `docs/ARCHITECTURE.md`, `SECURITY.md`, `AGENTS.md` and both language sections of `README.md`; print page 3 now has five compact programming-tool rows and verification hints.
- **Expanded static checks**: added `python.org`, `git-scm.com`, `code.visualstudio.com`, `nodejs.org` and `adoptium.net` to the official-domain allowlist in `tests/check_kit.py`, with assertions for programming tools, versions, official links and verification commands across the software checklist / print page / FAQ / README; version consistency bumped to 1.0.5.
- This release verified versions and official download pages on 2027-01-02 and passed static checks only; **none of the programming tools were downloaded and installed on a real Windows 10 LTSC 2019 host**. Compatibility with 1809 is subject to each vendor's installer and support notes — see `docs/TESTING.md`.

## 1.0.4 — 2027-01-02

### 中文

- **新增特殊机型适配文档**：新增 `docs/特殊机型适配.md`，面向白牌 / 公模 N5105（Jasper Lake）、单盘 1TB SSD 分 C/D/E 三分区、无 TPM、Secure Boot 关闭、仅 Intel Wireless-AC 9461 Wi-Fi 无有线网口、16GB 内存仅可见约 11.75GB 的小众机型画像，给出逐项适配结论、风险提示与专项验收清单。
- **新增“保留数据模式”**：主清单第⑥步改为双模式——整盘新建（数据可全部清除）与保留数据（单盘多分区只格式化原 C 系统分区，不动 EFI / MSR / Recovery / D / E，不执行 `clean` / `convert`）；避免把单盘 C/D/E 当三块盘而误删 D/E；补充原系统 Win11 激活不等于 LTSC 2019 激活的提醒。
- **无有线网口 / 无线网卡离线准备**：主清单、驱动下载清单、打印页与 FAQ 补充 Intel AC 9461 等无线网卡官方 Win10 64-bit 驱动提前放 U 盘 `DRIVER\wifi\`、设备管理器按硬件 ID 查找、安卓手机 USB 网络共享应急；白牌公模按 CPU 平台 + 硬件 ID 找 Intel 官方驱动。
- **白牌 AMI 与无 TPM / Secure Boot 关闭适配**：补充白牌 AMI 常见 Boot Menu / BIOS 按键候选（F7/F11/F12/ESC/F2/Fn 组合）、LTSC 2019 不强制 TPM 2.0 / Secure Boot（保持关闭也可装）、BIOS 保留内存（UMA/DVMT）只可谨慎尝试且 11.75GB 已够用。
- **系统版本风险提示**：明确 LTSC 2019（1809）对 Jasper Lake 属于旧系统装新平台；Intel 官方新版核显驱动支持列表不包含 1809，核显 / 音频 / 芯片组驱动可能不全；日常使用优先改用 Windows 10 LTSC 2021（21H2）/ 22H2，坚持 LTSC 2019 需离线备齐官方驱动并接受风险。
- **装完验收增强**：`scripts/装完验收.bat` 新增【7.5】`Get-Partition` / `Get-Volume` 分区与卷清单，保留数据模式装完可直接核对 D/E 等非系统分区仍在。
- **文档与测试同步**：README 中英文、FAQ、TESTING、ARCHITECTURE、SECURITY、AGENTS、打印页 1/2 与必备软件清单同步到 v1.0.4；`tests/check_kit.py` 增加特殊机型文档、保留数据模式、离线 Wi-Fi 驱动、验收分区 / 卷命令断言；版本一致性更新至 1.0.4。
- 本版针对白牌 N5105 画像仅做**静态画像测试与文档 / 脚本静态校验**，**未操作该实机，也未在真实 Windows 10 LTSC 2019 上执行安装或批处理**。

### English

- **Added special-machine guide**: new `docs/特殊机型适配.md` covers white-label / unbranded N5105 (Jasper Lake), one 1TB SSD split into C/D/E, no TPM, Secure Boot off, Wi-Fi-only Intel Wireless-AC 9461, and 16GB RAM with about 11.75GB visible; it provides per-item verdicts, risk notes and a dedicated acceptance checklist.
- **Added data-preserving mode**: step ⑥ in the main guide now has two modes — clean disk (all data may be erased) and data-preserving (format only the old C system partition on a multi-partition single disk; leave EFI / MSR / Recovery / D / E untouched; never run `clean` / `convert`). This prevents treating a single C/D/E disk as three separate disks and wiping D/E; also notes that existing Windows 11 activation does not activate LTSC 2019.
- **Wi-Fi-only / offline wireless driver preparation**: main guide, driver checklist, print cards and FAQ now cover downloading the official Windows 10 64-bit driver for Intel AC 9461 and similar adapters ahead of time into `DRIVER\wifi\`, finding drivers by hardware ID in Device Manager, and Android USB tethering as a temporary fallback; white-label machines should match CPU platform plus hardware ID to Intel official drivers.
- **White-label AMI / no-TPM / Secure-Boot-off adaptation**: added common white-label AMI boot-menu / BIOS key candidates (F7/F11/F12/ESC/F2/Fn combos), clarified LTSC 2019 does not require TPM 2.0 or Secure Boot (staying disabled is fine), and covered firmware-reserved RAM (UMA/DVMT) caution — 11.75GB is already sufficient.
- **OS-version risk note**: clarified that LTSC 2019 (1809) on Jasper Lake is an old OS on a newer platform; Intel's newer official graphics driver support table does not include 1809, so graphics / audio / chipset drivers may be incomplete. Prefer Windows 10 LTSC 2021 (21H2) / 22H2 for daily use; if staying on LTSC 2019, prepare official offline drivers and accept the risk.
- **Acceptance script enhancement**: `scripts/装完验收.bat` now adds section 7.5 with `Get-Partition` / `Get-Volume` listings so data-preserving installs can verify D/E and other non-system partitions remain present.
- **Docs & tests synced**: README (both languages), FAQ, TESTING, ARCHITECTURE, SECURITY, AGENTS, print pages 1/2 and the software checklist updated to v1.0.4; `tests/check_kit.py` adds assertions for the special-machine guide, data-preserving mode, offline Wi-Fi driver and partition / volume acceptance queries; version consistency bumped to 1.0.4.
- This release performed **static profile testing and static doc/script checks only for the white-label N5105 profile** — **no operation was performed on that real machine, and no install or batch execution was run on a real Windows 10 LTSC 2019 host**.

## 1.0.3 — 2027-01-02

### 中文

- **适配全机型：新增 UEFI + GPT 安装路线**：`docs/装系统分步清单.md` 开头新增 Legacy + MBR / UEFI + GPT 路线选择表；Rufus 改为双路线参数；补充 UEFI 路线检查 `EFI\BOOT\BOOTX64.EFI`、Boot Menu 选带 `UEFI:` 前缀项、BIOS 关闭 CSM / Boot Mode=UEFI Only / Secure Boot 处理、UEFI 4 个左右分区（EFI / MSR / 恢复 / 主分区）核对、`msinfo32` 与磁盘管理复核启动模式 / 分区样式、`convert gpt` 与 UEFI 找不到 U 盘 / 签名错误排障，并补充 BitLocker 解密提醒、Intel RST / VMD 存储驱动加载与 ARM64 / 32 位 UEFI 不适用边界。
- **适配低端机 / 老机器**：主清单新增「低端机 / 老机器适配建议」（2GB / 4GB 内存、机械硬盘、集显、关闭透明效果与调整为最佳性能、关闭常驻自启、优先加内存 / 换 SSD、32 位 UEFI 设备限制）；`docs/必备软件与开荒清单.md` 新增 2.10 节；`print/打印页1`、`print/打印页3` 同步速查提示；`docs/驱动下载清单.md` 补充老机驱动来源优先级说明。
- **脚本全机型兼容**：`scripts/一键优化.bat` 在机型没有高性能电源计划时保持当前电源计划并给出提示（不再计为警告），避免部分笔记本 / 新平台被误报失败；`scripts/装完验收.bat` 新增 CPU / 内存摘要、`firmware_type` 固件模式（UEFI / Legacy）与磁盘 `PartitionStyle`（GPT / MBR）输出，便于核对安装路线。
- **打印页与文档同步**：`print/打印页1` 重写为双路线速查卡，`print/打印页2` 增加 UEFI 启动项 / Secure Boot / GPT 与 MBR 冲突排障，`print/打印页3` 更新 Rufus 参数与低端机提示；README 中英文、FAQ（新增全机型与低端机问答）、ARCHITECTURE、TESTING、AGENTS、SECURITY 与版本号同步至 v1.0.3。
- **扩充静态校验**：`tests/check_kit.py` 增加双路线（UEFI + GPT / Legacy + MBR）、低端机建议、电源计划缺失兼容处理、验收固件模式与分区样式断言，版本一致性检查更新到 1.0.3。
- 本版仍仅做静态校验（含在 Windows 11 上只读验证 `$env:firmware_type` / `Get-Disk` 命令可用性），**未在真实 Windows 10 LTSC 2019 上分别完成两条路线重装或运行批处理**；实际效果请在虚拟机 / 测试机按 `docs/TESTING.md` 手工复核。

### English

- **All-machine support: added UEFI + GPT route**: added a Legacy + MBR vs. UEFI + GPT route table at the top of `docs/装系统分步清单.md`; Rufus instructions now cover both routes; added `EFI\BOOT\BOOTX64.EFI` checks, selecting the `UEFI:` boot entry, disabling CSM / `UEFI Only` / Secure Boot handling, checking the ~4 UEFI partitions (EFI / MSR / Recovery / Primary), verifying firmware mode and partition style with `msinfo32` / Disk Management, and `convert gpt` plus UEFI USB / Secure Boot troubleshooting; also added BitLocker decryption reminders, Intel RST / VMD storage-driver loading and ARM64 / 32-bit UEFI exclusions.
- **Low-end / older-machine guidance**: the main guide now has a dedicated low-end section (2GB / 4GB RAM, HDD, integrated graphics, disable transparency and use best-performance mode, trim startup apps, prefer RAM / SSD upgrades, 32-bit UEFI limitation); added section 2.10 to `docs/必备软件与开荒清单.md`; updated `print/打印页1` and `print/打印页3`; added older-hardware driver source notes to `docs/驱动下载清单.md`.
- **Scripts compatible across machines**: `scripts/一键优化.bat` now keeps the current power plan with a notice (not a warning) when High Performance is unavailable, avoiding false failures on some laptops / newer platforms; `scripts/装完验收.bat` now reports a CPU / RAM summary, `firmware_type` (UEFI or Legacy) and disk `PartitionStyle` (GPT or MBR) to verify the chosen route.
- **Print pages & docs synced**: rewrote `print/打印页1` as a dual-route quick card, added UEFI boot entry / Secure Boot / GPT-MBR conflict rows to `print/打印页2`, updated `print/打印页3` Rufus options and low-end notes; synced README (both languages), FAQ (new all-machine and low-end Q&As), ARCHITECTURE, TESTING, AGENTS, SECURITY and bumped the version to v1.0.3.
- **Expanded static checks**: `tests/check_kit.py` now asserts both routes (UEFI + GPT / Legacy + MBR), low-end guidance, graceful missing power plan handling, firmware / partition report fields and version consistency at 1.0.3.
- This release remains statically checked (plus a read-only Windows 11 check that `$env:firmware_type` / `Get-Disk` work), **not verified by real Windows 10 LTSC 2019 reinstalls on both routes or by executing the batch files**; validate on a VM / test machine per `docs/TESTING.md`.

## 1.0.2 — 2027-01-02

### 中文

- **新增官方必备软件与开荒清单**：新增 `docs/必备软件与开荒清单.md`，按 2027-01-02 官网核验版本列出豆包电脑版、微信 4.2.2、微信输入法 3.0.5.25、Chrome 159.0.8154.113、7-Zip 26.07、LibreOffice 26.8.4、SumatraPDF 3.6.1、VLC 3.0.24、腾讯会议 3.50.0.441、HiBit Uninstaller 4.0.10、Everything 1.4.1.1032、图吧工具箱 2027.01、驱动总裁 2.22.0.0、Rufus 4.16、Notepad++ 8.9.9.1、qBittorrent 5.3.2 及微软官方运行库，全部只给官方入口，不托管安装包。
- **防流氓软件与特殊工具边界**：新增「防流氓软件铁律」，明确不装软件管家 / 卫士 / 管家 / 清理 / 加速 / 壁纸 / 导航 / 带弹窗软件、破解版、精简版、绿色修改版和激活工具；安装必须自定义并取消全部附赠，核对数字签名；驱动总裁只在缺驱动时应急且只装本体，图吧工具箱只认 `tbtool.cn` 且只做硬件验机，HiBit 清理前先建还原点。
- **新增开荒流程与验收**：覆盖确认系统 / 激活、创建还原点、Windows Update、隐私与基础设置、`.NET 3.5` / 驱动 / 运行库、一键优化与验收、官方软件安装顺序、默认应用 / 启动项 / 浏览器扩展 / 输入法 / Defender 收尾、驱动导出、防流氓软件自查与开荒验收清单。
- **打印页与主流程同步**：`print/打印页3-软件清单.md` 重写为「软件清单与开荒速查卡」，打印页 1、主装机清单 §⑪ 与最终检查清单同步引用；修正 Windows 10 LTSC 2019 不自带 Microsoft Edge（仅自带 IE11，Edge 需官网单独下载安装，且微软支持列表包含 LTSC 2019）的事实说明；README 中英文、FAQ、ARCHITECTURE、TESTING、AGENTS、CONTRIBUTING、SECURITY 全部同步，版本号更新为 v1.0.2。
- **扩充静态校验**：`tests/check_kit.py` 增加新清单必需文件、关键软件与开荒断言，并对软件与开荒清单及打印页 3 的外链执行官方域名白名单校验（只允许豆包、腾讯、谷歌、7-Zip、LibreOffice、VideoLAN、HiBit、Everything、图吧、驱动总裁、Rufus、Notepad++、qBittorrent、微软等官方域名），防止后续误加第三方下载站或网盘链接。
- **其他细修**：统一 README、主装机清单与打印页 1 的开荒顺序为「确认系统 / 激活 → 创建初始还原点 → Windows Update → 隐私与基础设置 → `.NET 3.5` / 驱动 / 运行库 → 一键优化 → 验收 → 官方软件」；修正文件资源管理器显示扩展名的设置说明与 FAQ 中 `.NET 3.5` 表述，补充 OneDrive 自启恢复步骤；移除第三方社区运行库合集推荐，只保留微软官方运行库；补充 LTSC 2019 默认不带 Microsoft Store 的说明、PowerShell 数字签名校验命令、脚本重复运行与副作用说明、驱动备份盘符提示、Defender 排除项检查，并补齐 README / FAQ 中的 SumatraPDF 与可选 Edge。
- 本版仍仅做静态校验：软件版本号来自官网页面 / 官方更新日志核对，**未逐款在真实 Windows 10 LTSC 2019 上下载安装验证**；第三方安装器的实际捆绑 / 兼容行为可能随版本变化，安装前需核对签名与系统要求。

### English

- **Added official software & first-boot checklist**: new `docs/必备软件与开荒清单.md` (Chinese) lists Doubao Desktop, WeChat 4.2.2, WeChat Input Method 3.0.5.25, Chrome 159.0.8154.113, 7-Zip 26.07, LibreOffice 26.8.4, SumatraPDF 3.6.1, VLC 3.0.24, Tencent Meeting 3.50.0.441, HiBit Uninstaller 4.0.10, Everything 1.4.1.1032, TuBa Toolbox 2027.01, DrvCeo 2.22.0.0, Rufus 4.16, Notepad++ 8.9.9.1, qBittorrent 5.3.2 and Microsoft official runtimes (versions verified on 2027-01-02), with official links only and no hosted installers.
- **Anti-bundleware rules & special-tool boundaries**: added hard rules against PC managers, security suites, cleaners, boosters, wallpaper/navigation tools, pop-up software, cracked/lite/modified builds and activation tools; require custom install, clearing every bundled option and checking digital signatures; DrvCeo is emergency-only and only its main program may be installed; TuBa Toolbox must come from `tbtool.cn` and is for hardware checking only; create a restore point before HiBit cleanup.
- **Added first-boot workflow & acceptance**: confirm OS / activation → restore point → Windows Update → privacy / basic settings → `.NET 3.5` / drivers / runtimes → tuning & acceptance → ordered official software install → default apps / startup / browser extensions / input methods / Defender review → driver export, anti-bundleware self-check and acceptance table.
- **Print page & guide sync**: rewrote `print/打印页3-软件清单.md` as a software / first-boot quick card; linked it from print page 1, main guide §⑪ and the final checklist; corrected the fact that Windows 10 LTSC 2019 does not include Microsoft Edge (IE11 only; Edge must be downloaded separately from Microsoft, whose supported-OS list includes LTSC 2019); synced README (both languages), FAQ, ARCHITECTURE, TESTING, AGENTS, CONTRIBUTING, SECURITY and bumped the version to v1.0.2.
- **Expanded static checks**: `tests/check_kit.py` now requires the new checklist, asserts key software / first-boot content, and enforces an official-domain allowlist for links in the software / first-boot checklist and print page 3 (Doubao, Tencent, Google, 7-Zip, LibreOffice, VideoLAN, HiBit, Everything, TuBa, DrvCeo, Rufus, Notepad++, qBittorrent, Microsoft official, etc.) to prevent third-party download or mirror links.
- **Other detail fixes**: aligned the first-boot order across README, the main guide and print page 1 as “confirm OS / activation → create initial restore point → Windows Update → privacy / basic settings → `.NET 3.5` / drivers / runtimes → tuning → acceptance → official software”; corrected the File Explorer file-extension setting instructions and the `.NET 3.5` wording in FAQ, added OneDrive startup recovery steps; removed the third-party community runtime-pack recommendation, keeping Microsoft official runtimes only; added notes that LTSC 2019 omits Microsoft Store, a PowerShell signature-check command, repeated-run / side-effect notes, drive-letter hints for driver backup, a Defender exclusions check, and SumatraPDF / optional Edge in README and FAQ software lists.
- This release remains statically checked only: version numbers were verified against official pages / changelogs, **not downloaded and installed one by one on a real Windows 10 LTSC 2019 host**; third-party installer bundling / compatibility may change, so verify signatures and system requirements before installing.

## 1.0.1 — 2027-01-02

### 中文

- **修复装机指南 OOBE 命令错误**：优先使用 LTSC 2019 自带「我没有 Internet 连接」离线入口；`bypassnro` 备用路径改为 `cd C:\Windows\System32\oobe` 后先确认 `bypassnro.cmd` 再运行，避免出现 `oobe\oobe\...` 的无效命令；补充笔记本 `Shift + Fn + F10` 说明。
- **新增制作启动 U 盘步骤**：主清单与打印页补上 Rufus（MBR / BIOS / NTFS / 卷标 WIN10）流程及 `bootmgr`、`install.wim|esd`、`sources\sxs` 检查，修正 README 声称覆盖但正文缺失的问题。
- **修复装机细节**：删除「点错升级不会有灾难」的错误说法；磁盘容量改为示例而非硬编码；补充 CPU 无核显时不可移装独显的说明、CSM 菜单位置因主板而异、Legacy + MBR 的 2TB 上限提示、GPT 分区报错处理、0x7B 蓝屏处理与 IDE→AHCI 安全模式切换法。
- **重写 `一键优化.bat`**：新增 `.NET 3.5` 注册表启用检查与执行前确认；虚拟内存改为按物理内存动态计算（初始 = 内存/2、最大 = 内存×1.5，限 2048–8192 / 4096–16384 MB）；休眠、虚拟内存、服务配置、电源计划与快速启动等关键步骤检查返回码并汇总警告，不再把失败统称完成。
- **重写 `装完验收.bat`**：移除与 `chcp 936` 混用的 WMIC 重定向，改用 PowerShell CIM 查询并统一以 ANSI/GBK 写入 `验收报告.txt`；报告目录不可写时直接报错退出；休眠文件路径改用 `%SystemDrive%\hiberfil.sys`。
- **统一驱动与运行库来源**：芯片组驱动覆盖 Intel 与 AMD；运行库改为微软官方 VC++ 2015–2022 Redistributable / DirectX End-User Runtime，不再推荐「放心用」的第三方修复工具；补充 `.NET 3.5` 需管理员命令行并先确认 `sources\sxs`。
- **文档同步**：README 中英文、主清单、驱动清单、打印页、FAQ、ARCHITECTURE、TESTING、AGENTS、CONTRIBUTING、SECURITY 全部同步；新增一键优化回滚说明；修正 `.editorconfig` 的 UTF-8 全局设置与 GBK 批处理冲突；`.gitattributes` 对 `*.bat` 使用 `working-tree-encoding=GBK eol=crlf`（Git 存 UTF-8、检出自动转 GBK + CRLF，避免 LF 导致 `goto` 标签异常）；扩充 `tests/check_kit.py` 静态校验范围。
- 本版仍仅做静态校验（Markdown UTF-8/相对链接、批处理 GBK+CRLF、脚本关键断言、敏感模式、版本一致性），**未在真实 Windows 10 LTSC 2019 上重装或运行批处理**。

### English

- **Fixed OOBE command error in the setup guide**: prefer LTSC 2019's built-in "I don't have internet" offline path; fallback now `cd C:\Windows\System32\oobe`, verify `bypassnro.cmd`, then run it (avoids invalid `oobe\oobe\...`); noted `Shift + Fn + F10` on laptops.
- **Added USB creation steps**: main guide and print card now cover Rufus (MBR / BIOS / NTFS / volume label WIN10) and checks for `bootmgr`, `install.wim|esd`, `sources\sxs`, matching README's claim.
- **Fixed setup details**: removed the incorrect "clicking upgrade is harmless" claim; disk capacity is now an example; clarified discrete-GPU removal only with integrated graphics, CSM menu locations vary, the Legacy + MBR 2TB limit, GPT partition errors, 0x7B blue screen and the IDE→AHCI safe-mode switch procedure.
- **Rewrote `一键优化.bat`**: added a `.NET 3.5` registry check and pre-run confirmation; page file now scales with physical RAM (initial = RAM/2, max = RAM×1.5, bounded to 2048–8192 / 4096–16384 MB); checks exit codes per step and summarizes warnings instead of reporting success on failure.
- **Rewrote `装完验收.bat`**: removed WMIC redirection that broke under `chcp 936`, switched to PowerShell CIM with consistent ANSI/GBK `验收报告.txt`; fails clearly if the report folder is not writable; hibernation path now `%SystemDrive%\hiberfil.sys`.
- **Unified driver/runtime sources**: chipset covers Intel and AMD; runtimes use Microsoft official VC++ 2015–2022 Redistributable / DirectX End-User Runtime instead of third-party repair tools; `.NET 3.5` requires an elevated prompt and checking `sources\sxs` first.
- **Docs synced**: README (both languages), main guide, driver checklist, print pages, FAQ, ARCHITECTURE, TESTING, AGENTS, CONTRIBUTING, SECURITY; added rollback steps; fixed `.editorconfig` global UTF-8 vs GBK batch conflict; `.gitattributes` uses `working-tree-encoding=GBK eol=crlf` for `*.bat` (UTF-8 in Git, checked out as GBK + CRLF, avoiding LF-breaking `goto` labels); expanded `tests/check_kit.py` static checks.
- This release remains statically checked only (Markdown UTF-8/relative links, batch GBK+CRLF, key script assertions, secret patterns, version consistency); **not reinstalled or run on a real Windows 10 LTSC 2019 machine**.

## 1.0.0 — 2026-12-25

### 中文

- 首次公开发布 **Win10 LTSC 2019 装机与优化套件（Win10 LTSC 2019 Install Kit）**。
- 提供面向 Windows 10 Enterprise LTSC 2019 x64 的分步装机清单、驱动下载核对清单、一键优化与装完验收批处理、三页 A4 打印速查卡以及文档/编码静态校验脚本；修正一处失效文档引用。
- 全部源码、文档、测试与脚本均已完成脱敏与隐私复查：不包含真实账号、密钥、服务器地址、个人路径或私有数据。
- 发布前验证记录见 [docs/TESTING.md](docs/TESTING.md)。

### English

- Initial public release of **Win10 LTSC 2019 Install Kit**.
- Initial release of the Windows 10 Enterprise LTSC 2019 x64 step-by-step setup guide, driver checklist, one-click tuning and acceptance batch files, three A4 printable quick cards and a docs/encoding static checker; fixed stale references to an ordering document that does not exist.
- All source code, documentation, tests and scripts were sanitized and privacy-reviewed: no real accounts, keys, server addresses, personal paths or private data are included.
- See [docs/TESTING.md](docs/TESTING.md) for pre-release verification records.
