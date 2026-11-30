# Learning Log — bóc tách kiến trúc / nội thất

> Sổ học liên tục của gói `boc-tach`. Mọi kiến thức mới đều vào đây TRƯỚC khi thành quy tắc chính thức.
> Quy trình cập nhật đầy đủ: xem `README.md` § "Học liên tục".

## Định dạng 1 mục log (bắt buộc)

```
## YYYY-MM-DD — <tiêu đề ngắn>
- Nguồn: <bản vẽ / chuẩn / web — ghi rõ file hoặc URL>
- Học được: <1–3 dòng, ghi rõ số liệu nếu có>
- Quy tắc thêm/sửa: <file + id quy tắc, vd data/measurement-rules.json → partition>
- Kiểm chứng: <đo lại bằng gì / ai xác nhận / chưa kiểm chứng>
- Trạng thái: đã áp dụng / chờ xác nhận / ghi chú
```

Quy tắc:
- Chỉ ghi số liệu CÓ THẬT (từ file, chuẩn, hoặc user xác nhận). Không ước lượng, không bịa.
- Chỗ chưa chắc chắn ghi rõ "chưa kiểm chứng" + cách kiểm chứng.
- Mỗi mục log phải gắn với ít nhất 1 thay đổi cụ thể trong gói (thêm/sửa quy tắc, thêm dữ liệu, hoặc ghi vào mục "thiếu dữ liệu").

---

## 2026-11-30 — Khởi tạo gói v0.1.0: nghiên cứu chuẩn + học từ bản vẽ Lobby

- Nguồn: web (23 nguồn, xem `research/standards-and-methods.md` §5) + file VM `~/workspace/iso-drawing-workflow/`, `~/workspace/iso-cad-library/`, `~/workspace/zwcad-dim/`
- Học được:
  - VN **không có TCVN riêng về đo bóc** — gốc hiện hành là TT 13/2021/TT-BXD Phụ lục VI (phương pháp đo + ngưỡng trừ lỗ) + TT 12/2021 (định mức, đơn vị tính). (Chưa khẳng định tuyệt đối — cần đối chiếu danh mục TCVN.)
  - Quốc tế: RICS NRM2 là chuẩn đo chi tiết cho building works (41 work section), thay SMM7 từ 2013; NRM1 = cost plan, NRM3 = bảo trì; CESMM4 = hạ tầng; POMI = fit-out quốc tế.
  - Ngưỡng trừ lỗ khác nhau VN vs NRM2 (xây: 0,25 m² vs 0,50 m²; hoàn thiện: 0,25 m² vs 1,00 m²; ván khuôn: 1 m² vs 5 m²).
  - Từ bản vẽ Lobby thật: 22 đối tượng bóc tách (vách xanh 11.122×30, 11 khung vách, cửa gỗ 900×2200 + 8 cửa 2 cánh, mặt đứng 6 cụm 146,107 m², cột opcot 1032×1032 cao 3000, hatch 67 cái khu 350...), 29 block NASJI đo thật, 42 layer template.
  - Chủ thể bóc tách xác định bằng HỆ LAYER, không phải bằng mắt; bẫy tên HX-XD-NETCAT ≠ HX-NT-NetCat.
- Quy tắc thêm/sửa: toàn bộ `data/measurement-rules.json` (18 quy tắc đối tượng + 9 nguyên tắc chung), `data/materials.csv` (14 nhóm vật liệu), `data/boq-template.csv`, `data/examples/lobby-takeoff.json` (22 dòng).
- Kiểm chứng: số liệu Lobby đọc lại từ file JSON/DXF trên VM (không động Hexa); chuẩn tra từ văn bản gốc (luatvietnam/thuvienphapluat) + nguồn thứ cấp (designingbuildings, exayard).
- Trạng thái: đã áp dụng (v0.1.0).

## 2026-11-30 — Thiếu dữ liệu ghi nhận (chưa phải quy tắc)

