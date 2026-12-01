# Quy tắc bóc tách theo đối tượng — kiến trúc / nội thất

> Bản rút gọn cho người dùng. Bản máy đọc đầy đủ: `../data/measurement-rules.json`.
> Mỗi quy tắc ghi rõ nguồn. "Thực hành chung" = chưa trích được điều khoản gốc — dùng với lưu ý đó.
> Ngày: 2026-12-01 · Phiên bản gói: 0.2.0.

## 0. Khung pháp lý hiện hành — ĐỌC TRƯỚC (thay đổi 01/7/2026)

| Nội dung | Chi tiết |
|---|---|
| **Hết hiệu lực 01/7/2026** | Toàn bộ khung 2021: NĐ 15/06/10/2021, TT 11/12/13/2021/TT-BXD (trong đó TT 13/2021 Phụ lục VI là gốc đo bóc cũ của gói này). |
| **Hiện hành** | Luật 135/2025/QH15 + NĐ 206/207/210/217/2026/NĐ-CP + TT 36/37/38/2026/TT-BXD + **QĐ 1041/QĐ-BXD** (26/6/2026, Hướng dẫn xác định khối lượng công trình). |
| **Thuật ngữ** | "Đo bóc khối lượng" → **"xác định khối lượng công trình"**. |
| **QĐ 1041 là gì** | Hướng dẫn mức **tham khảo**, không phải văn bản quy phạm — được làm khác nhưng phải giải trình được. QĐ 1041 chỉ còn 6 nguyên tắc + giai đoạn hình thành chi phí + loại khối lượng; **không còn quy tắc đo chi tiết theo từng công tác** (§5.x TT 13 cũ). |
| **Vậy §5.x TT 13 trong gói này?** | Giữ lại làm **tham chiếu lịch sử / thực hành** — vẫn là cách đo đang dùng trên thị trường. Không trình bày như quy định đang bắt buộc. Khi hợp đồng/hồ sơ mời thầu quy định khác thì theo hợp đồng. |
| **BIM/phần mềm** | Khối lượng trích từ BIM/phần mềm đạt yêu cầu thì DÙNG ĐƯỢC, không bắt buộc đo lại thủ công từ 2D (điều kiện: đã kiểm tra/rà soát, đủ thông tin, truy xuất được). |
| **Chi tiết** | `research/construction-dossier.md` (§1 khung pháp lý, §1.3 độ sâu theo giai đoạn, §6 chỗ chưa chắc chắn). |

## 0. Nguyên tắc chung (áp mọi hạng mục)

| # | Nguyên tắc | Nguồn |
|---|---|---|
| 0.1 | Đo **net, tại vị trí lắp đặt** — không cộng hao hụt, cắt vụn, chồng mí. Hao hụt nằm trong đơn giá. | Thực hành RICS/NRM2 |
| 0.2 | **VN:** kết quả thập phân lấy **3 số sau dấu phẩy**. **NRM2:** kích thước thô làm tròn tới 10 mm; khối lượng cuối làm tròn tới số nguyên. | TT 13/2021 Phụ lục VI; RICS NRM2 |
| 0.3 | Thứ tự ghi kích thước: **dài → rộng → cao (hoặc dày)**. | IS 1200 / thực hành chung |
| 0.4 | Ngưỡng trừ lỗ nhỏ chỉ áp cho lỗ nằm hoàn toàn trong diện tích đo; **lỗ ở mép luôn trừ**, bất kể nhỏ. | Thực hành chung |
| 0.5 | **Chuỗi đo đóng kín thì tổng để dạng tham chiếu `(…)`** — không đóng kín chuỗi (ISO 129-1). | ISO 129-1:2018 |
| 0.6 | Ghi rõ nguồn số liệu: số hiệu + revision bản vẽ, ngày phát hành, vùng đo, giả định; giữ lại công thức tính. | TT 13/2021 §I.5, §1.4c |
| 0.7 | **Chủ thể bóc tách xác định bằng HỆ LAYER, không phải bằng cái nổi bật nhất mắt.** Tên layer giống nhau chưa chắc cùng loại (bẫy tên). | Thực hành Lobby 2026-11-30 |
| 0.8 | **Không có selection / không xác định được chủ thể thì KHÔNG đoán** — hỏi user hoặc ghi "chưa có dữ liệu". | Thực hành Lobby 2026-11-30 |

## 1. Ngưỡng trừ lỗ — VN vs NRM2

