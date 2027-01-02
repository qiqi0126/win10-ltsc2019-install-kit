#!/usr/bin/env python3
"""Static checks for the Windows 10 LTSC 2019 install kit (no batch execution)."""
from __future__ import annotations

import re
import sys
import urllib.parse
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

REQUIRED = [
    "README.md",
    "LICENSE",
    "SECURITY.md",
    "CONTRIBUTING.md",
    "CHANGELOG.md",
    "AGENTS.md",
    ".editorconfig",
    ".gitattributes",
    ".github/workflows/ci.yml",
    "assets/icon.png",
    "docs/装系统分步清单.md",
    "docs/特殊机型适配.md",
    "docs/驱动下载清单.md",
    "docs/必备软件与开荒清单.md",
    "docs/ARCHITECTURE.md",
    "docs/TESTING.md",
    "docs/FAQ.md",
    "print/打印页1-装机速查卡.md",
    "print/打印页2-故障对照表.md",
    "print/打印页3-软件清单.md",
    "scripts/一键优化.bat",
    "scripts/装完验收.bat",
    "tests/check_kit.py",
]

MARKDOWN_GLOBS = [
    "README.md",
    "CHANGELOG.md",
    "AGENTS.md",
    "CONTRIBUTING.md",
    "SECURITY.md",
    "docs/*.md",
    "print/*.md",
]

BATCHES = ("scripts/一键优化.bat", "scripts/装完验收.bat")

SECRET_PATTERNS = [
    re.compile(r"AKIA[0-9A-Z]{16}"),
    re.compile(r"gh[pousr]_[A-Za-z0-9]{30,}"),
    re.compile(r"-----BEGIN [A-Z ]*PRIVATE KEY-----"),
    re.compile(r"github_pat_[A-Za-z0-9_]{30,}"),
]

# Software / first-boot checklist and print page 3 may only link to official
# vendor sites. Keep this list in sync with docs/必备软件与开荒清单.md.
OFFICIAL_SOFTWARE_DOMAINS = (
    "doubao.com",
    "weixin.qq.com",
    "tencent.com",
    "google.com",
    "microsoft.com",
    "7-zip.org",
    "libreoffice.org",
    "documentfoundation.org",
    "sumatrapdfreader.org",
    "videolan.org",
    "hibitsoft.ir",
    "voidtools.com",
    "tbtool.cn",
    "sysceo.com",
    "rufus.ie",
    "notepad-plus-plus.org",
    "qbittorrent.org",
    "python.org",
    "git-scm.com",
    "code.visualstudio.com",
    "nodejs.org",
    "adoptium.net",
)

PRINT3_REQUIRED_DOMAINS = (
    "doubao.com",
    "windows.weixin.qq.com",
    "z.weixin.qq.com",
    "google.com",
    "7-zip.org",
    "libreoffice.org",
    "sumatrapdfreader.org",
    "videolan.org",
    "meeting.tencent.com",
    "hibitsoft.ir",
    "voidtools.com",
    "tbtool.cn",
    "sysceo.com",
    "rufus.ie",
    "notepad-plus-plus.org",
    "qbittorrent.org",
    "python.org",
    "git-scm.com",
    "code.visualstudio.com",
    "nodejs.org",
    "adoptium.net",
)


def fail(msg: str) -> None:
    raise AssertionError(msg)


def markdown_files() -> list[Path]:
    files: list[Path] = []
    for pattern in MARKDOWN_GLOBS:
        files.extend(sorted(ROOT.glob(pattern)))
    seen: set[Path] = set()
    unique: list[Path] = []
    for p in files:
        if p not in seen:
            seen.add(p)
            unique.append(p)
    return unique


def strip_fenced_code(text: str) -> list[str]:
    lines: list[str] = []
    in_fence = False
    for line in text.splitlines():
        if line.lstrip().startswith("```"):
            in_fence = not in_fence
            continue
        if not in_fence:
            lines.append(line)
    return lines


def check_required() -> None:
    for rel in REQUIRED:
        p = ROOT / rel
        if not (p.is_file() and p.stat().st_size > 0):
            fail(f"missing or empty: {rel}")


