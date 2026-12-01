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

## 2026-12-01 — Khung pháp lý 2021 hết hiệu lực, chuyển sang QĐ 1041 + TT 36/37/38/2026 (v0.2.0)

- Nguồn: web (35 nguồn, xem `research/construction-dossier.md` §8) — tra cứu + đối chiếu 2 nguồn thứ cấp độc lập; nguồn chính đã đọc: truongtao.com.vn (QĐ 1041, TT 37/2026)
- Học được:
  - Toàn bộ khung 2021 **hết hiệu lực 01/7/2026**: Luật 135/2025/QH15 + NĐ 206/207/210/217/2026 + TT 36/37/38/2026 + QĐ 1041/QĐ-BXD thay NĐ 15/06/10/2021 và TT 11/12/13/2021. Thuật ngữ đổi "đo bóc khối lượng" → **"xác định khối lượng công trình"**.
  - QĐ 1041 là hướng dẫn mức **tham khảo** (không phải văn bản quy phạm) và **không còn quy tắc đo chi tiết theo từng công tác** (§5.x TT 13 cũ) — chỉ còn 6 nguyên tắc + 3 giai đoạn hình thành chi phí + 4 loại khối lượng. Các §5.x trong gói giữ lại làm tham chiếu lịch sử/thực hành.
  - **BIM/phần mềm**: khối lượng trích từ BIM/phần mềm đạt yêu cầu được dùng, không bắt buộc đo lại thủ công từ 2D (điều kiện: đã kiểm tra, đủ thông tin, truy xuất được).
  - Độ sâu theo giai đoạn: sơ bộ chỉ mức quy mô → TKCS theo bộ phận/hệ thống → TKKT/TKBVTC tới từng công tác → thi công/hoàn công đo lại thực tế nghiệm thu. **Không có % sai số cho phép** trong văn bản tra được — không tự đặt.
  - Nghiệm thu (NĐ 207/2026 Điều 22/23/24): nghiệm thu hạng mục ≤ 24h; thanh toán trọn gói không cần xác nhận khối lượng chi tiết, đơn giá trả theo khối lượng thực tế nghiệm thu.
  - Hao hụt (PL VII TT 38/2026 mục 21.1000 — **độ tin cậy trung bình**, 2 nguồn thứ cấp trùng nhau, chưa đối chiếu PDF gốc): xi măng 1,0% (21.1135), cát vàng 2,0% (21.1010), đá 1×2 3,0%, thép tròn 2,0% (21.1105), gạch nung 1,5% (21.1048), vữa bê tông 1,5% (bơm)/2,5% (thủ công, 21.2000), trung chuyển 0,5–2%/lần (21.3000). Định mức sử dụng vật liệu **đã gồm hao hụt thi công — không cộng thêm**. Lượng đặt mua = lượng thành phẩm ÷ (1 − h).
  - Định mức sử dụng tra được: B20 (11.12223) 298 kg XM + 0,509 m³ cát + 0,830 m³ đá + 183 L nước/m³; vữa M75 (12.10134) 307 kg XM + 1,13 m³ cát/m³; tường gạch ống 8×8×19 (12.21311) 640 viên + 210 L vữa/m³; trát tường 17 L/m² (12.31102), trát trần 18 L/m² (12.31302).
  - Chưa tra được hao hụt: gạch ốp/lát, đá, sơn, gỗ, kính, thạch cao, MEP — ghi `not_found` trong `data/wastage.csv` + cách kiểm chứng.
  - Kết cấu + MEP cơ bản: đào đắp §5.2, bê tông §5.4, ván khuôn §5.5, cốt thép §5.6 (phân loại theo đường kính; neo/nối theo thiết kế + TCVN 5574, không tự đặt công thức), cọc §5.7, kết cấu thép §5.11, kết cấu gỗ §5.12, ống §5.10 (dọc tim ống, gồm phụ kiện/van, trừ phần hố ga), HTKT §5.14, thiết bị §5.15, giàn giáo §5.16. Chống thấm + ống gió m²/miệng gió: chưa có điều khoản VN trích dẫn.
  - VN **không có TCVN nào quy định phương pháp đo bóc** — khẳng định lại sau lần tra này (TCVN chỉ quy định cách trình bày bản vẽ/kết cấu/hệ thống: 5570:2012, 5571:2012, 5572:2012, 6084:2012, 4614:2012, 5574:2012, 5687:2010 là tiêu chuẩn thiết kế thông gió/ĐHKK — không phải bản vẽ thi công).
