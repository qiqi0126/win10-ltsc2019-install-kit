# 测试与验证 / Testing & Verification — Win10 LTSC 2019 Install Kit

## 简体中文

发布前校验（详见 [docs/TESTING.md](docs/TESTING.md)）：

| 检查 | 结果 |
| --- | --- |
| Python 校验脚本 `tests/check_kit.py`（文件完整、文档 UTF-8、批处理 GBK / GB18030 可解码） | ✅ 通过 |
| 文档交叉引用修正（移除对不存在的旧文档的引用） | ✅ 已修正为 README 与本清单 / 驱动清单 |
| 敏感信息扫描 | ✅ 0 命中 |
| 实际重装系统 / 运行批处理 | ⏸ 发布前不在真机重装或执行修改系统的批处理；请在虚拟机 / 测试机验证 |

### 测试边界

发布前与 CI 仅执行静态校验：必需文件、Markdown UTF-8 解码、`.bat` GBK / GB18030 解码、交叉引用与隐私扫描。未在真机重装系统，也未运行修改系统设置的批处理。

### 复现命令

```bash
python tests/check_kit.py
```

## English

Pre-release checks (see [docs/TESTING.md](docs/TESTING.md)):

| Check | Result |
| --- | --- |
| Python checker `tests/check_kit.py` (required files, UTF-8 docs, GBK/GB18030 batch decoding) | ✅ Passed |
| Cross-reference fix (removed stale reference to a non-existent ordering document) | ✅ Now points to README plus this guide / driver checklist |
| Sensitive-data scan | ✅ 0 hits |
| Actually reinstalling Windows / running the batch files | ⏸ Not performed on a real host during publication; validate in a VM or lab machine |

### Test boundary

Pre-release and CI checks are static only: required files, UTF-8 Markdown decoding, GBK / GB18030 batch decoding, cross-references and privacy scan. No real reinstall or system-modifying batch run was performed.

### Reproduce

```bash
python tests/check_kit.py
```