def check_markdown() -> dict[str, str]:
    texts: dict[str, str] = {}
    link_re = re.compile(r"!?\[[^\]]*\]\(([^)\s]+)(?:\s+\"[^\"]*\")?\)")
    for p in markdown_files():
        rel = p.relative_to(ROOT).as_posix()
        try:
            text = p.read_text(encoding="utf-8")
        except UnicodeDecodeError as exc:
            fail(f"{rel}: not valid UTF-8 ({exc})")
        if "\ufffd" in text:
            fail(f"{rel}: contains replacement character")
        texts[rel] = text
        for lineno, line in enumerate(strip_fenced_code(text), 1):
            for match in link_re.finditer(line):
                target = match.group(1).strip()
                if target.startswith(("http://", "https://", "mailto:", "#")):
                    continue
                path_part = urllib.parse.unquote(target.split("#", 1)[0])
                if not path_part:
                    continue
                resolved = (p.parent / path_part).resolve()
                if not resolved.exists():
                    fail(f"{rel}:{lineno}: broken relative link: {target}")
    return texts


def check_software_links() -> None:
    """Restrict software / first-boot checklist links to official vendor sites."""
    software = (ROOT / "docs/必备软件与开荒清单.md").read_text(encoding="utf-8")
    print3 = (ROOT / "print/打印页3-软件清单.md").read_text(encoding="utf-8")
    url_re = re.compile(r"https?://[^\s\)\]`>\"']+")
    urls_seen = 0
    for name, text in (
        ("docs/必备软件与开荒清单.md", software),
        ("print/打印页3-软件清单.md", print3),
    ):
        for url in url_re.findall(text):
            urls_seen += 1
            parsed = urllib.parse.urlparse(url)
            host = (parsed.hostname or "").lower()
            if parsed.scheme != "https":
                fail(f"{name}: software link must use https: {url}")
            if not any(host == d or host.endswith("." + d) for d in OFFICIAL_SOFTWARE_DOMAINS):
                fail(f"{name}: non-official software link domain: {url}")
    if urls_seen == 0:
        fail("software checklist: expected at least one official external link")
    for domain in PRINT3_REQUIRED_DOMAINS:
        if domain not in print3:
            fail(f"print/打印页3-软件清单.md: missing official domain: {domain}")


def check_readme_structure(readme: str) -> None:
    if "## 简体中文" not in readme or "## English" not in readme:
        fail("README.md: missing 简体中文 / English section headings")
    if "version-v1.0.6-" not in readme:
        fail("README.md: version badge is not v1.0.6")
    cn, sep, en = readme.partition("## English")
    if not sep:
        fail("README.md: cannot split English section")
    cn_h3 = len(re.findall(r"^### ", cn, flags=re.M))
    en_h3 = len(re.findall(r"^### ", en, flags=re.M))
    if cn_h3 != 16 or en_h3 != 16:
        fail(f"README.md: expected 16+16 level-three headings, got {cn_h3}+{en_h3}")


def decode_batch(rel: str) -> str:
    raw = (ROOT / rel).read_bytes()
    if raw.startswith(b"\xef\xbb\xbf"):
        fail(f"{rel}: has UTF-8 BOM; must be GBK/GB18030 without BOM")
    if b"\r\n" not in raw:
        fail(f"{rel}: not CRLF")
    if raw.count(b"\n") != raw.count(b"\r\n") or raw.count(b"\r") != raw.count(b"\r\n"):
        fail(f"{rel}: mixed line endings; must be CRLF only")
    try:
        raw.decode("utf-8")
    except UnicodeDecodeError:
        pass
    else:
        fail(f"{rel}: decodes as UTF-8; must be GBK/GB18030 with Chinese text")
    try:
        text = raw.decode("gb18030")
    except UnicodeDecodeError as exc:
        fail(f"{rel}: not valid GBK/GB18030 ({exc})")
    if "chcp 936" not in text:
        fail(f"{rel}: missing chcp 936")
    if "fltmc" not in text:
        fail(f"{rel}: missing administrator check (fltmc)")
    return text