- Quy tắc thêm/sửa: `research/construction-dossier.md` (mới, 307 dòng, 35 nguồn); `research/standards-and-methods.md` thêm §0 cảnh báo khung 2021 hết hiệu lực; `data/measurement-rules.json` → version 0.2.0, thêm 11 nguyên tắc chung mới (tt13-historical, qd1041-principles, lifecycle-depth, bim-software, wastage-order + 6 quy tắc vẽ đo bóc) và 10 quy tắc đối tượng mới (rebar, excavation, pile, waterproofing, pipe, mep-electrical, mep-plumbing, mep-hvac, mep-equipment, scaffold); `data/wastage.csv` (mới: 8 dòng hao hụt + 5 định mức sử dụng + 7 dòng chưa tra được); `rules/takeoff-rules.md` thêm §0 khung pháp lý + §7 kết cấu/MEP + §7.1 hao hụt + §7.2 vòng đời hồ sơ.
- Kiểm chứng: nguồn chính truongtao.com.vn đã đọc trực tiếp (QĐ 1041, TT 37/2026, 6 nguyên tắc, điều khoản BIM — khớp); % hao hụt chỉ có 2 nguồn thứ cấp trùng nhau, **chưa đối chiếu PDF PL VII gốc** (ghi rõ độ tin cậy trung bình trong file).
- Trạng thái: đã áp dụng (v0.2.0).

## 2026-12-01 — Kỹ thuật vẽ hồ sơ bóc tách (v0.2.0)

- Nguồn: web (15 nguồn, xem `research/takeoff-drawing-technique.md` §8) + số thật từ bản vẽ Lobby (`dimplan1825.json`, `materials1825.json`, `lobby-takeoff-1825.json`)
- Học được:
  - TT 13/2021 Phụ lục VI §II.1.1 **KHÔNG bắt buộc** phải có "bản vẽ đo bóc" riêng — hồ sơ chỉ gồm 2 bảng + bảng thống kê (nếu có). Liên kết bắt buộc duy nhất: cột (2) "Ký hiệu bản vẽ" trong mẫu Bảng chi tiết (§III) + §II.1.4c (ký hiệu phải khớp bản vẽ thiết kế). Bản vẽ đo bóc (tô màu/hatch/markup/sketch) là thực hành nghề nghiệp để truy vết/kiểm tra được, không phải yêu cầu quy phạm. VN không có TCVN riêng cho "bản vẽ bóc tách".
  - Cách vẽ: làm trên bản sao (giữ gốc nguyên); mỗi dòng BOQ = 1 màu/hatch riêng; tag mã BOQ bằng leader trỏ đúng vùng đo; legend màu/hatch ↔ mã BOQ ↔ tên ↔ đơn vị trên từng tờ; ghi số hiệu + revision + vùng đo + ngày đo.
  - Sketch tính toán: hình chữ nhật ghi dài×rộng; hình phức tạp chia nhỏ thành hình chuẩn rồi cộng/trừ, mỗi phần đánh số; trừ lỗ ghi rõ từng lỗ; công thức viết ngay cạnh hình; số đo giả định đánh dấu riêng (ví dụ ISBM: tường 6×3 trừ cửa/sổ = 13,71 m²).
  - Liên kết BOQ ↔ bản vẽ: mã tag trùng mã cột (3); cột (7) công thức + cột (10) vị trí tầng/phòng/trục; truy vết 2 chiều; kiểm tra bằng đối chiếu tổng dài ↔ chu vi, số cửa ↔ door schedule, diện tích sàn ↔ room schedule.
  - Chuẩn trình bày (tên + số hiệu đã xác minh; điều khoản cụ thể chưa tra được): TCVN 8-1:2015 (= ISO 128-1:2003), 8-20:2002 (= ISO 128-20), 7583-1:2006 (= ISO 129-1:2004), 5570:2012, 5571:2012, 4614:2012, 4607:2012, 4608:2012.
  - Ví dụ Lobby thật: vách xanh C1 tô xanh lá + tag 21.01/21.02 + dim chuỗi (11122) + trừ khoảng cửa 5648,6 → 16,42/32,84 m²; kính 9 tấm 1100×2900 tag K1–K9 ở C4 (6) + C6 (3) = 28,71 m²; cửa tag D1 (900×2200 ×2) / D2 (1400×2200 ×3) / D3 (lỗ 4063,8, chưa rõ); legend hatch AR-CONC 65,67 / WOOD8 23,271 / ANSI32 7,882 / ANSI31 0,198 m² + nhóm chưa xác định vật liệu ghi `?`.