| Hạng mục | VN — TT 13/2021 Phụ lục VI | NRM2 |
|---|---|---|
| Xây (gạch/đá) | Không trừ lỗ < **0,25 m²** (§5.3) | Không trừ lỗ ≤ **0,50 m²** |
| Bê tông | Không trừ lỗ rỗng < **0,1 m³**; không trừ cốt thép < 2% (§5.4) | Không trừ lỗ < **0,05 m³** |
| Ván khuôn | Không trừ lỗ < **1 m²** (§5.5) | Không trừ lỗ < **5 m²** (chỉ ván khuôn — hay bị trích nhầm sang xây/hoàn thiện) |
| Hoàn thiện (trát/ốp/lát/sơn) | Không trừ lỗ < **0,25 m²** (§5.13a) | Không trừ lỗ ≤ **1,00 m²** |
| Kết cấu gỗ | Không trừ lỗ < **0,25 m²** (§5.12) | — |
| Kết cấu thép | Tính cả khoét lỗ/rãnh mỗi lỗ < **0,1 m²** (§5.11) | — |

## 2. Quy tắc theo đối tượng

| Đối tượng | Đơn vị | Đo thế nào | Nguồn |
|---|---|---|---|
| Tường xây | m³ (VN) / m² kèm dày (NRM2) | Dài × cao × dày (dày = khối xây không gồm trát/ốp) | TT 13/2021 §5.3; NRM2 §14 |
| Vách ngăn | m² | Dài × cao × số lớp tấm 2 mặt; vách chống cháy đo cao tới kết cấu; vách xiên đo theo hướng vách (aligned), dày đo vuông góc | TT 13/2021 §5.13a; NRM2 §20 |
| Cửa đi / cửa sổ | cái (bộ) | Đếm theo bộ; kích thước lấy từ door/window schedule | TT 13/2021 §5.13d; NRM2 §23–24 |
| Ốp tường / ốp cột | m²; m (chỉ/phào) | Diện tích bề mặt tiếp xúc nền kết cấu, gồm gờ/góc; ốp cột = chu vi × cao; mối/chỉ đo riêng theo m | TT 13/2021 §5.13c |
| Sàn | m²; m (len/nẹp) | Diện tích net từng phòng tới mặt trong tường; đóng phòng tại tim cửa | NRM2 §28 |
| Trần | m²; m (khung/nẹp) | Bằng diện tích sàn phòng; giật cấp/bulkhead đo riêng; cao độ lấy từ mặt cắt | TT 13/2021 §5.13đ; NRM2 §30 |
| Trát / bả / sơn | m² | Chu vi × cao; sơn ống = dài × chu vi; diện tích báo giá ≠ diện tích mua sơn | TT 13/2021 §5.13b,g; NRM2 §29 |
| Lan can / tay vịn | m (trên dốc) | Chiều dài phát triển trên dốc, không đo hình chiếu bằng | NRM2 §25 |
| Cầu thang | cái / m³+m²+kg | Thang bộ → đếm cái; thang BTCT tại chỗ → tách bê tông/ván khuôn/cốt thép | NRM2 §25 |
| Đồ nội thất | cái; m; m² | Đếm bộ kèm kích thước phủ bì (W×D×H) + vật liệu | NRM2 §32 |
| Kính | m²; m (khung/nẹp) | Diện tích tấm phủ bì; khung tính riêng | NRM2 §27 |
| Đá ốp / lát | m²; m (bếp/bậc/chỉ) | Ốp/lát theo m²; mặt bếp/bậc/chỉ theo m dài | TT 13/2021 §5.13 |
| Kim loại | kg/tấn; m; m² | Kết cấu thép tính kg, gồm bu lông, không gồm bu lông gá tạm | TT 13/2021 §5.11 |
| Len / phào / chỉ | m | Dài chạy dọc chân tường; trừ đoạn qua cửa | NRM2 §28/§29 |
| Bê tông | m³ | Dài × rộng × cao/dày | TT 13/2021 §5.4 |
| Ván khuôn | m² | Diện tích tiếp xúc bê tông | TT 13/2021 §5.5 |

## 3. Quy trình làm việc khi bóc (TT 13/2021 §2)