- Nguồn: `research/user-drawing-knowledge.md` §6
- Học được: 10 khoảng trống dữ liệu lớn nhất — chiều cao vách (Z), diện tích sàn từng phòng + tên phòng, vật liệu thật ↔ hatch, diện tích từng hatch, kích thước 49 block template, file kết quả cột opcot, tên trục/cao độ/hướng bắc, dài từng đoạn tường XD, chiều cao + vật liệu cửa 2 cánh.
- Quy tắc thêm/sửa: ghi vào `rules/lobby-example.md` §4 (chưa thành quy tắc đo — chỉ là danh sách cần đo thêm).
- Kiểm chứng: chưa kiểm chứng (đây là danh sách việc cần làm).
- Trạng thái: ghi chú — bổ sung dần khi có dữ liệu.

## 2026-11-30 — Dim lại 1073 vật thể bằng cách dim đã sửa + bóc tách 4 view (task 20261130-182534)

- Nguồn: bản vẽ `261119_Entrance Lobby.dwg` (task palette 18:25:34, selection 1073 vật thể, 8 cụm = 4 view: C1–C8) + `~/workspace/iso-drawing-workflow/PLAYBOOK.md` bước 4 + `~/workspace/zwcad-dim/` (probe_smalldim, fix_smalldim, dimplan1825.json, boq1825.csv)
- Học được:
  - User đã tự xóa ~265/313 dim redo 16:19, chỉ giữ dim wall (37) + thick (11) — dim user giữ đều đo từ đỉnh thật (aligned) và dày từ 2 mặt thật; chain/overall/module/door/elev bị xóa hết. 7 dim vách xanh buổi sáng (chain 36/4601,4/5648,6/800/36 + tổng (11122) + dày 30) cũng bị xóa trong đợt dọn (tổng dim 159→152) — đã dim lại đúng cách trong đợt này (160 dim mới, COM 160/160 OK, tổng 152→312, đã lưu).
  - Chiều cao vách (Z) = 3000, đo từ mặt đứng cùng cụm (đế 100 + thân chính 2900) — lấp được khoảng trống "thiếu chiều cao vách" của v0.1.0.
  - Kính mặt đứng: module 1100, khe 100, nẹp 20 gộp vào module (không dim riêng); 9 tấm 1100×2900 = 28,71 m² (C4: 6, C6: 3).
  - Hatch ↔ vật liệu (diện tích đo thật từ COM): AR-CONC 65,67 m², WOOD8 23,271 m², ANSI32 7,882 m², ANSI31 0,198 m². FP_1/2/3 (3,537/0,335/5,727 m²) và SOLID (2,603 m²) CHƯA xác định vật liệu thật — cần user xác nhận.
  - Thép hộp 50×50: 57 cái (mới đếm, chưa có chiều dài từng cây — cần mở block definition để quy kg); nẹp 17, khe 21, opda rs 9 (chưa xác định vật liệu/chiều dài).
  - Cửa: 6 bộ có tên (3× DOR 2-cánh 1400×2200, 2× DW 900×2200, 1× DOR_CTP) + 16 mảnh không đọc được tên (1 cụm chi tiết cửa ở X ~383008–383081).
  - Cách dim đã sửa (kiểm chứng COM 160/160, 4,6s): dày đo giữa 2 mặt thật vuông góc với vách; chi tiết xiên dim dài thật + rộng vuông góc; không dim bao bbox; không dim hình chiếu; chain chỉ nối điểm cùng cao độ Y; tổng dạng tham chiếu (…); dimline hướng ra ngoài cụm.
- Quy tắc thêm/sửa: `data/measurement-rules.json` → partition (thêm: cao vách lấy từ mặt đứng cùng cụm khi mặt bằng không ghi cao độ — đế 100 + thân 2900 = 3000) và glass (thêm: module kính Lobby 1100, khe 100, nẹp 20 gộp vào module); `data/examples/lobby-takeoff-1825.json` + `data/examples/lobby-boq-1825.csv` (BOQ 26 dòng: 12 đo được, 7 mới đếm, 7 chưa kiểm chứng, 0 thiếu dữ liệu).
- Kiểm chứng: dim COM đọc lại 160/160 OK, tổng dims 152→312, saved=True, CMDACTIVE=0; MẮT chưa kiểm chứng (ZWCAD nền từ 18:52, user đang dùng app khác — khung mới nhất 18:52:38, trước khi dim; COM là bằng chứng chính).
- Trạng thái: đã áp dụng (boc-tach vẫn v0.1.0 — chưa bump version).
