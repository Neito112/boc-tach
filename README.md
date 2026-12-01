# boc-tach — Gói kiến thức bóc tách khối lượng kiến trúc / nội thất

> **Bóc tách (quantity takeoff):** đo khối lượng từ bản vẽ CAD để lập BOQ / dự toán —
> tường, vách ngăn, cửa, cửa sổ, ốp cột/tường, sàn, trần, lan can, đồ nội thất…
> (dài m, diện tích m², thể tích m³, số lượng cái, kg…).
>
> Gói **generic**: không gắn tên sản phẩm hay 1 bản vẽ — agent nào cũng dùng được.
> Mỗi quy tắc ghi rõ nguồn (chuẩn nào / bản vẽ nào). Số liệu không có thật thì ghi
> "chưa có dữ liệu", không ước lượng.
>
> Phiên bản: **0.2.0** (2026-12-01) · Xem `CHANGELOG.md`.

## Cấu trúc

```
boc-tach/
├── README.md                  # file này
├── VERSION                    # 0.2.0
├── CHANGELOG.md               # lịch sử phiên bản
├── LICENSE                    # CC BY 4.0 (dữ liệu/tài liệu) + MIT (code)
├── learning-log.md            # sổ học liên tục — kiến thức mới vào đây trước
├── install.sh                 # cài đặt (Linux / macOS)
├── install.ps1                # cài đặt (Windows)
├── data/
│   ├── measurement-rules.json # 28 quy tắc đối tượng + 20 nguyên tắc chung (máy đọc)
│   ├── materials.csv          # 14 nhóm vật liệu nội thất + đơn vị tính
│   ├── wastage.csv            # hao hụt + định mức sử dụng vật liệu (PL VII TT 38/2026)
│   ├── boq-template.csv       # mẫu Bảng chi tiết khối lượng (TT 13/2021)
│   └── examples/
│       ├── lobby-takeoff.json         # ví dụ làm việc: Lobby Đại học Kiểm sát (22 dòng)
│       ├── lobby-takeoff-1825.json    # ví dụ Lobby 4 view C1–C8 (26 dòng)
│       ├── lobby-boq-1825.csv         # BOQ từ file trên (takeoff.py)
│       └── lobby-takeoff-drawing.md   # cách vẽ khối lượng lên mặt bằng + mặt đứng Lobby
├── rules/
│   ├── takeoff-rules.md       # quy tắc đọc cho người (rút gọn từ data)
│   └── lobby-example.md       # ví dụ Lobby — số đo, layer, block, thiếu gì
├── research/
│   ├── standards-and-methods.md       # nghiên cứu chuẩn (23 nguồn; §0 cảnh báo khung 2021 hết hiệu lực)
│   ├── construction-dossier.md        # hồ sơ thi công + khung pháp lý 2026 (35 nguồn)
│   ├── takeoff-drawing-technique.md   # kỹ thuật vẽ hồ sơ bóc tách (15 nguồn)
│   ├── lobby-unverified-measurements.md # đo lại mục chưa kiểm chứng của Lobby bằng DXF
│   └── user-drawing-knowledge.md      # kiến thức rút từ bản vẽ Lobby thật
└── scripts/
    └── takeoff.py             # xuất BOQ CSV từ file số đo JSON (stdlib only)
```

## Cài đặt

**Linux / macOS:**
```sh
bash install.sh
# hoặc cài vào vị trí khác:
BOC_TACH_HOME=/opt/boc-tach bash install.sh
```
Mặc định cài vào `~/.local/share/boc-tach`, tạo lệnh `boctach` trong `$DEST/bin`.

**Windows (PowerShell):**
```powershell
powershell -ExecutionPolicy Bypass -File install.ps1
# hoặc: $env:BOC_TACH_HOME = "D:\boc-tach"; powershell -ExecutionPolicy Bypass -File install.ps1
```
Mặc định cài vào `%LOCALAPPDATA%\boc-tach`.

**Không cài đặt** cũng dùng được: đọc trực tiếp file trong repo (data/ + rules/).

## Dùng

**1. Xuất BOQ từ file số đo (ví dụ Lobby có sẵn):**
```sh
boctach data/examples/lobby-takeoff.json -o lobby-boq.csv
# hoặc: python3 scripts/takeoff.py data/examples/lobby-takeoff.json -o lobby-boq.csv
```
Kết quả: CSV theo mẫu Bảng chi tiết khối lượng — TT 13/2021/TT-BXD Phụ lục VI
(STT, ký hiệu bản vẽ, mã hiệu, danh mục, đơn vị, số bộ phận, diễn giải, khối lượng, ghi chú).
Dòng thiếu dữ liệu vẫn xuất nhưng để trống khối lượng + ghi "chưa có dữ liệu".

**2. Bóc 1 bản vẽ mới:** đo theo `rules/takeoff-rules.md`, ghi số đo vào 1 file JSON
cùng định dạng `data/examples/lobby-takeoff.json` (mỗi dòng: code, description, unit,
qty, formula, source, status), rồi chạy `takeoff.py` để ra BOQ.

**3. Tra quy tắc:** `data/measurement-rules.json` (máy đọc) hoặc `rules/takeoff-rules.md`
(người đọc). Tra vật liệu: `data/materials.csv`.

## Chuẩn dùng trong gói