1. Nghiên cứu + kiểm tra bản vẽ, tài liệu kèm theo; hỏi thiết kế chỗ chưa rõ.
2. Lập Bảng chi tiết khối lượng: liệt kê công việc → chia thành công tác cụ thể; tên + đơn vị khớp mã định mức.
3. Đo từng phòng (room-by-room): 1 dòng/phòng — diện tích sàn, chu vi, cao trần, lỗ cửa/sổ, mã hoàn thiện từ finish schedule — rồi cộng dồn theo loại hoàn thiện.
4. Đọc schedule trước, đo sau: room finish schedule, partition type schedule, door schedule, hardware schedule.
5. Tổng hợp vào Bảng tổng hợp khối lượng sau khi làm tròn; rà soát đủ danh mục, đúng tên/đơn vị/diễn giải.
6. Ghi rõ nguồn số liệu (số hiệu bản vẽ, revision, phần mềm nào thống kê — nếu dùng số liệu phần mềm/BIM thì ghi rõ cách xác định + kiểm tra lại).

## 4. Phân nhóm BOQ (khuyến nghị cho nội thất)

Phân nhóm 2 cấp — cấp 1 theo **khu vực/tầng/phòng**, cấp 2 theo **trade** (NRM2 §20–32: vách, ốp, mộc, cửa, kính, hoàn thiện, trang trí, trần treo, nội thất rời). Preliminaries + Provisional sums + Summary để riêng đầu/cuối. Thứ tự trong BOQ theo NRM2: khối (m³) → diện tích (m²) → dài (m) → đếm (cái) → trọn gói.

## 5. Chỗ chưa chắc chắn (cần kiểm chứng thêm)

- **Không tìm thấy TCVN nào quy định phương pháp đo bóc** — kết luận "VN không có TCVN đo bóc, chỉ có thông tư/hướng dẫn BXD" mới dựa trên tra cứu không ra; cần đối chiếu danh mục TCVN để khẳng định tuyệt đối. (Đã tra lại 2026-12-01: vẫn đứng — đo bóc do thông tư/hướng dẫn BXD quy định, nay là QĐ 1041 mức tham khảo; xem `research/construction-dossier.md` §5.)
- Ngưỡng trừ lỗ NRM2 theo từng work section chi tiết + quy tắc đo kính (§27)/nội thất (§32)/ốp (§21) — cần bản NRM2 gốc (trả phí RICS); nguồn thứ cấp chỉ thống nhất ở mức tổng quát.
- Nội dung sửa đổi TT 60/2025 với phần đo bóc — chưa đọc kỹ VBHN 37/2026.
- **% sai số cho phép** của khối lượng theo từng giai đoạn: không tìm thấy trong QĐ 1041, TT 36/37/38/2026, NĐ 206/207/2026 qua nguồn mở — không tự đặt % sai số; có thể % chỉ tồn tại trong hợp đồng/thuyết minh dự án.
- Tỷ lệ hao hụt gạch ốp/lát, đá, sơn, gỗ, kính, thạch cao, MEP: **chưa tra được** từ Phụ lục VII gốc — xem `data/wastage.csv` (mục `not_found`) + cách kiểm chứng.
- Quy tắc đo chi tiết theo công tác **sau 01/7/2026**: QĐ 1041 bỏ trục công tác; chưa rõ quy tắc §5.x cũ được thay bằng gì hay để hợp đồng/thực hành tự thỏa thuận — theo dõi hướng dẫn tiếp theo của BXD.
- ~~Chiều cao vách C1 (hồi dọc/mảnh bắc có thể chỉ cao 2200 theo cửa)~~ — **ĐÃ KIỂM CHỨNG 2026-12-01: cao 3000** (đỉnh mặt đứng C2), xem `research/lobby-unverified-measurements.md`.
- ~~Thép hộp 50×50 / nẹp / khe / opda rs: chưa có chiều dài từng cây~~ — **ĐÃ ĐO 2026-12-01: thép 50 cây × 2900 = 145,0 m; nẹp/khe 22 cây × 2900 = 63,8 m mỗi loại; opda 12 tấm 1100×2900 = 38,28 m²** (xem `research/lobby-unverified-measurements.md`). Còn thiếu: bề dày thành ống thép (chưa quy kg), vật liệu nẹp/khe/opda.
- ~~Nguồn kính ghi "C2/C4/C6/C8"~~ — **ĐÃ SỬA 2026-12-01: chỉ C4 (6) + C6 (3)** = 9 tấm.
- FP_1/2/3 + SOLID + AR-RROOF: vật liệu thật **vẫn chưa xác định** (đã đo lại vị trí + diện tích bằng DXF 01/12 — xem `research/lobby-unverified-measurements.md`; cần user cho legend vật liệu hoặc file .pat).

