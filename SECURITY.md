# Security Policy · 安全策略

## 支持范围 / Supported versions

| 版本 / Version | 支持 / Supported |
| --- | --- |
| 1.0.0（最新 / latest） | ✅ |
| 更早版本 / Older versions | ❌ |

## 安全模型 / Security model

本套件只包含纯文本 Markdown 文档、GBK 编码批处理和打印页，不携带 ISO、驱动、激活工具或任何真实机器信息；所有步骤使用通用示例与官方来源建议。批处理需以管理员身份运行并会修改休眠、虚拟内存、服务/计划任务自启与电源计划等设置，首次使用前应先阅读内容并备份数据。

The kit contains plain-text Markdown guides, GBK-encoded batch files and printable pages only — no ISO, drivers, activation tools or real machine data. All steps use generic examples and official-source recommendations. The batch files run elevated and change hibernation, page file, service/scheduled-task startup and power plan settings; read them and back up data before first use.

## 报告漏洞 / Reporting a vulnerability

请使用 GitHub 的私密漏洞报告渠道（Security → Report a vulnerability），不要为安全问题开公开 Issue，也不要在 Issue 中粘贴真实凭据、主机地址、个人路径或私有数据。

Please use GitHub private vulnerability reporting (Security → Report a vulnerability). Do not open a public issue for security problems and never paste real credentials, host addresses, personal paths or private data into an issue.

请尽量包含：受影响版本、复现步骤、影响范围、最小化脱敏后的证据，以及你希望的修复方向。

Include the affected version, reproduction steps, impact, minimized redacted evidence and any suggested fix.

## 不在范围内的内容 / Out of scope

- 需要已失陷的本机、管理员权限或恶意第三方组件才能触发的场景 / Scenarios that require an already-compromised machine, admin access or malicious third-party components
- 社会工程、物理访问或第三方软件自身漏洞 / Social engineering, physical access or vulnerabilities in third-party software
- 未按 README 提示配置或未备份导致的误操作 / Misuse caused by ignoring README guidance or skipping backups