def check_optimizer(text: str) -> None:
    if re.search(r"(?m)^\s*echo\b[^\r\n]*->", text):
        fail("一键优化.bat: echo line contains an unescaped '->' redirection")
    required_tokens = [
        "$ErrorActionPreference='Stop'",
        "if ($m -le 0) { exit 1 }",
        "HKLM\\SOFTWARE\\Microsoft\\NET Framework Setup\\NDP\\v3.5",
        "NET35_OK",
        "set /p \"CONTINUE=",
        "TotalPhysicalMemory",
        "[math]::Min([math]::Max([int]($m/2),2048),8192)",
        "[math]::Min([math]::Max([int]($m*1.5),4096),16384)",
        "AutomaticManagedPagefile=False",
        "pagefileset where \"name='%SystemDrive%\\\\pagefile.sys'\"",
        "HiberbootEnabled",
        "set /a WARN+=1",
        "powercfg -h off",
        "已保持当前电源计划",
        "若机型支持",
    ]
    for token in required_tokens:
        if token not in text:
            fail(f"一键优化.bat: missing expected logic: {token}")


def check_acceptance(text: str) -> None:
    lowered = text.lower()
    if "wmic" in lowered:
        fail("装完验收.bat: must not use wmic (mixed encoding with chcp 936)")
    if re.search(r"(?m)^\s*echo\b[^\r\n]*->", text):
        fail("装完验收.bat: echo line contains an unescaped '->' redirection")
    required_tokens = [
        "验收报告.txt",
        "$env:REPORT",
        "Out-File -FilePath $env:REPORT -Append -Encoding Default",
        "Get-CimInstance",
        "Get-PnpDevice",
        "Win32_PageFileSetting",
        "Win32_PageFileUsage",
        "%SystemDrive%\\hiberfil.sys",
        "SoftwareLicensingProduct",
        "55c92734-d682-4d71-983e-d6ec3f16059f",
        "if errorlevel 1",
        "Win32_Processor",
        "TotalPhysicalMemory",
        "firmware_type",
        "PartitionStyle",
        "Get-Partition",
        "Get-Volume",
        "7.5",
    ]
    for token in required_tokens:
        if token not in text:
            fail(f"装完验收.bat: missing expected logic: {token}")