## 6. Kỹ thuật vẽ hồ sơ bóc tách (bản vẽ đo bóc vẽ ra sao, không chỉ tính số)

> Chi tiết đầy đủ + nguồn: `research/takeoff-drawing-technique.md`. Ví dụ Lobby: `data/examples/lobby-takeoff-drawing.md`.
> Lưu ý pháp lý: TT 13/2021 Phụ lục VI §II.1.1 **KHÔNG bắt buộc** phải có "bản vẽ đo bóc" riêng — hồ sơ chỉ gồm 2 bảng + bảng thống kê (nếu có). Liên kết bắt buộc duy nhất là cột (2) "Ký hiệu bản vẽ" trong mẫu Bảng chi tiết (§III) + §II.1.4c (ký hiệu phải khớp bản vẽ thiết kế). Bản vẽ đo bóc (tô màu/hatch/markup/sketch) là **thực hành nghề nghiệp để truy vết/kiểm tra được**, không phải yêu cầu quy phạm. VN không có TCVN riêng cho "bản vẽ bóc tách".

### 6.1. Bản vẽ đo bóc (markup)

| # | Cách làm |
|---|---|
| 6.1.1 | Làm trên **bản sao**, giữ bản gốc nguyên; markup trên layer/file riêng. |
| 6.1.2 | Mỗi dòng BOQ = **1 màu/hatch riêng** trên bản vẽ. |
| 6.1.3 | Tag/bubble chứa mã BOQ, đặt bằng leader trỏ đúng vùng đo; mã tag trùng mã cột (3) Bảng chi tiết. |
| 6.1.4 | **Legend màu/hatch ↔ mã BOQ ↔ tên hạng mục ↔ đơn vị trên từng tờ**; ghi số hiệu + revision bản vẽ, vùng đo, ngày đo. |
| 6.1.5 | Dim đo bóc trên layer dim riêng; chuỗi đo đóng kín thì tổng để dạng tham chiếu `(…)` (ISO 129-1). |

### 6.2. Hình vẽ tính toán (sketch đo)

| # | Cách làm |
|---|---|
| 6.2.1 | Hình chữ nhật ghi dài × rộng; hình phức tạp **chia nhỏ thành hình chuẩn rồi cộng/trừ**, mỗi phần đánh số. |
| 6.2.2 | Trừ lỗ ghi rõ từng lỗ (vị trí + kích thước). Công thức viết ngay cạnh hình. |
| 6.2.3 | Số đo giả định đánh dấu riêng (không trộn với số đo thật). |
| 6.2.4 | Ví dụ (ISBM): tường 6×3 trừ cửa/sổ = 13,71 m² — mỗi phần trừ đều ghi rõ. |

### 6.3. Liên kết BOQ ↔ bản vẽ

| # | Cách làm |
|---|---|
| 6.3.1 | Cột (2) "Ký hiệu bản vẽ" trong Bảng chi tiết là **bắt buộc** (TT 13/2021 §III — lịch sử); mã tag trên bản vẽ trùng mã cột (3). |
| 6.3.2 | Cột (7) ghi công thức tính + cột (10) ghi vị trí (tầng/phòng/trục). |
| 6.3.3 | Truy vết được **2 chiều**: dòng BOQ → vùng vẽ, vùng vẽ → dòng BOQ. Kiểm tra bằng đối chiếu tổng dài ↔ chu vi mặt bằng, số cửa ↔ door schedule, diện tích sàn ↔ room schedule. |

### 6.4. Chuẩn trình bày

| Nội dung | Chuẩn (tên + số hiệu đã xác minh; điều khoản cụ thể chưa tra được) |
|---|---|
| Nét vẽ, đường nét | TCVN 8-1:2015 (= ISO 128-1:2003); TCVN 8-20:2002 (= ISO 128-20, nét 0,13–2 mm) |
| Ghi kích thước | TCVN 7583-1:2006 (= ISO 129-1:2004; ISO nay có bản 2018); TCVN 7284/7285/7286 |
| Ký hiệu trục, đường nét | TCVN 5570:2012; khung tên TCVN 5571:2012; ký hiệu bộ phận nhà TCVN 4614:2012; ký hiệu trục TCVN 4607:2012; ký hiệu cửa/cầu thang TCVN 4608:2012 |
| Text/chữ | TCVN 8-24 (chữ viết trên bản vẽ); chiều cao chữ 2,5 / 3,5 / 5 / 7 mm (ISO 3098) |
| Hatch vật liệu | Chưa tìm thấy TCVN quy định mẫu hatch (AR-CONC, WOOD8…) — pattern hatch là quy ước AutoCAD; mặt cắt theo ISO 128-50 |

