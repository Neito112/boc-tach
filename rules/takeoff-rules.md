# Quy tắc bóc tách theo đối tượng — kiến trúc / nội thất

> Bản rút gọn cho người dùng. Bản máy đọc đầy đủ: `../data/measurement-rules.json`.
> Mỗi quy tắc ghi rõ nguồn. "Thực hành chung" = chưa trích được điều khoản gốc — dùng với lưu ý đó.
> Ngày: 2026-11-30 · Phiên bản gói: 0.1.0.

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

- **Không tìm thấy TCVN nào quy định phương pháp đo bóc** — kết luận "VN không có TCVN đo bóc, chỉ có thông tư BXD" mới dựa trên tra cứu không ra; cần đối chiếu danh mục TCVN để khẳng định tuyệt đối.
- Ngưỡng trừ lỗ NRM2 theo từng work section chi tiết + quy tắc đo kính (§27)/nội thất (§32)/ốp (§21) — cần bản NRM2 gốc (trả phí RICS); nguồn thứ cấp chỉ thống nhất ở mức tổng quát.
- Nội dung sửa đổi TT 60/2025 với phần đo bóc — chưa đọc kỹ VBHN 37/2026.
