#!/usr/bin/env python3
"""把 SM600-Patch 模板打包成可发布的 Windows 一键补丁。

用法：
  python3 tools/build_sm600_patch.py --sha <新成品EXE的SHA256> [--version v1.0.2] [--out Lingkong-SM600-Patch.zip]
"""
import argparse
import hashlib
import pathlib
import sys
import zipfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
TEMPLATE_DIR = ROOT / "SM600-Patch"
FILES = ["apply_patch.bat", "apply_patch.ps1", "使用说明.txt"]


def crlf(data: bytes) -> bytes:
    return data.replace(b"\r\n", b"\n").replace(b"\n", b"\r\n")


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--sha", required=True, help="新版 LingkongFlightSimulator.exe 的 SHA256（hex）")
    ap.add_argument("--version", default="v1.0.2")
    ap.add_argument("--out", default=str(ROOT / "Lingkong-SM600-Patch.zip"))
    args = ap.parse_args()
    sha = args.sha.strip().lower()
    if len(sha) != 64 or any(c not in "0123456789abcdef" for c in sha):
        print("SHA256 格式不正确", file=sys.stderr)
        return 2

    out = pathlib.Path(args.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as zf:
        for name in FILES:
            src = TEMPLATE_DIR / name
            raw = src.read_bytes()
            if name.endswith(".ps1"):
                text = raw.decode("utf-8")
                text = text.replace("__NEW_SHA256__", sha).replace("__VERSION__", args.version)
                if "__NEW_SHA256__" in text or "__VERSION__" in text:
                    print(f"{name} 仍含未替换占位符", file=sys.stderr)
                    return 2
                data = b"\xef\xbb\xbf" + crlf(text.encode("utf-8"))
            elif name.endswith(".txt"):
                data = b"\xef\xbb\xbf" + crlf(raw)
            else:
                data = crlf(raw)
            info = zipfile.ZipInfo(name, date_time=(2026, 12, 24, 0, 0, 0))
            info.compress_type = zipfile.ZIP_DEFLATED
            info.external_attr = 0o644 << 16
            zf.writestr(info, data)
    digest = hashlib.sha256(out.read_bytes()).hexdigest()
    print(f"built {out} ({out.stat().st_size} bytes, sha256 {digest})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