- Quy tắc thêm/sửa: `research/takeoff-drawing-technique.md` (mới, 230 dòng, 15 nguồn); `rules/takeoff-rules.md` thêm **§6 Kỹ thuật vẽ hồ sơ bóc tách** (§6.1–§6.5); `data/measurement-rules.json` thêm 6 nguyên tắc chung (takeoff-markup/tag/legend/sketch/traceability/unidentified-hatch); `data/examples/lobby-takeoff-drawing.md` (mới — cách vẽ khối lượng lên mặt bằng + mặt đứng Lobby, bảng đối chiếu 26 dòng BOQ → vị trí bản vẽ).
- Kiểm chứng: số Lobby lấy từ file JSON/DXF thật trên VM (dimplan1825, materials1825); các tag 21.01/K1–K9/D1–D3 là mã **đề xuất** (chưa có trên bản vẽ gốc — cần user chốt); điều khoản cụ thể trong các TCVN trình bày chưa tra được (ghi rõ trong file).
- Trạng thái: đã áp dụng (v0.2.0).

## 2026-12-01 — Đo lại các mục chưa kiểm chứng của Lobby bằng DXF (v0.2.0)

- Nguồn: `~/workspace/zwcad-dim/Lobby_latest.dxf` (59 MB, 01/12 04:43, LibreDWG) + ezdxf 1.4.5 + `dimplan1825.json` + `materials1825.json` — đo trực tiếp bằng Python (block definition, INSERT, HATCH, TEXT)
- Học được:
  - User dàn lại trang tối 30/11 nên toàn bộ 4 view dịch đúng 1 vector DX = −25625,3, DY = −60106,4 (xác minh bằng chuỗi vách xanh 36/4601,4/5648,6/800/36, tổng 11122 tại Y −522487). Bbox cluster cũ phải cộng vector này mới dùng được trên DXF hiện tại.
  - Tên block COM ≠ tên block DXF: COM thấy tên ngắn (`sat hop 50x50`, `khe`…), DXF thấy tên dài kiểu Revit + block động ẩn danh `*Uxxxx` (69 block thép hộp, 6 khe, 4 opda, 1 nẹp). Block gốc không có INSERT trực tiếp — chỉ tồn tại qua `*U`. Muốn đếm phải phân loại `*U` theo dấu hiệu hình học (số LWPOLYLINE/WIPEOUT/HATCH + cạnh dài nhất), không theo tên.
  - **Thép hộp 50×50: 50 cây trong 4 view (V0 15, V1 16, V2 15, V3 4), dài mỗi cây 2900 → tổng 145,0 m** (13/50 có đường đứng 2900 đúng vị trí X trên mặt đứng cặp; 37/50 không có — bị che sau kính/chỉ vẽ ở mặt bằng). Chưa quy kg — bề dày thành ống không có trong block. COM 30/11 đếm 57 (cửa sổ chọn, trước khi dàn lại trang).
  - **Chiều cao vách C1: 3000 đã kiểm chứng** — hồi dọc phải đỉnh mặt đứng C2 (X=342560, đỉnh −517014,3 ≈ đỉnh mặt đứng −517008,3), KHÔNG phải 2200 theo cửa như từng nghi ngờ.
  - **Kính 1100×2900: nguồn "C2/C4/C6/C8" là SAI → chỉ C4 (6) + C6 (3)** = 9 tấm = 28,71 m² (COM dimplan 160/160 + materials1825 khớp nhau; DXF không mâu thuẫn — tổng đoạn con = 1101,2 ở C4).
  - **Nẹp 22 cây × 2900 = 63,8 m; khe 22 cây × 2900 = 63,8 m; opda rs 12 tấm 1100×2900 = 38,28 m²** (COM cũ: 17/21/9 — DXF hiện tại 22/22/12). Vật liệu nẹp/khe/opda vẫn chưa xác định (chỉ biết mặt cắt).
  - **FP_1/2/3 + SOLID + AR-RROOF: vật liệu thật vẫn KHÔNG xác định được từ file** — pattern tự đặt, không có .pat trong DWG, không có TEXT nào ghi tên vật liệu gần hatch; chỉ đo được vị trí + diện tích (FP_1 5 cái/2,45 m², FP_2 5 cái/0,421 m², FP_3 15 cái/6,17 m², SOLID mặt đứng 16 cái/2,684 m² ở dải chân 100, AR-RROOF 2 hatch/6,542 m² ở vùng mái). Cần user cho legend vật liệu hoặc file .pat.
  - Chiều dài thanh đứng = 2900 (thân mặt đứng), không phải 3000 — mọi đường đứng khe/nẹp/opda/thép đều cao 2900; nếu thanh chạy suốt xuống sàn thì cộng 100 → 3000 (thép lúc đó 150,0 m).
  - HATCH trong DXF LibreDWG là EdgePath (không có `vertices`, chỉ có `edges`; `LineEdge` không có `.dxftype()`). Diện tích shoelace trên đầu/cuối cạnh — hatch có arc sẽ thiếu diện tích (xấp xỉ dây cung).