def check_docs(texts: dict[str, str]) -> None:
    main_guide = texts["docs/装系统分步清单.md"]
    special = texts["docs/特殊机型适配.md"]
    drivers = texts["docs/驱动下载清单.md"]
    software = texts["docs/必备软件与开荒清单.md"]
    faq = texts["docs/FAQ.md"]
    print1 = texts["print/打印页1-装机速查卡.md"]
    print2 = texts["print/打印页2-故障对照表.md"]
    print3 = texts["print/打印页3-软件清单.md"]
    readme = texts["README.md"]
    architecture = texts["docs/ARCHITECTURE.md"]

    all_docs = "\n".join(texts.values())

    for phrase in ("执行顺序说明", "可以放心用", "abbodi1406"):
        if phrase in all_docs:
            fail(f"stale or unsafe phrase found in Markdown: {phrase}")

    bad_bypass = re.compile(
        r"cd C:\\Windows\\System32\\oobe[^\n]{0,80}\n?[^\n]{0,80}oobe\\bypassnro"
    )
    for name, text in texts.items():
        if bad_bypass.search(text):
            fail(f"{name}: still contains invalid oobe\\bypassnro fallback path")

    for token in ("我没有 Internet 连接", "继续执行受限设置", "bypassnro.cmd", "Shift + Fn + F10"):
        if token not in main_guide:
            fail(f"docs/装系统分步清单.md: missing OOBE guidance: {token}")
    for token in ("Rufus", "MBR", "UEFI + GPT", "Legacy + MBR", "GPT", "NTFS", "WIN10", "sources\\sxs", "bootmgr", "EFI\\BOOT\\BOOTX64.EFI", "UEFI:NTFS", "UEFI Only", "Secure Boot", "EFI 系统分区", "MSR", "msinfo32", "convert gpt", "低端机 / 老机器适配建议", "32 位 UEFI", "ARM64", "BitLocker", "RST", "VMD", "加载驱动程序", "透明效果", "调整为最佳性能", "特殊机型适配.md", "保留数据", "格式化", "Intel Wireless-AC 9461", "无有线网口", "TPM"):
        if token not in main_guide:
            fail(f"docs/装系统分步清单.md: missing all-machine / low-end detail: {token}")
    for token in ("GPT", "convert mbr", "diskpart", "0x7B", "AHCI", "safeboot minimal"):
        if token not in main_guide:
            fail(f"docs/装系统分步清单.md: missing recovery guidance: {token}")
    if "无核显" not in main_guide:
        fail("docs/装系统分步清单.md: missing integrated-graphics caveat")
    if "149GB" in main_guide and "示例" not in main_guide:
        fail("docs/装系统分步清单.md: disk size must be clearly an example")
    for token in ("必备软件与开荒清单", "开荒", "还原点", "创建初始还原点", "Windows Update", "数字签名"):
        if token not in main_guide:
            fail(f"docs/装系统分步清单.md: missing first-boot / software guidance: {token}")

    for token in ("Intel", "AMD", "Microsoft Visual C++ 2015–2022 Redistributable", "DirectX End-User Runtime", "Windows Update 可选驱动", "老机 / 低端机", "RST", "VMD", "加载驱动程序", "Wireless-AC 9461", "DRIVER\\wifi", "白牌", "Jasper Lake"):
        if token not in drivers:
            fail(f"docs/驱动下载清单.md: missing official-source / low-end runtime detail: {token}")
    for token in ("管理员", "sources\\sxs", "LimitAccess", "不建议使用第三方"):
        if token not in drivers:
            fail(f"docs/驱动下载清单.md: missing .NET / third-party guidance: {token}")

    for token in (
        "2027-01-02",
        "防流氓软件铁律",
        "只提供**官方入口**",
        "不托管安装包",
        "豆包电脑版",
        "微信 Windows 版",
        "4.2.2",
        "微信输入法",
        "3.0.5.25",
        "WeTypeSetup_3.0.5.25_3.exe",
        "驱动总裁",
        "2.22.0.0",
        "HiBit Uninstaller",
        "4.0.10",
        "图吧工具箱",
        "2027.01",
        "tbtool.cn",
        "7-Zip",
        "26.07",
        "Google Chrome",
        "160.0.8195.45",
        "LibreOffice",
        "26.2.3",
        "VLC media player",
        "3.0.24",
        "Everything",
        "1.4.1.1032",
        "Rufus",
        "4.16",
        "Notepad++",
        "8.9.9.1",
        "2026-11-12",
        "qBittorrent",
        "5.3.2",
        "腾讯会议",
        "3.50.0.441",
        "SumatraPDF",
        "3.6.1",
        "数字签名",
        "取消所有附赠",
        "只装驱动总裁本体",
        "开荒流程",
        "创建初始系统还原点",
        "Windows Update",
        "任务管理器 → 启动",
        "Windows 安全中心",
        "开荒验收清单",
        "Microsoft Visual C++ 2015–2022 Redistributable",
        "DirectX End-User Runtime",
        "非官方",
        "LTSC 2019 不自带 Edge",
        "IE11",
        "Get-AuthenticodeSignature",
        "Microsoft Store",
        "C:\\DriverBackup",
        "保存正在编辑的文档",
        "排除项",
        "2.10 低端机 / 老机器补充",
        "透明效果",
        "调整为最佳性能",
        "firmware_type",
        "PartitionStyle",
        "Python",
        "3.15.3",
        "Git for Windows",
        "2.56.1(2)",
        "Visual Studio Code",
        "1.151.1",
        "Node.js",
        "26.15.1 LTS",
        "Eclipse Temurin",
        "25.0.5.1+2",
        "python.org/downloads/windows",
        "git-scm.com/install/windows",
        "code.visualstudio.com/download",
        "nodejs.org/en/download",
        "adoptium.net/temurin/releases",
        "Add python.exe to PATH",
        "python --version",
        "git --version",
        "code --version",
        "node -v",
        "npm -v",
        "java -version",
        "javac -version",
        "2.11 编程工具链补充",
    ):
        if token not in software:
            fail(f"docs/必备软件与开荒清单.md: missing required content: {token}")
    if "破解版 / 精简版 / 绿色修改版 / 激活工具" not in software:
        fail("docs/必备软件与开荒清单.md: missing cracked/activation-tool prohibition")

    for stale in ("159.0.8154.113", "26.8.4", "27.2.0.1"):
        if stale in software:
            fail(f"docs/必备软件与开荒清单.md: stale software version: {stale}")
        if stale in print3:
            fail(f"print/打印页3-软件清单.md: stale software version: {stale}")

    for token in ("SCHEME_BALANCED", "AutomaticManagedPagefile=True", "HiberbootEnabled /t REG_DWORD /d 1", "Microsoft Store", "可以重复运行", "Windows Search", "高性能", "Legacy + MBR", "UEFI + GPT", "低端机 / 老机器", "32 位 UEFI", "ARM64", "保持当前计划", "特殊机型适配.md", "保留数据", "Wireless-AC 9461", "N5105", "LTSC 2021", "Python 3.15.3", "Git for Windows", "Visual Studio Code", "Node.js", "Eclipse Temurin", "Add python.exe to PATH", "python --version", "git --version"):
        if token not in faq:
            fail(f"docs/FAQ.md: missing rollback / all-machine instruction: {token}")

    for token in ("Rufus", "bypassnro.cmd", "sources\\sxs", "GPT", "创建初始还原点", "Windows Update", "ISO 盘符", "Legacy + MBR", "UEFI + GPT", "EFI", "MSR", "Secure Boot", "msinfo32", "低端机", "特殊机型适配", "格式化", "AC 9461"):
        if token not in print1:
            fail(f"print/打印页1-装机速查卡.md: missing updated step: {token}")
    for token in ("GPT", "MBR", "convert mbr", "convert gpt", "0x7B", "有多条内存", "硬盘灯不闪", "安全模式", "UEFI", "Secure Boot", "保留 D/E", "C 主分区", "F7"):
        if token not in print2:
            fail(f"print/打印页2-故障对照表.md: missing updated troubleshooting detail: {token}")
    for token in (
        "2027-01-02",
        "豆包电脑版",
        "微信 4.2.2",
        "微信输入法 3.0.5.25",
        "驱动总裁 2.22.0.0",
        "HiBit Uninstaller 4.0.10",
        "图吧工具箱 2027.01",
        "7-Zip 26.07",
        "Google Chrome 160.0.8195.45",
        "LibreOffice 26.2.3",
        "VLC 3.0.24",
        "Everything 1.4.1.1032",
        "Rufus 4.16",
        "开荒顺序",
        "防流氓软件铁律",
        "自定义安装",
        "tbtool.cn",
        "sysceo.com",
        "hibitsoft.ir",
        "数字签名",
        "LTSC 2019 不自带",
        "IE11",
        "D: 换成实际盘符",
        "排除项",
        "UEFI",
        "GPT",
        "低端机",
        "Python 3.15.3",
        "Git for Windows 2.56.1(2)",
        "Visual Studio Code 1.151.1",
        "Node.js 26.15.1 LTS",
        "Eclipse Temurin 25 LTS",
        "python.org",
        "git-scm.com",
        "code.visualstudio.com",
        "nodejs.org",
        "adoptium.net",
    ):
        if token not in print3:
            fail(f"print/打印页3-软件清单.md: missing software / first-boot detail: {token}")
    for token in ("必备软件与开荒清单", "官方软件", "开荒"):
        if token not in print1:
            fail(f"print/打印页1-装机速查卡.md: missing software / first-boot step: {token}")

    for token in (
        "白牌",
        "N5105",
        "Jasper Lake",
        "单盘多分区",
        "保留数据模式",
        "只格式化",
        "EFI",
        "MSR",
        "D/E",
        "无 TPM",
        "Secure Boot",
        "Intel Wireless-AC 9461",
        "DRIVER\\wifi",
        "11.75GB",
        "UMA",
        "DVMT",
        "LTSC 2021",
        "1809",
        "clean",
        "convert gpt",
        "BitLocker",
        "F7",
        "F2",
        "激活",
    ):
        if token not in special:
            fail(f"docs/特殊机型适配.md: missing special-machine guidance: {token}")
    for token in ("v1.0.6", "Rufus", "CIM", "ANSI/GBK", "未在真实 Windows 10 LTSC 2019", "working-tree-encoding=GBK eol=crlf", "必备软件与开荒清单", "豆包", "微信输入法", "图吧工具箱", "驱动总裁", "HiBit Uninstaller", "开荒", "初始还原点", "官方域名白名单", "SumatraPDF", "Legacy + MBR", "UEFI + GPT", "低端机", "ARM64", "firmware_type", "PartitionStyle", "特殊机型适配.md", "N5105", "Jasper Lake", "保留数据", "Wireless-AC 9461", "Get-Partition", "Get-Volume", "Python 3.15.3", "Git for Windows 2.56.1(2)", "Visual Studio Code 1.151.1", "Node.js 26.15.1 LTS", "Eclipse Temurin JDK 25 LTS", "python.org", "git-scm.com", "code.visualstudio.com", "nodejs.org", "adoptium.net"):
        if token not in readme:
            fail(f"README.md: missing updated content: {token}")
    if "WMIC" in readme and "no raw WMIC redirection" not in readme:
        fail("README.md: WMIC mention without explanation")

    for token in ("ANSI/GBK", "PowerShell CIM", "working-tree-encoding=GBK", "确认", "必备软件与开荒清单", "官方域名白名单", "软件清单", "UEFI + GPT", "firmware_type", "PartitionStyle", "保持当前计划", "特殊机型适配.md", "保留数据", "分区与卷", "Python", "Visual Studio Code", "Node.js", "Eclipse Temurin", "python.org", "git-scm.com", "code.visualstudio.com", "nodejs.org", "adoptium.net"):
        if token not in architecture:
            fail(f"docs/ARCHITECTURE.md: missing updated architecture detail: {token}")