### 6.5. Quy tắc riêng cho bản vẽ Lobby (rút từ thực hành thật)

| # | Quy tắc |
|---|---|
| 6.5.1 | Vách đo = layer nét cắt (`HX-NT-NetCat` xanh lá 0,35), không đo tường XD cam (`HX-XD-TUONG`). |
| 6.5.2 | Dim chuỗi + tổng tham chiếu `(…)`; cao vách lấy từ mặt đứng cùng cụm khi mặt bằng không ghi (đế 100 + thân 2900 = 3000; hồi dọc C1 đã kiểm chứng 3000 bằng DXF 01/12). |
| 6.5.3 | Kính: module 1100, khe 100, nẹp 20 gộp vào module (không dim riêng); 9 tấm chỉ ở C4 (6) + C6 (3). |
| 6.5.4 | Hatch chưa xác định vật liệu (FP_1/2/3, SOLID, AR-RROOF) thì chỉ ghi mã pattern + diện tích + dấu `?` — không gán tên vật liệu. |

## 7. Kết cấu + MEP cơ bản (liên quan nội thất — đủ đưa vào BOQ hồ sơ thi công)

> Nguồn: TT 13/2021 Phụ lục VI §5 (lịch sử — hết hiệu lực 01/7/2026) + NRM2; QĐ 1041 hiện hành không còn quy tắc chi tiết theo công tác. Dùng làm quy tắc thực hành; khi hợp đồng quy định khác thì theo hợp đồng. Chi tiết: `research/construction-dossier.md` §4.

| Hạng mục | Đơn vị | Đo thế nào | Nguồn |
|---|---|---|---|
| Đào, đắp | m³ | Phân loại theo cấp đất/đá, độ sâu, bề rộng hố, biện pháp (thủ công/cơ giới); không tính thêm nở rời/co ngót/hao hụt; không tính riêng khối lượng khác cấp < 1 m³ | TT 13 §5.2 (lịch sử) |
| Bê tông | m³ | Phân loại theo mác, bộ phận; không trừ cốt thép < 2%, dây buộc, bản mã; không trừ lỗ < 0,1 m³; giao cột–dầm cùng mác tính vào dầm | TT 13 §5.4 (lịch sử) |
| Ván khuôn | m² | Diện tích tiếp xúc bê tông; không trừ lỗ < 1 m² (VN) / < 5 m² (NRM2) | TT 13 §5.5 (lịch sử) |
| Cốt thép | kg/tấn | Phân loại theo loại/mác/nhóm/**đường kính**/bộ phận; gồm nối chồng, nối ren, nối ống, con kê, thép biện pháp; trọng lượng theo ĐK danh nghĩa; **chiều dài neo/nối lấy theo thiết kế + TCVN 5574, không tự đặt** | TT 13 §5.6 (lịch sử); TCVN 5574:2012 |
| Cọc | cái/m | Phân loại theo vật liệu, kích thước, biện pháp (đóng/ép), độ sâu; sâu đo dọc trục từ mặt đất tới mũi cọc | TT 13 §5.7 (lịch sử) |
| Kết cấu thép | kg/tấn | Khối lượng thanh/tấm tạo thành; gồm nối chồng, cắt xiên/vát, khoét lỗ < 0,1 m², bu lông; không gồm bu lông gá tạm | TT 13 §5.11 (lịch sử) |
| Kết cấu gỗ | m³/m² | Phân loại theo nhóm gỗ, bộ phận, kích thước, liên kết; gồm mối nối/ghép; sàn/vách/trần gỗ không trừ lỗ < 0,25 m² | TT 13 §5.12 (lịch sử) |
| Chống thấm | m²; cái | m² bề mặt × số lớp (màng khò/tự dính/sơn quét) + cổ ống/phễu (cái); **chưa có mục riêng trong PL VI — thực hành chung, chưa có điều khoản trích dẫn** | Thực hành chung |
| Đường ống | m | Dài dọc **đường trung tâm ống**; ống cấp/thoát đo gồm phụ kiện + van; ống thoát (mưa/bẩn) không tính phần hố ga chiếm chỗ | TT 13 §5.10 (lịch sử) |
| Điện | m; cái | Ống luồn dây (m + hộp nối), dây/cáp (m theo tiết diện + số lõi), tủ (cái), ổ cắm/công tắc/đèn/aptomat (cái) | TT 13 §5.14 (mức chung, lịch sử) + thực hành chung |
| Cấp thoát nước | m; cái/bộ | Ống (m theo §5.10), van/khóa (cái), thiết bị vệ sinh (cái/bộ), phễu thu sàn (cái), bể/hố ga (cái/m³) | TT 13 §5.10 + §5.14–5.15 (lịch sử) |
| HVAC | m² (ống gió); m; cái | Ống gió = chu vi × dài (m² tôn, theo tiết diện/vật liệu/cách nhiệt); miệng gió (cái); VRV/multi, quạt (cái/bộ); ống đồng + bảo ôn (m); nước ngưng (m). **Chưa có điều khoản VN trích dẫn** — căn cứ NRM2 §38 | NRM2 §38 + thực hành chung |
| Lắp đặt thiết bị | cái/bộ/hệ | Theo loại thiết bị/tổ hợp/hệ thống, modul, liên kết; gồm phụ kiện hoàn thiện tại chỗ + thiết bị kiểm tra/chạy thử/vận hành tạm | TT 13 §5.15 (lịch sử) |
| Giàn giáo | m² | Gồm lắp + tháo; ngoài theo hình chiếu đứng mặt ngoài; trong theo hình chiếu bằng, chỉ tính khi cao > 3,6 m (gốc 3,6 m, mỗi +1,2 m thêm 1 lớp, tăng chưa đủ 0,6 m không tính) | TT 13 §5.16 (lịch sử) |

