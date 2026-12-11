"""开发期兜底工具：把 PDF 表格抽取结果转成脱敏的规整二维表 JSON。

输入：analysis/pdf/tables/page_*_table_*.json（由 workbuddy-pdf -f table 生成）
输出：analysis/alipay_normalized.json

只保留交易表格，绝不包含 PDF 抬头的姓名/证件号/账号。
App 运行时不解析 PDF；本工具产出的 JSON 由 AlipayJsonAdapter 导入。
"""
from __future__ import annotations

import glob
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
TABLES = ROOT / "analysis" / "pdf" / "tables"
OUT = ROOT / "analysis" / "alipay_normalized.json"

CTRL = re.compile(r"[\x00-\x08\x0b\x0c\x0e-\x1f]")


def clean(text: str, time_col: bool) -> str:
    text = CTRL.sub("", text).replace("\r", "")
    # 时间列折行需空格；单号/商户/商品列折行需直接拼接
    text = text.replace("\n", " " if time_col else "")
    return re.sub(r"[ \t]+", " ", text).strip()


def main() -> None:
    files = sorted(glob.glob(str(TABLES / "page_*_table_*.json")))
    if not files:
        raise SystemExit(f"未找到表格 JSON：{TABLES}")

    pages: list[dict] = []
    for f in files:
        with open(f, encoding="utf-8") as fp:
            pages.append(json.load(fp))

    first = pages[0]
    grid0 = {(c["row"], c["column"]): c["text"] for c in first["cells"]}
    header = [grid0.get((2, j), "") for j in range(first["columns"])]
    time_col = header.index("交易时间") if "交易时间" in header else len(header) - 1

    rows: list[list[str]] = [header]
    for page in pages:
        grid = {(c["row"], c["column"]): c["text"] for c in page["cells"]}
        max_row = max((r for r, _ in grid), default=-1)
        for r in range(3, max_row + 1):  # 0/1 说明行、2 表头
            row = [
                clean(grid.get((r, j), ""), time_col=(j == time_col))
                for j in range(page["columns"])
            ]
            if any(row):
                rows.append(row)

    OUT.parent.mkdir(parents=True, exist_ok=True)
    with open(OUT, "w", encoding="utf-8") as fp:
        json.dump(
            {"source": "alipay", "header": header, "rows": rows},
            fp,
            ensure_ascii=False,
            indent=1,
        )
    print(f"pages={len(pages)} header={header}")
    print(f"rows(含表头)={len(rows)} -> {OUT}")


if __name__ == "__main__":
    main()
