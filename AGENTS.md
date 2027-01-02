# AGENTS.md — 面向 AI 编程代理的仓库约定 / Repository Guide for AI Coding Agents

## 项目定位 / What this repository is

**Win10 LTSC 2019 装机与优化套件（Win10 LTSC 2019 Install Kit）** v1.0.5。Windows 10 Enterprise LTSC 2019 x64 通用装机与优化套件（覆盖 Legacy + MBR / UEFI + GPT 双路线与低端机适配）：分步文档、驱动清单、官方软件与开荒清单（含 Python / Git / Visual Studio Code / Node.js / Eclipse Temurin 编程工具链）、管理员批处理脚本与 A4 打印页。

Generic Windows 10 Enterprise LTSC 2019 x64 setup and tuning kit: step-by-step guides, driver checklist, official software & first-boot checklist, elevated batch scripts and A4 quick cards.

## 目录导航 / Repository map

- `README.md` — 中英双语总览、安装、快速开始、安全与验证（唯一权威入口）。
- `docs/ARCHITECTURE.md` — 架构、数据流与设计边界。
- `docs/必备软件与开荒清单.md` — 最新官方软件（含 Python / Git / Visual Studio Code / Node.js / Eclipse Temurin 编程工具链）、官方入口、防流氓软件铁律与开荒流程（中文操作文档）。
- `docs/特殊机型适配.md` — 白牌公模 N5105 / 单盘多分区保留数据 / 无有线网口 / 无 TPM 与 Secure Boot 关闭的专项适配（中文操作文档）。
- `docs/TESTING.md` — 测试矩阵与发布前实际验证记录。
- `docs/FAQ.md` — 常见问题与排障。
- `CHANGELOG.md` / `CONTRIBUTING.md` / `SECURITY.md` — 变更、贡献与安全约定。
- 其余源码、脚本与配置按项目实际结构保留；README 的「目录结构 / Repository Layout」有完整说明。

## 必须遵守 / Hard rules

1. **禁止泄露敏感信息**：不写入真实密码、私钥、令牌、公网主机地址、个人用户名路径、个人会话日志或私有数据。
2. **双语同步**：`README.md` 与 `CHANGELOG.md` 的中英文内容必须对应；`docs/ARCHITECTURE.md`、`docs/FAQ.md` 中英并列；`docs/装系统分步清单.md`、`docs/驱动下载清单.md`、`docs/必备软件与开荒清单.md`、`docs/特殊机型适配.md` 与 `print/` 按设计为中文操作文档，改动步骤或安全说明时需与 README 保持一致。
3. **先读再改**：修改前先看 `docs/ARCHITECTURE.md` 与 `docs/TESTING.md`；不要破坏已声明的兼容性。
4. **测试与验证**：改动后运行 [docs/TESTING.md](docs/TESTING.md) 中对应的命令；批处理保持 GBK/GB18030 + CRLF + `chcp 936`，不要用 UTF-8 保存；其中调用的 Windows PowerShell 命令保持 Windows PowerShell 5.1 兼容。
5. **不改变安全边界**：不要移除执行前确认、逐项错误检查、回滚说明与脱敏占位等保护能力；软件清单只允许官网域名（由 `tests/check_kit.py` 白名单校验），不得加入安装包托管、网盘分流、破解版 / 精简版 / 绿色修改版 / 激活工具或带捆绑推广的推荐位。
6. **README 模板**：保持顶部 180×180 图标、6 枚同色序徽章、`## 简体中文` / `## English` 双段与 16 个三级标题顺序不变；README 图片使用 jsDelivr 绝对地址。

## 常用命令 / Common commands

```bash
python tests/check_kit.py
```

## 提交前检查 / Before committing

- `git diff --check` 无空白错误 / no whitespace errors
- 无敏感信息扫描命中 / no secret-scan hits
- 相关测试 / 校验通过且结果写入 PR 说明 / relevant checks pass and are recorded in the PR