### 7.1. Hao hụt + đặt mua vật liệu

| # | Quy tắc |
|---|---|
| 7.1.1 | Khối lượng đo là **net** (không cộng hao hụt). Lượng đặt mua = lượng thành phẩm ÷ (1 − h), h tính trên đầu vào. |
| 7.1.2 | Định mức sử dụng vật liệu (PL VII TT 38/2026) **đã gồm hao hụt khâu thi công — không cộng thêm một lần nữa**. |
| 7.1.3 | Tỷ lệ hao hụt tra được (thi công, PL VII TT 38/2026 mục 21.1000 — **độ tin cậy trung bình**, 2 nguồn thứ cấp trùng nhau, chưa đối chiếu PDF gốc): xi măng 1,0% (21.1135), cát vàng 2,0% (21.1010), đá 1×2 3,0%, thép tròn 2,0% (21.1105), gạch nung 1,5% (21.1048), vữa bê tông 1,5% (bơm) / 2,5% (thủ công, 21.2000), trung chuyển 0,5–2%/lần (21.3000). Chi tiết + định mức sử dụng (B20, M75, tường gạch, trát): `data/wastage.csv`. |
| 7.1.4 | Chưa tra được hao hụt: gạch ốp/lát, đá, sơn, gỗ, kính, thạch cao, MEP — xem `data/wastage.csv` (mục `not_found`) + cách kiểm chứng. Khi đưa vào hồ sơ thanh toán/quyết toán phải đối chiếu văn bản gốc PL VII TT 38/2026. |

### 7.2. Vòng đời hồ sơ — bóc tách theo giai đoạn

| Giai đoạn | Độ sâu bóc tách |
|---|---|
| Sơ bộ tổng mức đầu tư | Chỉ mức quy mô: diện tích sàn, chiều dài tuyến, công suất. |
| Thiết kế cơ sở → Tổng mức đầu tư | Theo bộ phận công trình + hệ thống kỹ thuật (chưa tới từng công tác). |
| Thiết kế kỹ thuật → Dự toán | Tới từng công tác xây dựng (chi tiết nhất). |
| Thiết kế bản vẽ thi công → Dự toán / đấu thầu | Tới từng công tác + chi tiết bộ phận (khung/nẹp/phụ kiện cửa, hệ trần, modul MEP…); tên + đơn vị khớp mã định mức TT 38/2026. |
| Thi công / hoàn công | Đo lại khối lượng thực tế đã nghiệm thu (nghiệm thu hạng mục ≤ 24h theo NĐ 207/2026 Điều 22; thanh toán: trọn gói không cần xác nhận khối lượng chi tiết, đơn giá trả theo khối lượng thực tế nghiệm thu). |
| Không có % sai số cho phép nào được quy định trong văn bản tra được — không tự đặt. |
