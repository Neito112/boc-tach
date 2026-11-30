#!/usr/bin/env python3
"""boc-tach takeoff.py — xuất BOQ (CSV) từ file số đo JSON.

Dùng:
    python3 scripts/takeoff.py data/examples/lobby-takeoff.json
    python3 scripts/takeoff.py measurements.json -o boq.csv

Định dạng JSON đầu vào: {"meta": {...}, "items": [
  {"code": "20.01", "description": "...", "unit": "m",
   "qty": 11.122, "formula": "36+4601,4+5648,6+800+36",
   "source": "...", "status": "measured|measured-count|unverified|gap",
   "gap": "..."}]}
- qty = null  -> dòng vẫn xuất, cột khối lượng để trống, ghi chú ghi "chưa có dữ liệu: ...".
- status 'gap' / 'unverified' không bao giờ bị làm tròn thành số đo chắc chắn.
- Không cần thư viện ngoài (chỉ dùng stdlib).

Cột CSV theo mẫu Bảng chi tiết khối lượng — TT 13/2021/TT-BXD Phụ lục VI, khoản 2 mục III.
"""
import argparse
import csv
import json
import sys

COLUMNS = [
    "STT",
    "ky_hieu_ban_ve",
    "ma_hieu_cong_tac",
    "danh_muc_cong_tac",
    "don_vi",
    "so_bo_phan",
    "dien_giai_tinh_toan",
    "khoi_luong_1_bo_phan",
    "khoi_luong_toan_bo",
    "ghi_chu",
]

VALID_STATUS = {"measured", "measured-count", "unverified", "gap"}


def fmt_qty(qty):
    """VN: kết quả thập phân lấy 3 số sau dấu phẩy (TT 13/2021)."""
    if qty is None:
        return ""
    return f"{qty:.3f}".rstrip("0").rstrip(".") if isinstance(qty, float) else str(qty)


def main():
    ap = argparse.ArgumentParser(description="Xuất BOQ (CSV) từ file số đo JSON (boc-tach).")
    ap.add_argument("input", help="File JSON số đo (vd: data/examples/lobby-takeoff.json)")
    ap.add_argument("-o", "--output", default=None, help="File CSV đầu ra (mặc định: stdout)")
    args = ap.parse_args()

    with open(args.input, encoding="utf-8") as f:
        data = json.load(f)

    meta = data.get("meta", {})
    items = data.get("items", [])
    drawing = meta.get("drawing", "")

    rows = []
    counts = {"measured": 0, "measured-count": 0, "unverified": 0, "gap": 0}
    for i, it in enumerate(items, 1):
        status = it.get("status", "gap")
        if status not in VALID_STATUS:
            print(f"CẢNH BÁO: item {it.get('code')} có status lạ: {status}", file=sys.stderr)
            status = "gap"
        counts[status] += 1

        note = ""
        if status == "gap":
            note = "Chưa có dữ liệu" + (f": {it.get('gap')}" if it.get("gap") else "")
        elif status == "unverified":
            note = "Chưa kiểm chứng" + (f": {it.get('gap')}" if it.get("gap") else "")
        elif status == "measured-count":
            note = "Mới đếm số lượng" + (f": {it.get('gap')}" if it.get("gap") else "")

        rows.append({
            "STT": i,
            "ky_hieu_ban_ve": drawing,
            "ma_hieu_cong_tac": it.get("code", ""),
            "danh_muc_cong_tac": it.get("description", ""),
            "don_vi": it.get("unit", ""),
            "so_bo_phan": 1 if it.get("qty") is not None else "",
            "dien_giai_tinh_toan": it.get("formula", "") or "",
            "khoi_luong_1_bo_phan": fmt_qty(it.get("qty")),
            "khoi_luong_toan_bo": fmt_qty(it.get("qty")),
            "ghi_chu": note,
        })

    out = open(args.output, "w", encoding="utf-8-sig", newline="") if args.output else sys.stdout
    try:
        w = csv.DictWriter(out, fieldnames=COLUMNS)
        w.writeheader()
        w.writerows(rows)
    finally:
        if args.output:
            out.close()

    print(
        f"Xong: {len(items)} dòng — đo được: {counts['measured']}, "
        f"mới đếm số lượng: {counts['measured-count']}, "
        f"chưa kiểm chứng: {counts['unverified']}, "
        f"thiếu dữ liệu: {counts['gap']}",
        file=sys.stderr,
    )
    if args.output:
        print(f"Đã ghi: {args.output}", file=sys.stderr)


if __name__ == "__main__":
    main()
