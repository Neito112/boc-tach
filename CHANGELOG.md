# Changelog — boc-tach

## 0.1.1 — 2026-11-30

Patch: bổ sung kiến thức từ task dim lại 1073 vật thể (task palette 20261130-182534, bản vẽ Entrance Lobby).

- Quy tắc đo: `data/measurement-rules.json` → partition: chiều cao vách (Z) lấy từ mặt đứng cùng cụm khi mặt bằng không ghi cao độ (đế 100 + thân 2900 = 3000); glass: module kính Lobby 1100, khe 100, nẹp 20 gộp vào module (không dim riêng).
- Ví dụ mới: `data/examples/lobby-takeoff-1825.json` + `data/examples/lobby-boq-1825.csv` (BOQ 26 dòng: 12 đo được, 7 mới đếm, 7 chưa kiểm chứng, 0 thiếu dữ liệu).
- Học liên tục: `learning-log.md` — mục dim lại 1073 vật thể + bóc tách 4 view (kính 9 tấm 1100×2900 = 28,71 m²; hatch↔vật liệu AR-CONC 65,67 m², WOOD8 23,271 m², ANSI32 7,882 m², ANSI31 0,198 m²; thép hộp 50×50: 57 cái; cửa 6 bộ có tên + 16 mảnh chưa đọc được tên).
- Lấp khoảng trống v0.1.0: chiều cao vách (Z) đã có — còn lại: FP_1/2/3 + SOLID chưa xác định vật liệu thật; thép hộp chưa có chiều dài từng cây; 16 mảnh cửa chưa đọc được tên.

## 0.1.0 — 2026-11-30

Bản đầu tiên: gói kiến thức bóc tách khối lượng (quantity takeoff) kiến trúc / nội thất, generic — không gắn tên sản phẩm hay 1 bản vẽ.

- Nghiên cứu chuẩn: TT 13/2021/TT-BXD Phụ lục VI (gốc VN), TT 12/2021 (định mức), RICS NRM 1/2/3, SMM7, CESMM4, POMI, ICMS, ISO 12006/19650, IPMS — 23 nguồn (`research/standards-and-methods.md`).
- Học từ bản vẽ thật: Entrance Lobby, Đại học Kiểm sát — 22 đối tượng bóc tách, 29 block NASJI, 42 layer template (`research/user-drawing-knowledge.md`).
- Dữ liệu: `data/measurement-rules.json` (18 quy tắc đối tượng + 9 nguyên tắc chung, mỗi quy tắc ghi nguồn), `data/materials.csv` (14 nhóm vật liệu), `data/boq-template.csv` (mẫu Bảng chi tiết khối lượng theo TT 13/2021).
- Ví dụ làm việc: `data/examples/lobby-takeoff.json` (22 dòng — đo được / mới đếm / chưa kiểm chứng / thiếu dữ liệu, không ước lượng) + `scripts/takeoff.py` (xuất BOQ CSV, stdlib only).
- Quy tắc đọc: `rules/takeoff-rules.md`, `rules/lobby-example.md`.
- Cài đặt: `install.sh` (Linux/macOS) + `install.ps1` (Windows).
- Cơ chế học liên tục: `learning-log.md` + quy trình trong `README.md`.

Hạn chế đã biết (v0.1.0):
- Chưa khẳng định tuyệt đối "VN không có TCVN đo bóc" (cần đối chiếu danh mục TCVN).
- Quy tắc NRM2 chi tiết (§27 kính, §32 nội thất, §21 ốp) mới ở mức tổng quát — cần bản NRM2 gốc.
- Số liệu cột opcot lấy từ hằng số trong script, chưa có file kết quả kiểm chứng trên VM.
- Thiếu chiều cao vách (Z) → chưa tính được m² mặt đứng vách / m³ tường-vách / m² ốp-sơn cho Lobby.
