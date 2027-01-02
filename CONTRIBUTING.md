# Contributing · 贡献指南

感谢你愿意改进 **Win10 LTSC 2019 装机与优化套件（Win10 LTSC 2019 Install Kit）**。 / Thank you for improving **Win10 LTSC 2019 Install Kit**.

## 中文

1. 提交前请先阅读 [AGENTS.md](AGENTS.md) 与 [SECURITY.md](SECURITY.md)，并搜索现有 Issue，避免重复。
2. 每个 Pull Request 只解决一个明确问题，说明动机、改动范围、验证方式与兼容性影响。
3. **双语文档同步更新**：README、CHANGELOG 与双语 FAQ / 架构文档的中英文内容保持对应；`docs/装系统分步清单.md`、`docs/驱动下载清单.md`、`docs/必备软件与开荒清单.md` 与 `print/` 为中文操作文档，改动时需与 README 的步骤和安全说明一致。
4. 不得提交真实密码、私钥、令牌、公网主机地址、个人用户名路径、会话日志或私有数据；示例统一使用 `203.0.113.10`、`example.com`、`change-me` 等占位值。
5. 行为变更请补充或更新测试，并在 PR 中附上实际运行的命令与结果；`.bat` 文件必须保存为 GBK/GB18030 + CRLF 并保留 `chcp 936`，其中调用的 PowerShell 命令保持 Windows PowerShell 5.1 兼容。
6. 软件与开荒清单的新增 / 修改只能链接到官网，并在 PR 中附版本核验日期与官方页面依据；不得加入安装包直链、网盘分享、第三方下载站、破解 / 激活工具或可能捆绑流氓软件的内容；只收录可核实为官方发布的软件，并保留防流氓软件与取消附赠勾选说明。
7. 提交信息使用简洁的英文祈使句（如 `fix: ...`、`docs: ...`、`feat: ...`），一次提交只做一件事。

## English

1. Read [AGENTS.md](AGENTS.md) and [SECURITY.md](SECURITY.md) first and search existing issues before opening a new one.
2. Keep each Pull Request focused on one problem and describe motivation, scope, verification and compatibility impact.
3. **Keep bilingual docs in sync**: README, CHANGELOG and the bilingual FAQ / architecture docs must match across languages; `docs/装系统分步清单.md`, `docs/驱动下载清单.md`, `docs/必备软件与开荒清单.md` and `print/` are Chinese operational guides by design and must stay consistent with README steps and safety notes.
4. Never commit real passwords, private keys, tokens, public host addresses, personal home-directory paths, session logs or private data. Use placeholders such as `203.0.113.10`, `example.com` and `change-me`.
5. Add or update tests for behavior changes and include the commands and results you actually ran. `.bat` files must stay GBK/GB18030 + CRLF with `chcp 936`; PowerShell commands inside them must stay compatible with Windows PowerShell 5.1.
6. Additions or edits to the software / first-boot checklist may link to official sites only; include the verification date and official page evidence in the PR. Do not add installer direct links, mirror links, third-party download sites, cracked / activation tools or anything that may bundle unwanted software; keep the anti-bundleware and custom-install guidance.
7. Use concise imperative commit messages (`fix: ...`, `docs: ...`, `feat: ...`) and keep one logical change per commit.

## 开发与测试 / Development & Testing

See the README section “开发与测试 / Development & Testing” and [docs/TESTING.md](docs/TESTING.md) for the exact commands used by this repository.
