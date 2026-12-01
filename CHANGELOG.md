# Changelog — boc-tach

## 0.2.0 — 2026-12-01

Minor: kiến thức bóc tách SÂU + RỘNG hơn, tiêu chí **hồ sơ thi công** (user 2026-12-01 13:15) + kỹ thuật vẽ hồ sơ bóc tách (user 13:19).

- **Khung pháp lý mới (quan trọng nhất):** toàn bộ khung 2021 hết hiệu lực 01/7/2026 (Luật 135/2025/QH15 + NĐ 206/207/210/217/2026 + TT 36/37/38/2026 + QĐ 1041/QĐ-BXD). Thuật ngữ "đo bóc khối lượng" → "xác định khối lượng công trình". QĐ 1041 mức tham khảo, không còn quy tắc đo chi tiết theo công tác — các §5.x TT 13 cũ trong gói giữ lại làm tham chiếu lịch sử/thực hành. `research/construction-dossier.md` (mới, 35 nguồn) + `research/standards-and-methods.md` thêm §0 cảnh báo.
- **Sâu hơn:** 10 quy tắc đối tượng mới (cốt thép, đào đắp, cọc, chống thấm, ống, điện, cấp thoát nước, HVAC, lắp đặt thiết bị, giàn giáo) → tổng 28 quy tắc; 11 nguyên tắc chung mới → tổng 20. Hao hụt + định mức sử dụng vật liệu: `data/wastage.csv` (mới — xi măng 1,0%, cát 2,0%, đá 3,0%, thép 2,0%, gạch 1,5%, vữa 1,5%/2,5%; định mức B20/M75/tường gạch/trát; 7 vật liệu chưa tra được ghi rõ + cách kiểm chứng; độ tin cậy trung bình — chưa đối chiếu PDF PL VII gốc).
- **Rộng hơn:** vòng đời hồ sơ theo giai đoạn (sơ bộ → TKCS → TKKT/TKBVTC → thi công/hoàn công đo lại thực tế nghiệm thu); BIM/phần mềm đạt yêu cầu được dùng không cần đo lại 2D; nghiệm thu NĐ 207/2026.
- **Kỹ thuật vẽ hồ sơ bóc tách:** `research/takeoff-drawing-technique.md` (mới, 15 nguồn) + `rules/takeoff-rules.md` §6 + `data/examples/lobby-takeoff-drawing.md` (mới — vẽ khối lượng lên mặt bằng + mặt đứng Lobby, bảng đối chiếu 26 dòng BOQ → vị trí bản vẽ). TT 13 §II.1.1 không bắt buộc bản vẽ đo bóc riêng — markup là thực hành truy vết, không phải yêu cầu quy phạm.
- **Đo lại Lobby bằng DXF:** `research/lobby-unverified-measurements.md` (mới) — thép hộp 50 cây × 2900 = 145,0 m (chưa quy kg); cao hồi dọc C1 3000 đã kiểm chứng (không phải 2200); nguồn kính sửa C4/C6 (9 tấm); nẹp/khe 22 cây × 2900 = 63,8 m; opda 12 tấm = 38,28 m². BOQ 1825 chạy lại: **17 đo được, 3 mới đếm, 6 chưa kiểm chứng** (trước đây 12/7/7).
- **Sửa số liệu sai:** nguồn kính "C2/C4/C6/C8" → "C4/C6" trong `lobby-takeoff-1825.json`.
- **Còn thiếu/chưa kiểm chứng:** FP_1/2/3 + SOLID + AR-RROOF chưa xác định vật liệu thật (cần legend/.pat của user); bề dày thành ống thép 50×50 (chưa quy kg); vật liệu nẹp/khe/opda; % hao hụt gạch ốp/lát, đá, sơn, gỗ, kính, thạch cao, MEP; % sai số cho phép theo giai đoạn (không tìm thấy trong văn bản tra được); số lượng thép COM 57 vs DXF 50 (chênh do biên view + bản vẽ đã sửa).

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
