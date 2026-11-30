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
