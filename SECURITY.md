# Security Policy · 安全策略

## 支持范围 / Supported versions

| 版本 / Version | 支持 / Supported |
| --- | --- |
| 1.0.6（最新 / latest） | ✅ |
| 1.0.5 | ❌ |
| 1.0.4 | ❌ |
| 1.0.3 | ❌ |
| 1.0.2 | ❌ |
| 1.0.1 | ❌ |
| 1.0.0 | ❌ |
| 更早版本 / Older versions | ❌ |

## 安全模型 / Security model

本套件只包含纯文本 Markdown 文档、GBK 编码批处理、打印页、Python 静态校验脚本与图标，不携带 ISO、驱动、软件安装包、激活工具或任何真实机器信息；所有步骤使用通用示例与官方来源建议。`docs/必备软件与开荒清单.md` 只提供官方入口链接（含 Python、Git for Windows、Visual Studio Code、Node.js、Eclipse Temurin JDK 的官网），不托管安装包，不推荐破解版 / 精简版 / 绿色修改版 / 激活工具；第三方官网或安装器可能自带推广位或附赠勾选，需核对数字签名、自定义安装并取消全部附赠，`驱动总裁` 仅作缺驱动时的应急工具且只装本体。`一键优化.bat` 需管理员运行，会先检查 `.NET 3.5`、列出将修改的项目并等待确认，随后修改休眠、虚拟内存、服务/计划任务自启与电源计划等设置；`装完验收.bat` 仅读取系统信息并写入同目录报告。`docs/特殊机型适配.md` 仅提供脱敏机型画像与通用操作建议，不含真实主机名、序列号、IP、MAC 或账号信息。首次使用前应先阅读内容并备份数据。

The kit contains plain-text Markdown guides, GBK-encoded batch files, printable pages, a Python static checker and an icon only — no ISO, drivers, software installers, activation tools or real machine data. All steps use generic examples and official-source recommendations. `docs/必备软件与开荒清单.md` links to official sites only (including official sites for Python, Git for Windows, Visual Studio Code, Node.js and Eclipse Temurin JDK) and hosts no installers; it recommends no cracked, lite, modified or activation tools. Official pages or installers may include promotions or pre-checked extras — verify digital signatures, use custom install and clear every bundled option; `驱动总裁` (DrvCeo) is emergency-only and only its main program should be installed. `一键优化.bat` runs elevated, checks `.NET 3.5`, lists the planned changes and waits for confirmation before changing hibernation, page file, service/scheduled-task startup and power plan settings; `装完验收.bat` only reads system information and writes a report beside itself. `docs/特殊机型适配.md` provides only a sanitized machine profile and generic guidance — no real hostnames, serial numbers, IPs, MACs or accounts. Read them and back up data before first use.

## 报告漏洞 / Reporting a vulnerability

请使用 GitHub 的私密漏洞报告渠道（Security → Report a vulnerability），不要为安全问题开公开 Issue，也不要在 Issue 中粘贴真实凭据、主机地址、个人路径或私有数据。

Please use GitHub private vulnerability reporting (Security → Report a vulnerability). Do not open a public issue for security problems and never paste real credentials, host addresses, personal paths or private data into an issue.

请尽量包含：受影响版本、复现步骤、影响范围、最小化脱敏后的证据，以及你希望的修复方向。

Include the affected version, reproduction steps, impact, minimized redacted evidence and any suggested fix.

## 不在范围内的内容 / Out of scope

- 需要已失陷的本机、管理员权限或恶意第三方组件才能触发的场景 / Scenarios that require an already-compromised machine, admin access or malicious third-party components
- 社会工程、物理访问或第三方软件自身漏洞 / Social engineering, physical access or vulnerabilities in third-party software
- 未按 README 提示配置或未备份导致的误操作 / Misuse caused by ignoring README guidance or skipping backups