def check_versions(texts: dict[str, str]) -> None:
    changelog = (ROOT / "CHANGELOG.md").read_text(encoding="utf-8")
    security = (ROOT / "SECURITY.md").read_text(encoding="utf-8")
    agents = (ROOT / "AGENTS.md").read_text(encoding="utf-8")
    if "## 1.0.6 — 2027-01-02" not in changelog:
        fail("CHANGELOG.md: missing 1.0.6 entry")
    if "| 1.0.6（最新 / latest） | ✅ |" not in security:
        fail("SECURITY.md: 1.0.6 not marked supported")
    if "| 1.0.5 | ❌ |" not in security:
        fail("SECURITY.md: 1.0.5 not marked unsupported")
    if "v1.0.6" not in agents:
        fail("AGENTS.md: version not updated to v1.0.6")


def check_editorconfig() -> None:
    text = (ROOT / ".editorconfig").read_text(encoding="utf-8")
    if "[*]\ncharset = utf-8" in text:
        fail(".editorconfig: global UTF-8 would corrupt GBK batch files")
    if "[*.bat]" not in text or "end_of_line = crlf" not in text:
        fail(".editorconfig: missing CRLF rule for *.bat")
    attrs = (ROOT / ".gitattributes").read_text(encoding="utf-8")
    if "*.bat working-tree-encoding=GBK eol=crlf" not in attrs:
        fail(".gitattributes: *.bat needs working-tree-encoding=GBK eol=crlf")
    if "*.bat -text" in attrs:
        fail(".gitattributes: *.bat -text disables the GBK checkout conversion")