- Quy tắc thêm/sửa: `research/lobby-unverified-measurements.md` (mới, 9910 byte — bảng 11 mục + ghi chú phương pháp); `data/examples/lobby-takeoff-1825.json` cập nhật 6 dòng (21.03 unverified→measured; 23.01 nguồn kính sửa C4/C6; 25.01 thép 57 cái→145,0 m; nẹp 17 cái→63,8 m; khe 21 cái→63,8 m; opda 9 cái→38,28 m²) + `data/examples/lobby-boq-1825.csv` chạy lại bằng `takeoff.py` (26 dòng: **17 đo được, 3 mới đếm, 6 chưa kiểm chứng**, 0 thiếu dữ liệu — trước đây 12/7/7); `data/measurement-rules.json` → partition (cao hồi dọc C1 3000 đã kiểm chứng) + glass (nguồn C4/C6); `data/examples/lobby-takeoff-drawing.md` §6–§7 cập nhật số đo mới.
- Kiểm chứng: đo trực tiếp từ DXF bằng ezdxf (block definition + INSERT + HATCH + đường đứng mặt đứng cặp); 2 subagent đo trước đó chết do daemon restart (không ghi được gì) — parent đo trực tiếp nốt, ghi dần vào file sau từng mục. Số lượng COM vs DXF chênh nhau ở mọi mục (do user sửa bản vẽ khi dàn lại trang + biên cửa sổ chọn) — số DXF (bản vẽ hiện tại 01/12) làm chuẩn, số COM giữ lại để đối chiếu.
- Trạng thái: đã áp dụng (v0.2.0).
