# 常见问题 / FAQ — Win10 LTSC 2019 Install Kit

## 简体中文

### Q：批处理打开后中文是乱码还能运行吗？

不能，说明文件编码被改成 UTF-8 或 ANSI 不匹配。请重新下载原始文件，或用支持 GBK 的编辑器另存为 GBK / GB18030（中文 Windows 的「ANSI」即代码页 936，等同 GBK；非中文系统不要依赖 ANSI），并保留脚本开头的 `chcp 936`。

### Q：一键优化提示未启用 .NET 3.5，怎么办？

LTSC 2019 默认未启用 .NET 3.5。脚本会检查注册表中的启用状态；若未启用，会提示你按 `docs/驱动下载清单.md` 第 6 节用 DISM + 离线源启用，并询问是否继续执行其余优化（输入 N 或直接回车退出）。脚本不会联网下载或自动修复 .NET 源。

### Q：`装完验收.bat` 的报告在哪里？为什么不是乱码？

报告写在脚本同目录的 `验收报告.txt`（通常位于 `scripts\` 下），统一以 ANSI/GBK（代码页 936）写入，用记事本即可正常打开。报告包含 CPU / 内存摘要、`firmware_type`（UEFI 或传统 BIOS）、磁盘分区样式（GPT 或 MBR）与原有各项系统检查，便于核对安装路线。以管理员身份运行可读取全部硬件与系统信息；即使脚本未提权也可运行，但个别硬件项可能显示为读取失败。若该目录不可写，脚本会直接提示并退出。

### Q：能适配所有机型吗？老机 Legacy 和新机 UEFI 都能装吗？

可以按机型选择两条互不混用的路线：`Legacy + MBR`（老机 / 只支持 CSM / 系统盘 ≤2TB，兼容优先）和 `UEFI + GPT`（新机 / 纯 UEFI / 系统盘 >2TB）。U 盘制作参数、BIOS 设置、Boot Menu 启动项、目标盘分区表必须与路线一一对应，详见 `docs/装系统分步清单.md` 开头的路线表和 `print/` 打印速查卡。本套件面向 Intel / AMD 的 x86-64 设备：极少数只支持 32 位 UEFI 的早期平板 / 上网本以及 ARM64 设备无法启动本套件的 x64 镜像，这不是套件能通过改参数解决的。

### Q：低端机 / 老机器（2GB 或 4GB 内存、机械硬盘）能用吗？

Windows 10 LTSC 2019 x64 最低要求 2GB 内存：2GB 能完成安装但会比较卡，建议优先加到 4GB 及以上；4GB 内存 + 机械硬盘可轻办公，按 `一键优化.bat` 的公式设置虚拟内存，减少常驻自启，关闭透明效果并在性能选项选「调整为最佳性能」。条件允许优先把系统盘换成 SSD；机械硬盘系统盘保持至少 15% 空闲并定期整理。低端机/老机器详细建议见 `docs/装系统分步清单.md` 末尾「低端机 / 老机器适配建议」与 `docs/必备软件与开荒清单.md` 2.10 节。需要说明：能装、能正常使用不等于绝对流畅，不能用软件优化替代硬件瓶颈。

### Q：白牌公模 N5105 笔记本（无 TPM、Secure Boot 关闭、无有线网口、单盘 C/D/E 三分区）能用吗？

硬件本体属于“有条件适配”：N5105 是 x64、UEFI + GPT，系统可见约 11.75GB 内存和 SATA SSD 都满足 LTSC 2019 的安装门槛；无 TPM、Secure Boot 关闭不影响 LTSC 2019。但必须做针对性处理：① **单盘 C/D/E 不能按主清单默认的“删除所有分区 → 整盘新建”执行**，要按 `docs/特殊机型适配.md` 的保留数据模式，只格式化原系统分区（一般是 C），不动 EFI / MSR / 恢复分区 / D / E；② 无有线网口，提前把 Intel Wireless-AC 9461 等无线网卡的官方 Windows 10 64-bit 驱动离线存到 U 盘（例如 `DRIVER\wifi\`），否则进桌面没网；③ LTSC 2019（1809）是较旧的系统基线，Intel 官方新版核显驱动支持列表不包含 1809，Jasper Lake 的核显 / 音频 / 芯片组驱动可能不全；日常使用建议改用 Windows 10 LTSC 2021（21H2）或 Win10 22H2，坚持 LTSC 2019 需备齐官方离线驱动并接受风险。原 Win11 激活不等于 LTSC 2019 激活，请准备合法 LTSC 授权。详见 `docs/特殊机型适配.md`。

### Q：安装后缺少驱动怎么办？

按 `docs/驱动下载清单.md` 的官方来源和顺序安装芯片组（Intel / AMD，按实际平台）、显卡、网卡、声卡等驱动；运行库只从微软官方按需安装，不要使用捆绑的第三方驱动包。

### Q：必备软件怎么选？会不会带流氓软件？开荒要做什么？

按 `docs/必备软件与开荒清单.md` 操作：它只给官网入口、不托管安装包，版本核验于 2027-01-02，包含豆包、微信、微信输入法、Chrome、Microsoft Edge（可选）、7-Zip、LibreOffice、SumatraPDF、VLC、腾讯会议、HiBit Uninstaller、Everything、图吧工具箱、驱动总裁、Rufus、Notepad++、qBittorrent、微软官方 VC++ / DirectX 运行库，以及编程工具链 Python 3.15.3、Git for Windows 2.56.1(2)、Visual Studio Code 1.151.1、Node.js 26.15.1 LTS、Eclipse Temurin JDK 25 LTS 25.0.5.1+2 等；不收破解版、精简版、绿色修改版或激活工具。安装时先核对数字签名，选「自定义」并取消全部附赠，发现强制捆绑立即退出；驱动总裁只在缺驱动时应急且只装本体，图吧工具箱只认 `tbtool.cn` 且只作硬件验机。开荒顺序：确认系统与激活 → 创建初始还原点 → Windows Update → 隐私 / 基础设置 → `.NET 3.5` → 驱动与运行库 → 一键优化与验收 → 安装官方软件（含编程工具）→ 清理启动项与 Defender 复查 → 建「开荒完成」还原点并备份。

### Q：Python、Git、VS Code 等编程工具怎么装、怎么检查？

按 `docs/必备软件与开荒清单.md` 1.5 节与 2.11 节操作：Python 从 `python.org` 下载 64-bit 安装器并勾选 `Add python.exe to PATH`；Visual Studio Code 从 `code.visualstudio.com` 下载 User Installer 并勾选 Add to PATH；Git for Windows 从 `git-scm.com` 下载 x64 Setup，PATH 选命令行与第三方软件；Node.js 从 `nodejs.org` 下载 LTS 的 `.msi`（不勾选自动安装额外工具）；Java 从 `adoptium.net` 下载 Eclipse Temurin JDK 25 LTS 的 Windows x64 `.msi`。装完**新开** PowerShell 依次验证 `python --version`、`git --version`、`code --version`、`node -v`、`npm -v`、`java -version`、`javac -version`（未装的跳过）；提示找不到命令时先重开终端，再检查 PATH，不要用第三方「一键修复工具」。LTSC 2019（1809）如遇最新版提示系统不支持，改用官网仍提供的兼容稳定版或升级系统，不要从第三方下载旧安装包。

### Q：Windows 10 LTSC 2019 没有 Microsoft Store，正常吗？

正常。LTSC 2019 默认不带 Microsoft Store 和相机、Cortana 等消费类 UWP 应用，这是 LTSC 的精简设计；不需要也不要用来源不明的「恢复商店脚本」。本套件列出的软件都提供官网安装包，直接按 `docs/必备软件与开荒清单.md` 从官网下载即可。

### Q：`一键优化.bat` 可以重复运行吗？关闭 Windows Search 等有什么影响？

可以重复运行，但每次都会按当前物理内存重新计算并覆盖虚拟内存、电源计划（若机型支持则切到高性能）、Windows Search / DiagTrack 服务与 OneDrive 自启等设置；如果你后来手动改过这些项目，再次运行会再次覆盖。`装完验收.bat` 只读取信息，可多次运行。影响：关闭休眠会同时失去休眠与快速启动；关闭 Windows Search 后开始菜单仍可点击启动程序，但开始菜单 / 文件资源管理器的搜索与内容索引会受限或变慢；关闭 OneDrive 自启不等于卸载；若成功切换到高性能电源计划，笔记本耗电会增加。

### Q：能用于 Windows 11 吗？

不建议。本套件面向 Windows 10 Enterprise LTSC 2019 x64 的组件与批处理命令编写，Windows 11 的界面、服务名和默认配置可能不同。

### Q：`一键优化.bat` 改了哪些设置？怎么恢复？

它会关闭休眠、按物理内存调整虚拟内存、调整索引/诊断服务与 OneDrive 启动项、在机型支持时切换高性能电源计划（没有该计划时保持当前计划并提示，不计警告），并关闭快速启动。其中虚拟内存按「初始 = 物理内存/2（限制 2048–8192 MB），最大 = 物理内存×1.5（限制 4096–16384 MB）」计算，重启后生效。需要恢复默认时，以管理员身份逐条执行（仅执行你需要的项）：

```cmd
powercfg -h on
wmic computersystem set AutomaticManagedPagefile=True
sc config WSearch start= delayed-auto
net start WSearch
sc config DiagTrack start= auto
net start DiagTrack
powercfg -setactive SCHEME_BALANCED
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power" /v HiberbootEnabled /t REG_DWORD /d 1 /f
```

另外在「任务计划程序」中重新启用被禁用的任务。OneDrive 若启动项已被删除，打开 OneDrive 设置 → 找到「在我登录 Windows 时自动启动 OneDrive」并勾选（或在任务管理器 → 启动中启用）。脚本没有备份注册表；恢复前可先创建系统还原点。

## English

### Q: Chinese looks garbled when opening the batch file.

Do not run it in that state — the encoding was changed away from GBK. Re-download the original file or re-save it as GBK / GB18030 in a GBK-aware editor (on Chinese Windows, “ANSI” is code page 936 and equals GBK; on non-Chinese systems do not rely on ANSI), keeping `chcp 936` at the top.

### Q: One-click tuning says .NET 3.5 is not enabled. What now?

LTSC 2019 does not enable .NET 3.5 by default. The script checks the registry for its enabled state; if missing, it tells you to enable it with DISM and an offline source (see `docs/驱动下载清单.md` §6) and asks whether to continue with the remaining tuning (answer N or press Enter to stop). It does not download or repair .NET sources.

### Q: Where is the acceptance report, and why is it not garbled?

It is written beside the script as `验收报告.txt` (normally under `scripts\`), using ANSI/GBK (code page 936) so Notepad opens it cleanly. The report includes a CPU / RAM summary, `firmware_type` (UEFI or Legacy BIOS), disk partition style (GPT or MBR) and the existing system checks so you can verify the installation route. Run as administrator for full hardware details; without elevation it still runs but some items may show as unreadable. If the folder is not writable, the script reports this and exits.

### Q: Does it support all machines — both Legacy and UEFI?

Yes — choose one of two routes and do not mix them: `Legacy + MBR` (older machines / CSM-only / system disk ≤2TB, compatibility-first) or `UEFI + GPT` (new machines / UEFI-only / system disk >2TB). The USB creation options, BIOS settings, Boot Menu entry and target partition style must all match the chosen route; see the route table at the top of `docs/装系统分步清单.md` and the printable cards under `print/`. This kit targets Intel / AMD x86-64 machines: a very small number of early tablets / netbooks that only support 32-bit UEFI, as well as ARM64 devices, cannot boot this kit's x64 image — a hardware limitation, not a settings issue.

### Q: Can low-end / older machines (2GB or 4GB RAM, mechanical hard drive) run it?

Windows 10 LTSC 2019 x64 requires at least 2GB RAM: 2GB can install but will feel sluggish, so upgrading to 4GB or more is recommended first. A 4GB + HDD machine is usable for light office work: let `一键优化.bat` set the RAM-aware page file, reduce startup apps, turn off transparency and choose “Adjust for best performance”. Prefer an SSD for the system disk when possible; keep at least 15% free space on an HDD and defragment it periodically. See “低端机 / 老机器适配建议” at the end of `docs/装系统分步清单.md` and section 2.10 in `docs/必备软件与开荒清单.md`. Note: installable and usable does not mean fast; software tuning cannot replace hardware upgrades.

### Q: Can a white-label N5105 laptop (no TPM, Secure Boot off, Wi-Fi only, one SSD split into C/D/E) use this kit?

Conditionally yes: the N5105 is x64 with UEFI + GPT, about 11.75GB of visible RAM and a SATA SSD, so it meets the LTSC 2019 installation baseline; missing TPM and Secure Boot being off do not block LTSC 2019. Three targeted precautions are required: (1) **do not use the default “delete every partition → clean disk” flow** for a single disk split into C/D/E — use the data-preserving mode in `docs/特殊机型适配.md` and format only the old system partition (normally C), leaving EFI / MSR / Recovery / D / E untouched; (2) there is no Ethernet port, so prepare the official Windows 10 64-bit driver for the wireless adapter (e.g. Intel Wireless-AC 9461) offline on the USB drive (such as `DRIVER\wifi\`), otherwise there is no network after first boot; (3) LTSC 2019 (1809) is an older OS baseline: Intel's newer graphics driver support table does not list 1809, so Jasper Lake graphics / audio / chipset drivers may be incomplete. For daily use prefer Windows 10 LTSC 2021 (21H2) or Windows 10 22H2; if you stay on LTSC 2019, prepare official offline drivers and accept the risk. Existing Windows 11 activation does not activate LTSC 2019 — use a lawful LTSC license. See `docs/特殊机型适配.md`.

### Q: Drivers are missing after install.

Use the official sources and order in `docs/驱动下载清单.md` for chipset (Intel or AMD, whichever matches your platform), GPU, NIC and audio drivers; install runtimes only from Microsoft as needed, and avoid bundled third-party driver packs.

### Q: Which essential software should I install, will it contain bundleware, and what is the first-boot workflow?

Follow `docs/必备软件与开荒清单.md` (Chinese): it links to official sites only and hosts no installers; versions were verified on 2027-01-02, covering Doubao, WeChat, WeChat Input Method, Chrome, Microsoft Edge (optional), 7-Zip, LibreOffice, SumatraPDF, VLC, Tencent Meeting, HiBit Uninstaller, Everything, TuBa Toolbox, DrvCeo, Rufus, Notepad++, qBittorrent, Microsoft official VC++ / DirectX runtimes and a programming toolchain — Python 3.15.3, Git for Windows 2.56.1(2), Visual Studio Code 1.151.1, Node.js 26.15.1 LTS and Eclipse Temurin JDK 25 LTS 25.0.5.1+2 — with no cracked, lite, modified or activation tools. Verify digital signatures, choose custom install and clear every bundled option; exit immediately if forced bundling appears. DrvCeo is emergency-only and only its main program should be installed; TuBa Toolbox must come from `tbtool.cn` and is for hardware checking only. First-boot order: confirm OS and activation → create an initial restore point → Windows Update → privacy / basics → `.NET 3.5` → drivers and runtimes → one-click tuning and acceptance → official software (including programming tools) → startup cleanup and Defender review → create a completion restore point and back up.

### Q: How do I install and verify Python, Git, VS Code and other programming tools?

Follow sections 1.5 and 2.11 of `docs/必备软件与开荒清单.md`: download Python 3.15.3 from `python.org` and tick `Add python.exe to PATH`; download Visual Studio Code from `code.visualstudio.com` (User Installer x64, tick Add to PATH); install Git for Windows from `git-scm.com` (x64 Setup, choose “Git from the command line and also from 3rd-party software”); optionally install Node.js 26.15.1 LTS from `nodejs.org` (`.msi`, do not tick automatic extra tools) and Eclipse Temurin JDK 25 LTS 25.0.5.1+2 from `adoptium.net` (Windows x64 `.msi`). Open a **new** PowerShell window and verify `python --version`, `git --version`, `code --version`, `node -v`, `npm -v`, `java -version` and `javac -version` (skip tools you did not install). If a command is not found, reopen the terminal first and then check PATH — avoid third-party “one-click fixer” tools. If a latest release refuses to run on LTSC 2019 (1809), use an official archived compatible build or upgrade Windows; never download old installers from third-party sites.

### Q: Windows 10 LTSC 2019 has no Microsoft Store — is that normal?

Yes. LTSC 2019 does not include Microsoft Store or consumer UWP apps such as Camera and Cortana; this is by design. There is no need to use unknown “restore Store” scripts. Every app in this kit has an official installer — download it from the official site as described in `docs/必备软件与开荒清单.md`.

### Q: Can `一键优化.bat` be run more than once? What are the side effects?

Yes, it can be re-run, but each run recalculates and overwrites the page file, power plan (switches to High Performance when available), Windows Search / DiagTrack service settings and OneDrive startup entry based on the current RAM; any manual changes you made later will be overwritten. `装完验收.bat` is read-only and can be run repeatedly. Side effects: disabling hibernation also disables Fast Startup; disabling Windows Search still lets you click apps in Start, but Start / File Explorer search and content indexing will be limited or slower; disabling OneDrive startup does not uninstall OneDrive; when the High Performance plan is applied successfully, laptop power use increases.

### Q: Can I use it on Windows 11?

Not recommended. The kit targets Windows 10 Enterprise LTSC 2019 x64 components and batch commands; Windows 11 UI, service names and defaults may differ.

### Q: What does `一键优化.bat` change, and how do I roll back?

It disables hibernation, sets a RAM-aware page file, adjusts indexing/telemetry services and the OneDrive startup entry, selects the High Performance power plan when the machine provides it (otherwise keeps the current plan with a notice, not a warning), and turns off Fast Startup. The page file is calculated as initial = RAM/2 (clamped to 2048–8192 MB), maximum = RAM×1.5 (clamped to 4096–16384 MB), and takes effect after reboot. To restore defaults, run these in an elevated prompt (only the items you need):

```cmd
powercfg -h on
wmic computersystem set AutomaticManagedPagefile=True
sc config WSearch start= delayed-auto
net start WSearch
sc config DiagTrack start= auto
net start DiagTrack
powercfg -setactive SCHEME_BALANCED
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power" /v HiberbootEnabled /t REG_DWORD /d 1 /f
```

Then re-enable disabled tasks in Task Scheduler. If the OneDrive startup entry was deleted, open OneDrive settings and check “Start OneDrive automatically when I sign in to Windows” (or enable it under Task Manager → Startup). The script does not back up the registry; create a restore point first if you want a safety net.