def check_secrets() -> None:
    skip_dirs = {".git"}
    for p in ROOT.rglob("*"):
        if not p.is_file() or any(part in skip_dirs for part in p.parts):
            continue
        if p.suffix.lower() in {".png", ".jpg", ".jpeg", ".webp", ".gif"}:
            continue
        raw = p.read_bytes()
        try:
            text = raw.decode("utf-8")
        except UnicodeDecodeError:
            text = raw.decode("gb18030", errors="ignore")
        rel = p.relative_to(ROOT).as_posix()
        personal_id = "770" + "85"
        if personal_id in text:
            fail(f"{rel}: contains personal user identifier")
        if re.search(r"C:\\\\Users\\\\[A-Za-z0-9._-]+", text) or re.search(
            r"C:\\Users\\[A-Za-z0-9._-]+", text
        ):
            fail(f"{rel}: contains a concrete C:\\Users path")
        for pat in SECRET_PATTERNS:
            if pat.search(text):
                fail(f"{rel}: matched secret pattern {pat.pattern}")


def main() -> int:
    check_required()
    texts = check_markdown()
    check_software_links()
    check_readme_structure(texts["README.md"])
    optimizer = decode_batch("scripts/一键优化.bat")
    acceptance = decode_batch("scripts/装完验收.bat")
    check_optimizer(optimizer)
    check_acceptance(acceptance)
    check_docs(texts)
    check_versions(texts)
    check_editorconfig()
    check_secrets()
    print("win10-ltsc2019-install-kit checks: OK")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except AssertionError as exc:
        print(f"CHECK FAILED: {exc}", file=sys.stderr)
        sys.exit(1)