| Chuẩn | Vai trò |
|---|---|
| **QĐ 1041/QĐ-BXD (26/6/2026) + TT 36/37/38/2026/TT-BXD** | **Khung hiện hành từ 01/7/2026** — "xác định khối lượng công trình" (QĐ 1041 mức tham khảo: 6 nguyên tắc + giai đoạn + loại khối lượng; TT 38/2026: định mức xây dựng, gồm Phụ lục VII định mức sử dụng vật liệu) |
| **TT 13/2021/TT-BXD, Phụ lục VI** | Gốc đo bóc cũ tại VN — phương pháp đo, ngưỡng trừ lỗ, mẫu bảng bóc, làm tròn 3 số lẻ. **Hết hiệu lực 01/7/2026 — giữ lại làm tham chiếu lịch sử / thực hành** |
| **TT 12/2021/TT-BXD** | Định mức cũ — mã hiệu + tên + đơn vị tính chuẩn cho BOQ VN. **Hết hiệu lực 01/7/2026** (thay bằng TT 38/2026) |
| **RICS NRM 2** | Chuẩn đo chi tiết quốc tế cho building works (41 work section) |
| **RICS NRM 1 / 3** | Ước tính chi phí sơ bộ / bảo trì |
| **ISO 12006-2/-3, ISO 19650** | Khung phân loại BIM/IFC — không phải quy tắc đo |
| **ISO 129-1** | Chuỗi đo đóng kín → tổng để dạng tham chiếu `(…)` |

Chi tiết + nguồn: `research/standards-and-methods.md` (§0 cảnh báo khung 2021 hết hiệu lực) và `research/construction-dossier.md` (khung 2026 đầy đủ, 35 nguồn).
**Lưu ý:** VN không có TCVN riêng về đo bóc (kết luận từ tra cứu — đã tra lại 2026-12-01, vẫn đứng; cần đối chiếu danh mục TCVN để khẳng định tuyệt đối).

## Học liên tục — cách gói tự cập nhật

Gói học thêm sau mỗi việc bóc tách thật. Quy trình 6 bước (ai làm cũng được — người hay agent):

| Bước | Việc | Ghi ở đâu |
|---|---|---|
| 1. Làm việc bóc tách | Bóc 1 bản vẽ / 1 hạng mục thật theo `rules/takeoff-rules.md` | file số đo JSON của việc đó |
| 2. Ghi kiến thức mới | Thêm 1 mục vào `learning-log.md` theo định dạng bắt buộc (ngày, nguồn, học được gì, quy tắc thêm/sửa, kiểm chứng, trạng thái) | `learning-log.md` |
| 3. Đưa vào quy tắc/dữ liệu | Thêm/sửa quy tắc trong `data/measurement-rules.json` (+ `rules/takeoff-rules.md` nếu cần), hoặc thêm dữ liệu/ví dụ vào `data/` | `data/`, `rules/` |
| 4. Tăng phiên bản | Thêm dữ liệu/quy tắc nhỏ → tăng số patch (0.1.0 → 0.1.1); thêm hạng mục/chuẩn mới → tăng số minor (0.1.0 → 0.2.0); sửa số liệu sai → patch + ghi rõ trong CHANGELOG | `VERSION`, `CHANGELOG.md` |
| 5. Kiểm tra | `python3 scripts/takeoff.py data/examples/lobby-takeoff.json` vẫn chạy + ra đủ số dòng; `python3 -m json.tool data/measurement-rules.json` hợp lệ; không có số liệu nào không ghi nguồn | terminal |
| 6. Đẩy lên GitHub | Commit với message rõ (`docs: ...` / `data: ...` / `fix: ...`) rồi push lên repo (xem bên dưới) | GitHub |

**Quy tắc bắt buộc khi ghi kiến thức mới:**
- Chỉ ghi số liệu CÓ THẬT (từ file, chuẩn, hoặc user xác nhận). Không ước lượng, không bịa.
- Chỗ chưa chắc chắn ghi rõ "chưa kiểm chứng" + cách kiểm chứng.
- Mỗi mục log phải gắn với ít nhất 1 thay đổi cụ thể trong gói.

## Đẩy lên GitHub

Repo: **https://github.com/Neito112/boc-tach** (public, main). Cập nhật theo quy trình snapshot-push (xem `/opt/hatch/connectors/github/references/snapshot-push.md`): so sánh từng file với blob SHA ở head rồi push chỉ file đổi, qua linked GitHub connection (MCP `push_files` — không pre-approve được, mỗi lần push dừng ở thẻ phê duyệt của user). Bản ghi đồng bộ: `~/workspace/boc-tach.muse-github-snapshot-sync.json` (ngoài repo).

## Hạn chế đã biết (v0.2.0)

- Chưa khẳng định tuyệt đối "VN không có TCVN đo bóc" (cần đối chiếu danh mục TCVN).
- Quy tắc NRM2 chi tiết (§27 kính, §32 nội thất, §21 ốp) mới ở mức tổng quát — cần bản NRM2 gốc (trả phí RICS).
- Số liệu cột opcot trong ví dụ lấy từ hằng số trong script, chưa có file kết quả kiểm chứng trên VM.
- FP_1/2/3 + SOLID + AR-RROOF chưa xác định vật liệu thật (cần legend vật liệu / file .pat của user).
- Thép hộp 50×50 chưa quy ra kg (bề dày thành ống chưa biết); số lượng COM 57 vs DXF 50 (chênh do biên view + bản vẽ đã sửa).
- Tỷ lệ hao hụt trong `data/wastage.csv` có **độ tin cậy trung bình** (2 nguồn thứ cấp trùng nhau, chưa đối chiếu PDF PL VII TT 38/2026 gốc) — khi đưa vào hồ sơ thanh toán/quyết toán phải đối chiếu văn bản gốc. Hao hụt gạch ốp/lát, đá, sơn, gỗ, kính, thạch cao, MEP chưa tra được.
- % sai số cho phép của khối lượng theo giai đoạn: không tìm thấy trong văn bản tra được — không tự đặt.
- `install.ps1` (Windows) chưa được kiểm thử (không có Windows trên VM).
