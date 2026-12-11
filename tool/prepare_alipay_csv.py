"""把支付宝「用于个人对账」原始 CSV（GBK）脱敏后放进 samples/。

只替换说明区里的实名、支付宝账号等身份字段，其余内容逐字节保真
（GBK 编码、CRLF、说明行、13 列表头、末尾空列、明细行），
保证解析器验证用的是与原始导出结构完全一致的样本。

用法：python tool/prepare_alipay_csv.py
"""
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "支付宝交易明细(20260901-20261109).csv"
DST = ROOT / "samples" / "alipay_20260901-20261109.csv"

# 只匹配说明区的身份字段行；明细区不会出现这些前缀。
IDENTITY_LINE = re.compile(r"^(姓名|支付宝账户|身份证号?|证件号?|银行卡号?)[：:](.*)$")


def main() -> None:
    if not SRC.exists():
        raise SystemExit(f"找不到原始导出文件：{SRC.name}")

    raw = SRC.read_bytes()
    text = raw.decode("gbk")
    # 原导出说明区用 CRLF、明细区可能是 LF；逐行保留原始行尾，完全保真。
    lines = text.splitlines(keepends=True)

    masked = []
    for i, line in enumerate(lines):
        body = line.rstrip("\r\n")
        m = IDENTITY_LINE.match(body.strip())
        if m:
            # 只记录「第几行 / 哪一类」，绝不回显或写入原值。
            masked.append({"line": i + 1, "field": m.group(1)})
            eol = "\r\n" if line.endswith("\r\n") else ("\n" if line.endswith("\n") else "")
            lines[i] = f"{m.group(1)}：***{eol}"

    out = "".join(lines)
    DST.parent.mkdir(parents=True, exist_ok=True)
    DST.write_bytes(out.encode("gbk"))

    print(f"source  : {SRC.name} ({len(raw)} bytes, GBK)")
    print(f"output  : {DST.relative_to(ROOT).as_posix()}")
    print(f"rows    : {len(lines)} | masked identity lines: {len(masked)}")
    for m in masked:
        print(f"  line {m['line']}: {m['field']} -> ***")
    print("结构保真：编码 / 换行 / 说明行 / 表头 / 明细行 / 末尾空列均保持不变")


if __name__ == "__main__":
    main()
