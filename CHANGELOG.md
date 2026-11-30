# Changelog — boc-tach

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
