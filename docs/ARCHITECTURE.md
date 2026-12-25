# 架构总览 / Architecture Overview — Win10 LTSC 2019 Install Kit

## 简体中文

### 仓库分层

| 目录 | 内容 | 是否直接修改系统 |
| --- | --- | --- |
| `docs/` | 主流程文档与驱动核对清单 | 否 |
| `scripts/` | `一键优化.bat`、`装完验收.bat`（GBK，管理员运行） | 是（需人工触发并确认） |
| `print/` | A4 速查卡、故障对照表、软件清单建议 | 否 |
| `tests/` | `check_kit.py`：编码、文件完整性与交叉引用校验 | 否 |

### 文档与脚本设计

- 文档按“准备 → 安装 → 驱动 → 优化 → 验收”顺序组织，`README` 与 `print/` 均引用主清单，避免重复定义步骤。
- 两个批处理通过 `chcp 936` 固定中文代码页；仓库 `.gitattributes` 保持 `*.bat` 为 CRLF。
- `一键优化.bat` 包含 `.NET 3.5` 启用提示、休眠关闭、虚拟内存查询/设置、搜索索引 / 遥测 / OneDrive 自启处理与高性能电源计划切换。
- `装完验收.bat` 只读取系统信息并写入同目录文本报告，不做修改。

### 边界

不包含任何安装镜像、驱动二进制、激活工具或机器专属配置；Windows / 驱动 / BIOS 菜单以实际设备为准。

## English

### Repository layers

| Directory | Contents | Modifies the system directly? |
| --- | --- | --- |
| `docs/` | Main walkthrough and driver checklist | No |
| `scripts/` | `一键优化.bat`, `装完验收.bat` (GBK, elevated) | Yes (manual trigger and review required) |
| `print/` | A4 quick card, troubleshooting table, software suggestions | No |
| `tests/` | `check_kit.py`: encoding, required-file and cross-reference checks | No |

### Guide & script design

- Guides follow “prepare → install → drivers → tune → accept”; `README` and `print/` reference the main guide to avoid conflicting steps.
- Batch files pin the Chinese code page with `chcp 936`; `.gitattributes` keeps `*.bat` at CRLF.
- `一键优化.bat` includes a `.NET 3.5` prompt, hibernation off, page-file query/settings, search indexing / telemetry / OneDrive startup handling and high-performance power plan selection.
- `装完验收.bat` only reads system information and writes a text report beside itself; it makes no changes.

### Boundaries

No installer images, driver binaries, activation tools or machine-specific settings are included; follow your actual firmware and device menus.
