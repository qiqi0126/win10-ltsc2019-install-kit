#!/usr/bin/env python3
"""Static checks for the Windows 10 LTSC 2019 install kit (no batch execution)."""
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REQUIRED = [
    "README.md",
    "LICENSE",
    "SECURITY.md",
    "CONTRIBUTING.md",
    "CHANGELOG.md",
    "AGENTS.md",
    "assets/icon.png",
    "docs/装系统分步清单.md",
    "docs/驱动下载清单.md",
    "docs/ARCHITECTURE.md",
    "docs/TESTING.md",
    "docs/FAQ.md",
    "print/打印页1-装机速查卡.md",
    "print/打印页2-故障对照表.md",
    "print/打印页3-软件清单.md",
    "scripts/一键优化.bat",
    "scripts/装完验收.bat",
]

def main():
    for rel in REQUIRED:
        p = ROOT / rel
        assert p.is_file() and p.stat().st_size > 0, f"missing or empty: {rel}"
    for p in list((ROOT / "docs").glob("*.md")) + list((ROOT / "print").glob("*.md")) + [ROOT / "README.md"]:
        text = p.read_text(encoding="utf-8")
        assert "执行顺序说明" not in text, f"stale reference in {p.name}"
    for rel in ("scripts/一键优化.bat", "scripts/装完验收.bat"):
        raw = (ROOT / rel).read_bytes()
        text = raw.decode("gb18030")
        assert "chcp 936" in text, f"missing codepage in {rel}"
        assert len(text) > 200
    main_guide = (ROOT / "docs/装系统分步清单.md").read_text(encoding="utf-8")
    assert "驱动下载清单" in main_guide and "一键优化" in main_guide
    print("win10-ltsc2019-install-kit checks: OK")

if __name__ == "__main__":
    main()
