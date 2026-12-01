# Hồ sơ thi công VN — Nghiên cứu phục vụ bóc tách (boc-tach)

> Ngày nghiên cứu: 2026-12-01. Tiếng Việt, dạng bảng, ngắn gọn.
> Quy ước: chỉ ghi số tra được từ nguồn mở; số không tra được ghi **"chưa tra được"** + nguồn cần tra. Không bịa số.
> Tài liệu này **không** thay thế văn bản gốc; hồ sơ thật phải đối chiếu toàn văn trước khi áp dụng.

## 0. CẢNH BÁO QUAN TRỌNG — Khung pháp lý đã thay đổi từ 01/7/2026

Toàn bộ văn bản 2021 nêu trong đề bài (NĐ 15/2021, NĐ 06/2021, NĐ 10/2021, TT 11/2021, TT 12/2021, TT 13/2021) **đã hết hiệu lực từ 01/7/2026**, cùng Luật Xây dựng 135/2025/QH15. Gói boc-tach hiện tại (`research/standards-and-methods.md`) vẫn viện dẫn khung 2021 — **cần cập nhật**. Bảng đối chiếu:

| Văn bản cũ (hết hiệu lực 01/7/2026) | Văn bản mới (hiệu lực 01/7/2026) | Nguồn |
|---|---|---|
| Luật Xây dựng 50/2014/QH13 (sửa đổi 2020) | Luật Xây dựng **135/2025/QH15** (10/12/2025) | https://www.vietnam.vn/bo-chung-chi-nang-luc-doanh-nghiep-rut-ngan-cap-phep-xay-dung-con-7-ngay |
| NĐ 15/2021/NĐ-CP (quản lý dự án ĐTXD) | NĐ **217/2026/NĐ-CP** (19/6/2026, quản lý hoạt động xây dựng) | https://thuvienphapluat.vn/chinh-sach-phap-luat-moi/vn/ho-tro-phap-luat/chinh-sach-moi/115882/quy-dinh-chung-ve-thiet-ke-xay-dung-tu-01-7-2026-theo-nghi-dinh-217-2026 |
| NĐ 06/2021/NĐ-CP (chất lượng, thi công, bảo trì) | NĐ **207/2026/NĐ-CP** (15/6/2026; 5 chương, 54 điều, 11 phụ lục); TT 32/2026/TT-BXD (22/6/2026) hướng dẫn chi tiết | https://nclighting.vn/nghiem-thu-cot-den-chieu-sang/ — https://baomoi.com/hoan-thien-phap-luat-ve-quan-ly-chat-luong-thi-cong-va-bao-tri-cong-trinh-xay-dung-c55492405.epi |
| NĐ 10/2021/NĐ-CP (quản lý chi phí ĐTXD) | NĐ **206/2026/NĐ-CP** (15/6/2026, quản lý chi phí); NĐ **193/2026/NĐ-CP** (quyết toán vốn đầu tư); NĐ **210/2026/NĐ-CP** (hợp đồng xây dựng) | https://thuvienphapluat.vn/van-ban/Xay-dung-Do-thi/Nghi-dinh-206-2026-ND-CP-huong-dan-quan-ly-chi-phi-dau-tu-xay-dung-457659.aspx — https://baodauthau.vn/khung-phap-ly-dinh-hinh-san-choi-moi-cho-nha-thau-post203682.html |
| TT 11/2021/TT-BXD (xác định & quản lý chi phí) | TT **36/2026/TT-BXD** (26/6/2026; Điều 16 bãi bỏ TT 11/2021, TT 14/2023) | https://cpxd.vn/van-ban/2026-36-tt-bxd |
| TT 12/2021/TT-BXD (định mức xây dựng) | TT **38/2026/TT-BXD** (26/6/2026; thay TT 12/2021, TT 09/2024, TT 08/2025, Điều 2 TT 60/2025) | https://thuvienphapluat.vn/phap-luat-nha-dat/thong-tu-382026ttbxd-ban-hanh-dinh-muc-xay-dung-tu-172026-moi-nhat-17210.html |
| TT 13/2021/TT-BXD (chỉ tiêu KTKT + đo bóc; Phụ lục VI là gốc đo bóc cũ) | **Tách đôi:** TT **37/2026/TT-BXD** (26/6/2026, giữ phần chỉ tiêu KTKT; Điều 4 thay TT 13/2021) + **QĐ 1041/QĐ-BXD** (26/6/2026, công bố Hướng dẫn xác định khối lượng công trình — mức **tham khảo**, không phải văn bản quy phạm) | https://truongtao.com.vn/xac-dinh-khoi-luong-cong-trinh/ — https://truongtao.com.vn/thong-tu-37-2026-thay-thong-tu-13-2021/ |
| NĐ 37/2015/NĐ-CP (hợp đồng XD; Điều 19, 20, 37 về thanh toán/điều chỉnh KL) | NĐ **210/2026/NĐ-CP** (hợp đồng xây dựng) — điều khoản tương ứng **chưa tra** (xem §6) | https://www.vietnam.vn/bo-chung-chi-nang-luc-doanh-nghiep-rut-ngan-cap-phep-xay-dung-con-7-ngay |
| Định mức cũ ban hành trước 01/7/2026 | Tiếp tục áp dụng đến khi rà soát/ban hành mới (NĐ 206/2026, Điều 36 khoản 7) | https://gemaipm.com/blog/quan-ly-vat-tu-cong-truong-nhap-xuat-kiem-ke.html |

**Hệ quả cho bóc tách:** thuật ngữ đổi từ "đo bóc khối lượng" → **"xác định khối lượng công trình"**; quy tắc đo chi tiết theo từng công tác (§5.x Phụ lục VI TT 13/2021) **không còn trong văn bản hiện hành** — QĐ 1041 chỉ dừng ở nguyên tắc + giai đoạn + loại khối lượng, không quy định chi tiết từng công tác (xem §1.3, §6). Trong file này, các §5.x của TT 13/2021 được trích làm **tham chiếu lịch sử/thực hành** (vẫn là cách đo đang dùng trên thị trường), ghi rõ trạng thái hết hiệu lực, không trình bày như quy định đang bắt buộc.

---

## 1. HỒ SƠ THI CÔNG VN GỒM NHỮNG GÌ

### 1.1. Thành phần hồ sơ

| Thành phần | Nội dung | Căn cứ |
|---|---|---|
| Hồ sơ thiết kế xây dựng | Thuyết minh thiết kế, bản tính, các bản vẽ thiết kế, tài liệu khảo sát liên quan, dự toán xây dựng, chỉ dẫn kỹ thuật, quy trình bảo trì (nếu có) | NĐ 15/2021, Điều 33 (nay: NĐ 217/2026, Điều 19–23 quy định nội dung hồ sơ từng loại thiết kế — số điều cụ thể từng loại **chưa tra**) — https://accgroup.vn/dieu-32-nghi-dinh-15-2021 |
| Thiết kế bản vẽ thi công (TKBVTC) | Bản vẽ + thuyết minh + chỉ dẫn kỹ thuật + dự toán đủ chi tiết để thi công, nghiệm thu; do tổ chức tư vấn thiết kế hoặc nhà thầu thi công lập cho toàn bộ / từng hạng mục / từng giai đoạn theo yêu cầu chủ đầu tư | NĐ 15/2021, Điều 78 (tóm tắt) — https://kinhtedothi.vn/giam-quy-trinh-tham-dinh-thiet-ke-xay-dung-go-kho-cho-doanh-nghiep.html |
| Dự toán / BOQ | Khối lượng × đơn giá theo định mức (nay TT 38/2026) + chi phí QLDA, tư vấn, khác, dự phòng; dự toán gói thầu thi công gồm chi phí xây dựng + dự phòng (khối lượng phát sinh + trượt giá) | TT 11/2021, Điều 4 (nay TT 36/2026) — https://www.vcci.com.vn/legal-document/thong-tu-112021tt-bxd-huong-dan-noi-dung-xac-dinh-va-quan-ly-chi-phi-dau-tu-xay-dung |
| Biện pháp thi công | Biện pháp tổ chức thi công, an toàn, tiến độ; nhà thầu lập, chủ đầu tư chấp thuận (số điều khoản cụ thể **chưa tra được** — xem §6) | Thực hành chung — chưa có điều khoản trích dẫn |
| Nhật ký thi công | Ghi chép hàng ngày quá trình thi công; mẫu tại Phụ lục IIa NĐ 06/2021 (nay NĐ 207/2026 — số phụ lục mới **chưa tra**) | NĐ 06/2021, Phụ lục II — https://congdongxaydung.vn/forums/threads/cac-nghi-dinh-moi-cap-nhat-theo-luat-xay-dung-sua-doi-2020-quan-ly-chat-luong-quan-ly-chi-phi-quan-ly-du-an.2002/ |
| Biên bản nghiệm thu (công việc / giai đoạn / hoàn thành) | Xem §2 | NĐ 06/2021, Điều 21–22 (nay NĐ 207/2026, Điều 22–24) |
| Bản vẽ hoàn công | Bản vẽ thể hiện thực tế thi công; mẫu Phụ lục IIb NĐ 06/2021 (nay NĐ 207/2026 — số phụ lục mới **chưa tra**) | NĐ 06/2021, Phụ lục II (nguồn như trên) |
| Hồ sơ hoàn thành công trình | Báo cáo hoàn thành thi công (Phụ lục VIa) + Danh mục hồ sơ hoàn thành (Phụ lục VIb) NĐ 06/2021; mục 7 báo cáo VIa yêu cầu nêu "Khối lượng của các loại công việc xây dựng chủ yếu đã được thực hiện" | NĐ 06/2021, Phụ lục VI — https://accgroup.vn/phu-luc-vi-nghi-dinh-06-2021-nd-cp |
| Hồ sơ quản lý chất lượng vật liệu | Chứng nhận chất lượng NSX, chứng từ xuất xứ, chứng nhận hợp quy (nếu thuộc diện), kết quả thí nghiệm, biên bản nghiệm thu vật liệu trước khi đưa vào sử dụng; thay đổi chủng loại/nguồn gốc phải được chủ đầu tư chấp thuận | NĐ 209/2026, Điều 13–14; NĐ 207/2026, Điều 14 khoản 6–8 (dẫn lại) — https://gemaipm.com/blog/quan-ly-vat-tu-cong-truong-nhap-xuat-kiem-ke.html |
| Kế hoạch kiểm tra, nghiệm thu | Nhà thầu trình chủ đầu tư chấp thuận; căn cứ NĐ 06/2021, Điều 13 (nay NĐ 207/2026 — số điều mới **chưa tra**) | https://hocthatnhanh.vn/index.php/ke-hoach-kiem-tra-nghiem-thu-cong-viec-xay-dung-nghiem-thu-giai-doan |

### 1.2. Số bước thiết kế (quyết định độ sâu bóc tách)

| Số bước | Các bước | Căn cứ |
|---|---|---|
| 1 bước | Thiết kế bản vẽ thi công | NĐ 217/2026, Điều 16 — https://thuvienphapluat.vn/chinh-sach-phap-luat-moi/vn/ho-tro-phap-luat/chinh-sach-moi/115882/quy-dinh-chung-ve-thiet-ke-xay-dung-tu-01-7-2026-theo-nghi-dinh-217-2026 |
| 2 bước | TK cơ sở → TKBVTC; hoặc FEED → TKBVTC; hoặc TK kỹ thuật → TKBVTC | NĐ 217/2026, Điều 16 (nguồn như trên) |
| 3 bước | TK cơ sở → TK kỹ thuật → TKBVTC (hoặc với FEED) | NĐ 217/2026, Điều 16 (nguồn như trên) |
| Nhiều bước | Theo thông lệ quốc tế | NĐ 217/2026, Điều 16 (nguồn như trên) |

Người quyết định đầu tư quyết định số bước trước/khi phê duyệt dự án; thiết kế bước sau phải phù hợp nội dung, thông số kỹ thuật chủ yếu của bước trước.

### 1.3. Độ sâu bóc tách theo giai đoạn (theo QĐ 1041/QĐ-BXD — hướng dẫn hiện hành)

QĐ 1041 tổ chức theo **giai đoạn hình thành chi phí** (3 giai đoạn), không theo 5 giai đoạn thiết kế/thi công như đề bài. Bảng dưới ghép 2 trục lại; cột "độ sâu" là diễn giải từ QĐ 1041, cột "sai số" ghi đúng kết quả tra cứu.

| Giai đoạn | Độ sâu bóc tách | Loại khối lượng (QĐ 1041, Mục III) | Căn cứ pháp lý | Sai số cho phép |
|---|---|---|---|---|
| Sơ bộ tổng mức đầu tư (quy mô, phương án) | Chỉ mức quy mô: diện tích sàn, chiều dài tuyến, công suất | Theo quy mô công trình | QĐ 1041, Mục II + Phụ lục I | **Không có** — QĐ 1041 không quy định % sai số; không tìm thấy % sai số cho phép trong văn bản tra được |
| Thiết kế cơ sở → Tổng mức đầu tư | Theo bộ phận công trình + hệ thống kỹ thuật (chưa tới từng công tác) | Theo bộ phận / đơn vị kết cấu; theo hệ thống kỹ thuật, dây chuyền công nghệ | QĐ 1041, Mục II + Phụ lục I; TT 36/2026 (cơ sở xác định TMĐT gồm TKCS, giải pháp kiến trúc/kết cấu chính, vật liệu chủ yếu) | **Không có** (như trên) |
| Thiết kế kỹ thuật → Dự toán | Tới từng công tác xây dựng (chi tiết nhất) | Theo nhóm công tác / công tác xây dựng | QĐ 1041, Mục II–III + Phụ lục II; TT 36/2026, Phụ lục II–IV | **Không có** (như trên) |
| Thiết kế bản vẽ thi công → Dự toán / đấu thầu | Tới từng công tác + chi tiết bộ phận (khung/nẹp/phụ kiện cửa, hệ trần, modul MEP…); tên + đơn vị khớp mã định mức TT 38/2026 | Theo công tác xây dựng | QĐ 1041, Mục III; TT 13/2021 PL VI §2.2 (lịch sử) | **Không có** (như trên) |
| Thi công → Nghiệm thu / thanh toán | Đo lại khối lượng **thực tế hoàn thành được nghiệm thu**; khối lượng tạm tính (TT 13 cũ §I.4) được đo bóc lại khi nghiệm thu/thanh toán/quyết toán | Theo công tác, theo hợp đồng | TT 13/2021 PL VI §I.6 + §6 (lịch sử); NĐ 37/2015, Điều 19 (lịch sử — nay NĐ 210/2026, chưa tra) | **Không có** — thanh toán theo KL thực tế, không theo % sai số |
| Hoàn công → Quyết toán | Khối lượng thực tế hoàn thành, đối chiếu thiết kế được duyệt; phát sinh ngoài thiết kế/dự toán duyệt phải được chủ đầu tư hoặc người quyết định đầu tư chấp thuận | Theo công tác, theo hợp đồng | TT 13/2021 PL VI §6.3 (lịch sử); NĐ 10/2021, Điều 35 (quyết toán trong 9 tháng sau nghiệm thu hoàn thành — nay NĐ 206/2026 + NĐ 193/2026, chưa tra điều khoản mới) | **Không có** (như trên) |

Nguyên tắc QĐ 1041, Mục I (6 nguyên tắc — người thẩm tra sẽ dựa vào đây để hỏi):

| # | Nguyên tắc | Ý cho bóc tách |
|---|---|---|
| 1 | Khối lượng khớp mức độ chi tiết của hồ sơ (dự án, thiết kế, chỉ dẫn kỹ thuật, tiêu chuẩn/quy chuẩn, **BIM**, dữ liệu phần mềm) | TKCS không bóc tới từng thanh thép; ngược lại cũng vậy |
| 2 | Loại khối lượng + đơn vị tính phù hợp loại thiết kế và giai đoạn hình thành chi phí | Chọn sai loại = bóc một đằng, áp giá một nẻo |
| 3 | Khối lượng tương ứng với loại giá xây dựng (suất vốn / giá nhóm công tác / giá bộ phận / đơn giá chi tiết) | Xem Phụ lục II QĐ 1041 |
| 4 | Mỗi khối lượng chỉ xác định **một lần**; giao thoa (kết cấu–kiến trúc, MEP–hoàn thiện…) phải xác định rõ phạm vi, tránh trùng lặp | Nguồn gốc phần lớn tranh cãi khi thẩm tra |
| 5 | Đơn vị tính khớp đơn vị của giá | — |
| 6 | Kết quả phải thể hiện rõ **đang bóc loại khối lượng nào** | Thuyết minh bảng khối lượng phải nêu: giai đoạn + loại khối lượng + loại giá |

**BIM/phần mềm (QĐ 1041, Mục IV — điểm mới):** khối lượng trích xuất trực tiếp từ mô hình BIM **đạt yêu cầu** hoặc từ phần mềm/công cụ số được dùng để xác định chi phí, **không bắt buộc** phải xác định lại bằng phương pháp thủ công từ bản vẽ 2D. Điều kiện: mô hình đã được kiểm tra/rà soát; phản ánh rõ phạm vi, bộ phận, hệ thống; đối tượng có đủ thông tin; bảo đảm truy xuất, tổng hợp, kiểm tra được. "Tham khảo" (Điều 3 QĐ 1041) nghĩa là được làm khác nhưng phải giải trình được. Nguồn: https://truongtao.com.vn/xac-dinh-khoi-luong-cong-trinh/

**Làm tròn (lịch sử):** TT 13/2021 PL VI §I.1d — kết quả thập phân lấy **3 số sau dấu phẩy**. QĐ 1041 **không quy định làm tròn** — thực hành: thống nhất quy ước làm tròn trong hợp đồng hoặc thuyết minh hồ sơ. Nguồn: https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ — https://truongtao.com.vn/xac-dinh-khoi-luong-cong-trinh/

---

## 2. KHỐI LƯỢNG NÀO BẮT BUỘC ĐỂ HỒ SƠ ĐƯỢC NGHIỆM THU

### 2.1. Ba cấp nghiệm thu

| Cấp nghiệm thu | Ai làm, thời hạn | Căn cứ |
|---|---|---|
| Nghiệm thu công việc xây dựng | Người giám sát + người phụ trách kỹ thuật nhà thầu; giám sát phải nghiệm thu trong **không quá 24 giờ** kể từ khi nhận đề nghị; căn cứ TKBVTC, chỉ dẫn kỹ thuật, quy chuẩn/tiêu chuẩn áp dụng, kết quả thí nghiệm vật liệu/thiết bị; lập biên bản từng công việc hoặc chung nhiều công việc theo trình tự thi công | NĐ 06/2021, Điều 21 (nay NĐ 207/2026, **Điều 22**) — https://luatduonggia.vn/phap-luat/cac-giai-doan-nghiem-thu-cua-cong-trinh-xay-dung/ — https://nclighting.vn/nghiem-thu-cot-den-chieu-sang/ |
| Nghiệm thu giai đoạn / bộ phận công trình | Khi kết thúc một giai đoạn hoặc bộ phận cần đánh giá trước khi chuyển bước; khi kết thúc gói thầu; xem xét kết quả các công việc đã nghiệm thu + thí nghiệm/kiểm tra/kiểm định/thử nghiệm/chạy thử + mức đáp ứng yêu cầu kỹ thuật theo thiết kế | NĐ 06/2021, Điều 22 (nay NĐ 207/2026, **Điều 23**) — nguồn như trên |
| Nghiệm thu hoàn thành hạng mục / công trình (đưa vào sử dụng) | Chủ đầu tư tổ chức, trực tiếp tham gia; điều kiện: thi công đầy đủ theo thiết kế được duyệt; đã nghiệm thu đủ công việc/bộ phận/giai đoạn; thí nghiệm/kiểm tra/kiểm định/thử nghiệm/chạy thử đạt yêu cầu; tuân thủ PCCC, bảo vệ môi trường | NĐ 06/2021, Điều 23 (nay NĐ 207/2026, **Điều 24**) — https://cleeksy.com/blog/giai-phap/xay-dung/ho-so-nghiem-thu/ — https://nclighting.vn/nghiem-thu-cot-den-chieu-sang/ |

### 2.2. Khối lượng trong thanh toán / quyết toán — quy tắc theo loại hợp đồng

| Loại hợp đồng | Cách tính khối lượng thanh toán | Căn cứ |
|---|---|---|
| Trọn gói | Thanh toán theo % giá hợp đồng / giá công trình, hạng mục, khối lượng công việc tương ứng giai đoạn đã thỏa thuận; **khi thanh toán không đòi hỏi xác nhận khối lượng hoàn thành chi tiết** | NĐ 37/2015, Điều 19 khoản 5 (lịch sử; nay NĐ 210/2026 — điều khoản tương ứng **chưa tra**) — https://thuvienphapluat.vn/hoi-dap-phap-luat/quy-dinh-ve-thanh-toan-hop-dong-xay-dung-nhu-the-nao-138051220.html |
| Đơn giá cố định / đơn giá điều chỉnh | Thanh toán trên cơ sở **khối lượng thực tế hoàn thành (kể cả tăng/giảm) được nghiệm thu** của từng lần thanh toán × đơn giá trong hợp đồng (hoặc đã điều chỉnh) | NĐ 37/2015, Điều 19 khoản 6 (lịch sử; như trên) — nguồn như trên |
| Mọi loại | Chủ đầu tư phải quy định rõ nguyên tắc, phương pháp đo bóc khi nghiệm thu/thanh toán/quyết toán **ngay trong hồ sơ mời thầu**; nếu hợp đồng không thỏa thuận khác thì theo hướng dẫn đo bóc (TT 13 cũ §5 + §6) | TT 13/2021 PL VI §6.1–6.2 (lịch sử) — https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ |
| Mọi loại | Khối lượng hoàn thành được kiểm tra, đo đạc, xác nhận giữa chủ đầu tư – nhà thầu – tư vấn giám sát theo thời gian/giai đoạn trong hợp đồng, **đối chiếu khối lượng trong thiết kế được duyệt**; phát sinh ngoài thiết kế/dự toán duyệt phải được chủ đầu tư hoặc người quyết định đầu tư chấp thuận | TT 13/2021 PL VI §6.3 (lịch sử) — nguồn như trên |
| Mọi loại | Điều chỉnh khối lượng: các bên thỏa thuận trước các trường hợp được điều chỉnh, phạm vi, trình tự, thủ tục; khối lượng đã có đơn giá trong hợp đồng (đơn giá) xác định theo khối lượng hoàn thành được nghiệm thu | NĐ 37/2015, Điều 37 (sửa đổi NĐ 50/2021, khoản 13 Điều 1) — https://thuvienphapluat.vn/hoi-dap-phap-luat/viec-dieu-chinh-khoi-luong-va-don-gia-trong-hop-dong-xay-dung-duoc-thuc-hien-nhu-the-nao-tu-2042023-138001203.html |
| Quyết toán vốn đầu tư | Dự án phải quyết toán sau khi hoàn thành bàn giao đưa vào sử dụng (hoặc dừng vĩnh viễn); vốn quyết toán trong giới hạn TMĐT được phê duyệt/điều chỉnh; chủ đầu tư trình phê duyệt **chậm nhất 09 tháng** kể từ ngày ký biên bản nghiệm thu hoàn thành, bàn giao đưa vào khai thác, sử dụng | NĐ 10/2021, Điều 35 (lịch sử; nay NĐ 206/2026 + NĐ 193/2026 — điều khoản mới **chưa tra**) — https://thuvienphapluat.vn/phap-luat/thoi-su-phap-luat/quy-trinh-thanh-toan-quyet-toan-hop-dong-xay-dung-va-von-dau-tu-xay-dung-duoc-thuc-hien-nhu-the-nao-15174.html?rel=goi-y-cung-tag |

### 2.3. Danh mục khối lượng tối thiểu cho nghiệm thu / thanh toán

**Không có danh mục tối thiểu do luật liệt kê sẵn.** Danh mục do hồ sơ thiết kế được duyệt + hợp đồng + kế hoạch kiểm tra, nghiệm thu quyết định. Bảng dưới là **danh mục gợi ý tối thiểu theo thực hành**, ghép từ các công tác có quy tắc đo trong TT 13/2021 PL VI §5 (lịch sử) — dùng làm checklist, không phải danh mục pháp lý bắt buộc:

| Nhóm | Hạng mục tối thiểu cần có khối lượng nghiệm thu | Đơn vị | Ghi chú |
|---|---|---|---|
| Nền móng | Cọc (loại, dài, tiết diện, biện pháp đóng/ép), đào đất, đắp đất/cát, bê tông lót/móng, cốt thép móng, ván khuôn móng, chống thấm móng/tầng hầm | cái/m; m³; kg/tấn; m² | TT 13 PL VI §5.2, §5.4–5.7 (lịch sử) |
| Kết cấu | Bê tông cột/dầm/sàn/cầu thang, cốt thép (theo ĐK), ván khuôn, kết cấu thép, kết cấu gỗ | m³; kg/tấn; m² | §5.4–5.6, §5.11–5.12 (lịch sử) |
| Xây – trát | Xây tường (theo vật liệu/mác vữa/dày), trát, láng | m³ (xây VN) / m² (trát) | §5.3, §5.13a–b (lịch sử) |
| Hoàn thiện | Ốp/lát (gạch/đá), sơn/bả, trần (tấm + hệ khung/treo), cửa (khung/cánh/nẹp/khóa/phụ kiện), lan can/tay vịn, len/phào/chỉ | m²; m; cái/bộ | §5.13 (lịch sử) |
| Chống thấm | Màng/sơn chống thấm sàn vệ sinh, mái, tầng hầm, bể nước (đo m² bề mặt + số lớp) | m² | **Không có mục riêng trong PL VI TT 13** — thực hành chung (xem §4) |
| Điện | Ống luồn dây, dây/cáp, tủ điện, ổ cắm, công tắc, đèn, thiết bị đóng cắt | m; cái/bộ | §5.14–5.15 (lịch sử, mức chung) |
| Nước | Ống cấp/thoát, van/phụ kiện, thiết bị vệ sinh (chậu, bồn cầu, sen, vòi), bể/hố ga | m; cái/bộ | §5.10, §5.14–5.15 (lịch sử) |
| HVAC | Ống gió, miệng gió, quạt, điều hòa, cách nhiệt ống gió | m² (ống gió); cái (miệng gió/thiết bị) | NRM2 §38 + thực hành chung (xem §4) |
| Khác | Giàn giáo, vận chuyển phế thải, thí nghiệm/kiểm định, chạy thử/vận hành tạm | m²; chuyến/m³; lần | §5.16, §5.15 (lịch sử) |

---

## 3. HAO HỤT VẬT LIỆU (TT 12/2021 Phụ lục VII → nay TT 38/2026 Phụ lục VII)

### 3.1. Vị trí và cấu trúc của định mức

| Nội dung | Chi tiết | Nguồn |
|---|---|---|
| Định mức sử dụng vật liệu | Mức hao phí từng loại vật liệu để cấu thành 1 đơn vị khối lượng công tác (1 m³ tường xây, 1 m² lát gạch…) hoặc 1 cấu kiện/kết cấu, phù hợp yêu cầu kỹ thuật, tiêu chuẩn, quy phạm TKTC | https://thuvienphapluat.vn/chinh-sach-phap-luat-moi/vn/ho-tro-phap-luat/tu-van-phap-luat/56534/dinh-muc-su-dung-vat-lieu-xay-dung-moi-nhat |
| Phụ lục VII TT 12/2021 (cũ) — Phần 1 | Ch. I bê tông + cấp phối giao thông; Ch. II xây, trát, hoàn thiện; Ch. III giàn giáo; Ch. IV gia công kết cấu gỗ; Ch. V gia công kim loại/KC kim loại; Ch. VI bảo ôn; Ch. VII một số công tác khác | Nguồn như trên (trang thuvienphapluat, crawl 27/4/2026 — mô tả bộ TT 12/2021) |
| Phụ lục VII TT 12/2021 (cũ) — Phần 2 (hao hụt) | Hao hụt trong thi công; hao hụt vữa bê tông; hao hụt trong khâu trung chuyển; hao hụt trong khâu gia công; hao hụt trong vận chuyển và bảo quản tại kho | Nguồn như trên |
| Phụ lục VII TT 38/2026 (mới, hiệu lực 01/7/2026) | Vẫn là "Định mức sử dụng vật liệu xây dựng", 8 phụ lục giữ nguyên tên; bảng hao hụt theo từng khâu: thi công **mục 21.1000**, vận chuyển + bảo quản tại kho **mục 21.5000**; vữa bê tông **mã 21.2000**, trung chuyển **mã 21.3000** | https://gemaipm.com/blog/quan-ly-vat-tu-cong-truong-nhap-xuat-kiem-ke.html — https://xaydungclc.vn/cach-tinh-vat-luong-xay-nha/ (xem lưu ý nguồn ở §3.3) |
| Nguyên tắc áp dụng quan trọng | Định mức vật liệu **đã bao gồm hao hụt trong khâu thi công** (riêng cát còn tính phần dôi do độ rỗng) — **không cộng thêm một lần hao hụt nữa** lên số đã tra | https://rdsic.edu.vn/blog/toan/cach-tinh-va-ung-dung-cua-cong-thuc-tinh-phan-tram-hao-hut-vi-cb.html |
| Công thức quy đổi đặt mua | Lượng cần nhập = lượng thành phẩm ÷ (1 − h), với h là tỷ lệ hao hụt tính trên **đầu vào**; không nhân thêm h% vào thành phẩm | Nguồn như trên |

### 3.2. Tỷ lệ hao hụt tra được (khâu thi công, Phụ lục VII TT 38/2026, mục 21.1000)

| Vật liệu | Hao hụt thi công | Mã hiệu | Vận chuyển | Bảo quản tại kho | Tổng 3 khâu* | Nguồn |
|---|---|---|---|---|---|---|
| Xi măng các loại | **1,0%** | 21.1135 | 0,2% | 0,3% | 1,5% | https://gemaipm.com/blog/quan-ly-vat-tu-cong-truong-nhap-xuat-kiem-ke.html — https://xaydungclc.vn/cach-tinh-vat-lieu-xay-nha/ |
| Cát vàng | **2,0%** | 21.1010 | 1,5% | 3,0% | 6,5% | https://xaydungclc.vn/cach-tinh-vat-lieu-xay-nha/ |
| Đá dăm 0,5–2 cm (đá 1×2) | **3,0%** | chưa tra được mã | 1,0% | 1,0% | 5,0% | https://xaydungclc.vn/cach-tinh-vat-lieu-xay-nha/ |
| Thép tròn cây (thép thanh) | **2,0%** | 21.1105 | 0,2% | 0,3% | 2,5% | https://gemaipm.com/blog/quan-ly-vat-tu-cong-truong-nhap-xuat-kiem-ke.html — https://xaydungclc.vn/cach-tinh-vat-lieu-xay-nha/ |
| Gạch đất sét nung | **1,5%** | 21.1048 | 0,2% | 0,3% | 2,0% | https://gemaipm.com/blog/quan-ly-vat-tu-cong-truong-nhap-xuat-kiem-ke.html — https://xaydungclc.vn/cach-tinh-vat-lieu-xay-nha/ |
| Vữa bê tông (hao hụt khi đổ) | **1,5%** nếu bơm; **2,5%** nếu đổ thủ công hoặc cần cẩu | 21.2000 | — | — | — | https://xaydungclc.vn/cach-tinh-vat-lieu-xay-nha/ |
| Trung chuyển (mỗi lần) | **0,5–2%** (khoảng, theo loại vật liệu — chưa tra được bảng chi tiết) | 21.3000 | — | — | — | https://xaydungclc.vn/cach-tinh-vat-lieu-xay-nha/ |

\* Cột "Tổng 3 khâu" là **cách cộng thẳng % của bài báo dẫn nguồn**, không phải số có sẵn trong phụ lục; về toán, hao hụt qua nhiều khâu không cộng thẳng (2 khâu 4% rồi 3% = 6,88%, không phải 7%). Chỉ dùng làm ước lượng, khi quyết toán phải tra từng khâu và tính đúng công thức ở §3.1.

### 3.3. Vật liệu nội thất/kết cấu — chưa tra được tỷ lệ hao hụt

| Vật liệu | Tỷ lệ hao hụt (thi công) | Cách kiểm chứng |
|---|---|---|
| Gạch ốp/lát (ceramic, porcelain, granite nhân tạo) | **Chưa tra được** từ Phụ lục VII gốc | Tra trực tiếp Phụ lục VII TT 38/2026 (bản PDF toàn văn trên thuvienphapluat.vn / Công báo); lưu ý có nguồn thứ cấp yếu (reel Facebook, 21/10/2026) nói 1% gạch ceramic/granite nhân tạo và 3% gạch porcelain tráng men theo TT 38/2026 PL VII — **chưa đối chiếu văn bản gốc, không dùng làm số chính thức** |
| Đá ốp/lát (granite, marble, quartz) | **Chưa tra được** | Như trên |
| Sơn / bả / vecni | **Chưa tra được** | Như trên; lưu ý hao hụt sơn còn phụ thuộc số lớp + độ phủ (m²/lít) của hãng — không có trong định mức nhà nước |
| Gỗ (tự nhiên, MDF/HDF, veneer, sàn gỗ) | **Chưa tra được** | Như trên (PL VII Ch. IV gia công kết cấu gỗ có định mức sử dụng, nhưng tỷ lệ hao hụt thi công chưa tra) |
| Kính (cường lực, dán, hộp, gương) | **Chưa tra được** | Như trên |
| Thạch cao / tấm (trần, vách) | **Chưa tra được** | Như trên |
| Ống/vật tư MEP (ống, dây, phụ kiện) | **Chưa tra được** | Như trên; hao hụt cắt ống/dây thường do nhà thầu tự định mức trong đơn giá |

**Lưu ý về độ tin cậy §3.2:** các số % trên được 2 nguồn thứ cấp độc lập dẫn trùng nhau (gemaipm + xaydungclc, cùng ghi mã hiệu 21.xxxx và cùng ghi TT 38/2026 PL VII), nhưng **chưa đối chiếu trực tiếp bản PDF Phụ lục VII gốc** (tài liệu trả phí/Công báo). Mức tin cậy: trung bình — dùng được để lập kế hoạch/đặt mua, khi đưa vào hồ sơ thanh toán/quyết toán phải đối chiếu văn bản gốc.

### 3.4. Định mức sử dụng vật liệu tra được (dùng để quy đổi khối lượng → vật tư, PL VII TT 38/2026)

| Công tác | Mã hiệu | Định mức / 1 đơn vị | Nguồn |
|---|---|---|---|
| Bê tông mác 250 (= B20), XM PCB40, đá dmax 20 mm, độ sụt 2–4 cm | 11.12223 | 298 kg XM + 0,509 m³ cát vàng + 0,830 m³ đá 1×2 + 183 lít nước / 1 m³ bê tông | https://xaydungclc.vn/cach-tinh-vat-lieu-xay-nha/ |
| Vữa XM cát vàng mác 75, XM PCB30 | 12.10134 | 307 kg XM + 1,13 m³ cát / 1 m³ vữa | Nguồn như trên |
| Xây tường gạch ống 8×8×19 cm, dày ≤ 30 cm | 12.21311 | 640 viên + 210 lít vữa / 1 m³ tường (= 51,2 viên + 16,8 lít vữa / 1 m² tường 10) | Nguồn như trên |
| Trát tường dày 1,5 cm | 12.31102 | 17 lít vữa / 1 m² | Nguồn như trên |
| Trát trần dày 1,5 cm | 12.31302 | 18 lít vữa / 1 m² | Nguồn như trên |

---

## 4. BÓC TÁCH KẾT CẤU + MEP CƠ BẢN (liên quan nội thất)

Quy tắc dưới đây trích từ **TT 13/2021 Phụ lục VI §5 (lịch sử — hết hiệu lực 01/7/2026)** và NRM2; QĐ 1041 hiện hành **không còn quy tắc chi tiết theo công tác** (xem §6). Dùng làm quy tắc thực hành cho BOQ; khi hợp đồng/hồ sơ mời thầu quy định khác thì theo hợp đồng.

### 4.1. Kết cấu

| Hạng mục | Quy tắc đo | Đơn vị | Nguồn |
|---|---|---|---|
| Đào, đắp (§5.2) | Phân loại theo nhóm/loại công tác, cấp đất/đá, độ sâu, bề rộng hố đào, điều kiện + biện pháp thi công (thủ công/cơ giới); đắp theo loại vật liệu đắp, độ dày lớp, độ chặt yêu cầu. Tính theo kích thước bản vẽ, tiêu chuẩn thi công/nghiệm thu; **không tính thêm độ nở rời, co ngót, hao hụt**; không tính riêng khối lượng đất/đá khác cấp nếu **< 1 m³** | m³ | https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ |
| Bê tông (§5.4) | Phân loại theo mác, bộ phận (móng/cột/dầm/sàn…); **không trừ** cốt thép hàm lượng < 2% thể tích cấu kiện, dây buộc, bản mã; không trừ lỗ rỗng **< 0,1 m³**; giao cột–dầm cùng mác tính vào dầm, giao trong sàn tính vào sàn | m³ | Nguồn như trên |
| Ván khuôn (§5.5) | Đo bề mặt bê tông cần chống đỡ tạm (kể cả phần nhô ra theo tiêu chuẩn/chỉ dẫn); không trừ lỗ rỗng **< 1 m²**; tấm định hình > 3 m² không trừ diện tích lỗ rỗng; ghi rõ ván khuôn để lại, số lần luân chuyển | m² | Nguồn như trên |
| Cốt thép (§5.6) | Phân loại theo loại thép (thường/dự ứng lực, trơn/vằn), mác thép, nhóm thép, **đường kính**, bộ phận kết cấu (móng, cột, tường…), điều kiện thi công. **Gồm:** khối lượng thép + mối nối chồng, nối ren, nối ống, miếng đệm, con kê, bu lông liên kết, thép biện pháp (thép chống giữa 2 lớp…). Trọng lượng theo **trọng lượng riêng của thép theo đường kính danh nghĩa** (trong giới hạn tiêu chuẩn cho phép). **Không có** công thức chiều dài neo/nối trong §5.6 — chiều dài neo/nối lấy theo **thiết kế + TCVN 5574** (xem §5), không tự đặt | kg / tấn | Nguồn như trên |
| Cọc (§5.7) | Phân loại theo vật liệu (tre, gỗ, BTCT, thép…), kích thước (dài/ĐK/tiết diện), biện pháp (đóng/ép), độ sâu, cấp đất đá, điều kiện thi công; độ sâu đo dọc trục cọc từ mặt đất tới cao độ mũi cọc | cái / m | Nguồn như trên |
| Kết cấu thép (§5.11) | Theo khối lượng thanh/tấm thép tạo thành; gồm mối nối chồng theo tiêu chuẩn, cắt xiên/vát, khoét lỗ/rãnh mỗi lỗ **< 0,1 m²**, bu lông/đai ốc/con kê; **không gồm** bu lông gá lắp tạm | kg / tấn | Nguồn như trên |
| Kết cấu gỗ (§5.12) | Phân loại theo nhóm gỗ, bộ phận (vì kèo, xà gồ, dầm…), kích thước, liên kết; gồm mối nối/ghép; sàn/vách/trần gỗ không trừ lỗ **< 0,25 m²**; chiều dài đo là tổng chiều dài, không trừ mối nối/ghép; kim khí tăng cứng + hoàn thiện bề mặt đo riêng | m³ / m² | Nguồn như trên |
| Chống thấm | **Chưa có mục riêng trong PL VI TT 13** — thực hành chung: đo theo m² bề mặt cần chống thấm × số lớp (màng khò, màng tự dính, sơn quét), cộng cổ ống/phễu thu (cái), ghi rõ chủng loại + chiều dày lớp | m²; cái | Thực hành chung — chưa có điều khoản trích dẫn |

### 4.2. Hoàn thiện (liên quan nội thất) — TT 13 PL VI §5.13 (lịch sử)

| Hạng mục | Quy tắc đo | Đơn vị | Nguồn |
|---|---|---|---|
| Chung (§5.13a) | Phân loại theo công việc (trát/láng/ốp/lát/sơn/mạ/cửa/trần/mái), chiều dày bề mặt, chủng loại vật liệu, bộ phận kết cấu, điều kiện + biện pháp thi công; **không trừ** lỗ rỗng/khoảng trống không hoàn thiện **< 0,25 m²** | m² | https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ |
| Trát, láng (§5.13b) | Diện tích bề mặt tiếp xúc nền kết cấu, gồm khe nối, bờ, góc, chỗ giao cắt phẳng, phần lõm/lồi; gờ chỉ, phào, lưới thép giữ góc tính riêng | m² | Nguồn như trên |
| Ốp, lát (§5.13c) | Diện tích bề mặt cần ốp/lát, gồm chỗ nối, gờ, góc, máng/rãnh, lát trên ống ngầm, nắp hố thăm, quanh ống/dầm chìa; chi tiết trang trí ở gờ/góc/giao nhau tính riêng | m² | Nguồn như trên |
| Cửa (§5.13d) | Theo loại cửa + bộ phận: khung, cánh, nẹp, tấm nẹp trang trí, hộp cửa, vật liệu chèn khe, khóa, phụ kiện tự đóng/mở; ghi chất liệu, nhóm gỗ/kim loại, cách liên kết, vị trí lắp, xử lý bề mặt | cái/bộ; m (nẹp) | Nguồn như trên |
| Trần (§5.13đ) | Theo loại trần: tấm trần, hệ dầm trần, khung treo, thanh giằng, miếng đệm, thanh viền + hệ thống kỹ thuật gắn vào trần; có thể tính riêng tấm và hệ khung/treo | m²; m | Nguồn như trên |
| Sơn (§5.13g) | Diện tích bề mặt cần sơn; sơn ống = dài × chu vi ống, **không trừ/thêm** mặt bích, van, giá treo, phụ kiện nhô; sơn thép không tính chi tiết từng tấm nối/đinh tán/bu lông/đai ốc; thép sơn trước thì cộng thêm sơn vá/dặm sau lắp đặt | m² | Nguồn như trên |

### 4.3. MEP cơ bản (đủ đưa vào BOQ hồ sơ thi công)

| Hạng mục | Quy tắc đo | Đơn vị | Nguồn |
|---|---|---|---|
| Đường ống (§5.10) | Phân loại theo loại ống, kích thước, vật liệu (bê tông/gang/thép…); dài đo **dọc đường trung tâm ống**; ống cấp nước phân phối + thoát nước đo **gồm chiều dài phụ kiện và van**; ống thoát nước (mưa/bẩn) **không tính** chiều dài phần hố ga/hố thu/hố thăm chiếm chỗ; ghi rõ vật liệu, kiểu nối, ĐK ống, yêu cầu lót ống | m | https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ |
| Lắp đặt hệ thống kỹ thuật (§5.14) | Cấp điện, nước, thông gió, cấp nhiệt, điện nhẹ, báo cháy, chữa cháy… — phân loại theo từng loại vật tư, phụ kiện, thông số kỹ thuật (tiết diện, chủng loại) theo **sơ đồ hệ thống**, có tính điểm cong/gấp khúc, chi tiết bộ phận kết cấu, modul lắp đặt, kiểu liên kết, biện pháp + điều kiện thi công (chiều cao, độ sâu lắp đặt) | m (ống/dây/cáp); cái (thiết bị/phụ kiện) | Nguồn như trên |
| Lắp đặt thiết bị (§5.15) | Phân loại theo loại thiết bị/tổ hợp/hệ thống, modul, kiểu liên kết, biện pháp + điều kiện thi công; **gồm** tất cả phụ kiện hoàn thiện tại chỗ + thiết bị phục vụ kiểm tra, chạy thử, vận hành tạm | cái/bộ/hệ | Nguồn như trên |
| Điện — chi tiết | Ống luồn dây (m, theo tuyến + hộp nối), dây/cáp (m, theo tiết diện + số lõi), tủ điện (cái), ổ cắm/công tắc (cái), đèn (cái, theo loại + công suất), aptomat/thiết bị đóng cắt (cái) | m; cái | TT 13 §5.14 (mức chung) + **thực hành chung — chưa có điều khoản trích dẫn riêng cho từng loại** |
| Nước — chi tiết | Ống cấp/thoát (m, theo §5.10), van/khóa (cái), thiết bị vệ sinh: chậu rửa, bồn cầu, sen tắm, vòi (cái/bộ), phễu thu sàn (cái), bể nước/hố ga (cái/m³) | m; cái | TT 13 §5.10 + §5.14–5.15 (mức chung) + thực hành chung |
| HVAC — chi tiết | Ống gió (m² diện tích tôn — theo chu vi × dài, phân loại theo tiết diện/vật liệu/cách nhiệt), miệng gió (cái, theo kích thước/loại), quạt/điều hòa VRV/multi (cái/bộ), ống đồng + bảo ôn (m), ống thoát nước ngưng (m) | m² (ống gió); m (ống đồng); cái (miệng gió/thiết bị) | **NRM2 §38 (Mechanical services)** + thực hành chung — **chưa có điều khoản VN trích dẫn** cho ống gió m² / miệng gió cái |
| Giàn giáo (§5.16) | Gồm lắp dựng + tháo dỡ; theo chủng loại (tre/gỗ/thép/công cụ), mục đích (trong/ngoài/hoàn thiện trụ/cột độc lập), thời gian sử dụng, số lần luân chuyển; giàn giáo ngoài theo diện tích hình chiếu đứng mặt ngoài; giàn giáo trong theo hình chiếu bằng, chỉ tính khi cao > 3,6 m (lấy 3,6 m làm gốc, mỗi +1,2 m thêm 1 lớp, tăng chưa đủ 0,6 m không tính) | m² | https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ |

---

## 5. TCVN BẢN VẼ THI CÔNG LIÊN QUAN BÓC TÁCH

**Kết luận trước:** Việt Nam **không có TCVN nào quy định phương pháp đo bóc khối lượng** (kết luận này của gói boc-tach vẫn đứng sau lần tra này — đo bóc do thông tư/hướng dẫn BXD quy định, nay là QĐ 1041 mức tham khảo). Các TCVN dưới đây chỉ quy định **cách trình bày bản vẽ / thiết kế kết cấu / hệ thống kỹ thuật** — tức là quy định *cái được đo* (ký hiệu, đường nét, cách thể hiện cốt thép, ống, thiết bị), không quy định *cách đo khối lượng*.

| TCVN | Tên | Nội dung liên quan bóc tách | Trạng thái | Nguồn |
|---|---|---|---|---|
| **TCVN 5570:2012** | Hệ thống tài liệu thiết kế xây dựng — Ký hiệu đường trục và đường nét trong bản vẽ | Đường nét (nét đậm 0,5–1,4 mm tùy tỷ lệ; nét mảnh = 1/3–1/2 nét đậm), đường trục (ghi số Ả Rập / chữ in hoa, không dùng I, O; vòng tròn Ø 6/8/10 mm theo tỷ lệ). Đọc đúng nét = xác định đúng ranh giới đo | Còn hiệu lực; thay TCVN 5570:1991 | https://iic.huce.edu.vn/bai-viet/ky-hieu-ban-ve-xay-dung.html — https://www.scribd.com/document/669706388/01-He-Thong-Ky-Hieu-Duong-Truc-Va-Duong-Net-Trong-Ban-Ve-TCVN5570-2012 |
| **TCVN 5571:2012** | Hệ thống tài liệu thiết kế xây dựng — Bản vẽ xây dựng và khung tên | Khung tên, trình bày tờ bản vẽ — dùng để truy vết số hiệu/revision bản vẽ khi bóc | Còn hiệu lực; thay bản 1991 | https://iic.huce.edu.vn/bai-viet/ky-hieu-ban-ve-xay-dung.html |
| **TCVN 5572:2012** | Kết cấu bê tông và bê tông cốt thép — Bản vẽ thi công | Cách thể hiện kết cấu BTCT trên bản vẽ thi công — căn cứ để bóc bê tông/cốt thép/ván khuôn | Còn hiệu lực | https://iic.huce.edu.vn/bai-viet/ky-hieu-ban-ve-xay-dung.html |
| **TCVN 6084:2012** | Bản vẽ xây dựng — Thể hiện đơn giản cốt thép bê tông | Ký hiệu đơn giản cốt thép (vd: `10 Ø8 a100` = 10 thanh Ø8 cách 100) — đọc bảng thống kê thép | Còn hiệu lực; thay TCVN 6084:1995 + TCVN 5898:1995 | https://iic.huce.edu.vn/en/news/structural-drawing-symbols-in-revit.html |
| **TCVN 4614:2012** | Hệ thống tài liệu thiết kế xây dựng — Ký hiệu quy ước các bộ phận cấu tạo ngôi nhà | Ký hiệu cửa, cầu thang, bộ phận nhà trên bản vẽ | Còn hiệu lực; thay bản 1988; đang có kế hoạch soát xét (Viện Kiến trúc Quốc gia đã công bố dự thảo) | https://iic.huce.edu.vn/bai-viet/ky-hieu-ban-ve-xay-dung.html |
| **TCVN 7:1993** | (Ký hiệu vật liệu trên mặt cắt) | Gạch chéo 45°, khoảng cách tối thiểu 0,7 mm; bê tông vẽ chéo xen nét liền với nét chấm gạch — phân biệt tường gạch / BTCT trên mặt cắt khi bóc | Còn hiệu lực (theo bảng tra IIC) | https://iic.huce.edu.vn/bai-viet/ky-hieu-ban-ve-xay-dung.html |
| **TCVN 5687:2010** | Thông gió, điều hòa không khí — Tiêu chuẩn thiết kế | **Không phải** tiêu chuẩn bản vẽ thi công; là tiêu chuẩn **thiết kế** hệ thống thông gió/ĐHKK — dùng để hiểu hệ thống khi bóc HVAC, không quy định cách đo ống gió/miệng gió | Còn hiệu lực (bản 2010; bản 1992 đã thay) | https://kscongtrinh.com/tra-cuu-cac-tieu-chuan-viet-nam-trong-xay-dung/ |
| **TCVN 5574:2012** | Kết cấu bê tông và bê tông cốt thép — Tiêu chuẩn thiết kế | Thiết kế BTCT: chiều dài neo/nối cốt thép, hàm lượng thép — căn cứ kỹ thuật cho §5.6 (chiều dài neo/nối không có trong quy tắc đo) | Còn hiệu lực (theo bảng tra; **chưa kiểm chứng** có bản 2018 thay thế hay không — xem §6) | https://kscongtrinh.com/tra-cuu-cac-tieu-chuan-viet-nam-trong-xay-dung/ |
| **TCVN 5575:2012** | Kết cấu thép — Tiêu chuẩn thiết kế | Thiết kế kết cấu thép — căn cứ kỹ thuật cho §5.11 | Còn hiệu lực (theo bảng tra) | Nguồn như trên |
| TCVN 5671:1992 | Hệ thống tài liệu TKXD — Hồ sơ thiết kế kiến trúc | Hồ sơ thiết kế kiến trúc | **Chưa kiểm chứng hiệu lực hiện tại** | http://bmktcn.com/index.php?option=com_content&task=view&id=7016&Itemid=252 |
| TCVN 5672:1992 | Hệ thống tài liệu TKXD — Hồ sơ thi công — Yêu cầu chung | Yêu cầu chung đối với hồ sơ thi công | **Chưa kiểm chứng hiệu lực hiện tại** | Nguồn như trên |
| TCVN 5673:1992 | Hệ thống tài liệu TKXD — Cấp thoát nước bên trong — Hồ sơ bản vẽ thi công | Hồ sơ BVTC cấp thoát nước bên trong | **Chưa kiểm chứng hiệu lực hiện tại** | Nguồn như trên |
| TCVN 5674:1992 | Công tác hoàn thiện trong thiết kế xây dựng | Công tác hoàn thiện | **Chưa kiểm chứng hiệu lực hiện tại** | https://tai-lieu.com/tai-lieu/de-tai-thanh-lap-du-an-quy-hoach-khu-am-thuc-da-quoc-gia-sky-world-34623/ |
| TCVN 4513:1988 / 4474:1987 / 4519:1988 | Cấp nước / thoát nước bên trong — thiết kế; quy phạm thi công và nghiệm thu | Thiết kế + thi công/nghiệm thu cấp thoát nước | **Chưa kiểm chứng hiệu lực hiện tại** | https://kscongtrinh.com/tra-cuu-cac-tieu-chuan-viet-nam-trong-xay-dung/ |
| TCVN 7447:2012 | Hệ thống lắp đặt điện hạ thế | Thiết kế/lắp đặt điện hạ thế | Còn hiệu lực (theo bảng tra) | Nguồn như trên |

**Đính chính giả thuyết trong đề bài:** "TCVN 5687?" — đúng là có TCVN 5687, nhưng là **tiêu chuẩn thiết kế thông gió/ĐHKK (bản 2010)**, không phải tiêu chuẩn bản vẽ thi công và không quy định đo bóc. Không tìm thấy TCVN nào tên "bản vẽ thi công hệ thống cấp thoát nước/điện" — các TCVN 5673:1992 (cấp thoát nước — hồ sơ BVTC) và 5672:1992 (hồ sơ thi công — yêu cầu chung) là gần nhất, nhưng hiệu lực hiện tại chưa kiểm chứng.

---

## 6. CHỖ CHƯA CHẮC CHẮN / CẦN KIỂM CHỨNG THÊM

| # | Mục chưa khẳng định được | Cách kiểm chứng |
|---|---|---|
| 1 | **% sai số cho phép** của khối lượng theo từng giai đoạn (đề bài hỏi) | Không tìm thấy trong QĐ 1041, TT 36/37/38/2026, NĐ 206/207/2026 qua nguồn mở lần này. Cần đọc toàn văn QĐ 1041 + TT 36/2026 (Công báo) và hỏi cơ quan thẩm tra; có thể % sai số chỉ tồn tại trong hợp đồng/thuyết minh dự án, không phải trong luật |
| 2 | Tỷ lệ hao hụt **gạch ốp/lát, đá, sơn, gỗ, kính, thạch cao** (§3.3) | Đọc trực tiếp bản PDF Phụ lục VII TT 38/2026 (toàn văn + phụ lục trên thuvienphapluat.vn / Công báo số 425 ngày 22/7/2026 — nơi đăng TT 37/2026; kiểm tra số Công báo của TT 38/2026) |
| 3 | Các số % hao hụt §3.2 (xi măng 1,0%, cát 2,0%, đá 3,0%, thép 2,0%, gạch 1,5% thi công) | Đối chiếu trực tiếp Phụ lục VII TT 38/2026 gốc (mục 21.1000/21.5000/21.2000/21.3000) — hiện chỉ có 2 nguồn thứ cấp trùng nhau, chưa đọc bản gốc |
| 4 | Quy tắc đo chi tiết theo công tác **sau 01/7/2026**: QĐ 1041 bỏ trục công tác; chưa rõ quy tắc §5.x cũ được thay bằng gì hay để hợp đồng/thực hành tự thỏa thuận | Theo dõi hướng dẫn tiếp theo của BXD/Sở Xây dựng; đọc toàn văn QĐ 1041 (4 mục + 2 phụ lục) để xem có bảng quy tắc chi tiết trong phụ lục hay không |
| 5 | Điều khoản tương ứng trong **NĐ 210/2026** (hợp đồng: thanh toán trọn gói/đơn giá, điều chỉnh khối lượng) thay NĐ 37/2015 Điều 19/20/37 | Đọc toàn văn NĐ 210/2026/NĐ-CP (15/6/2026) |
| 6 | Điều khoản mới về **quyết toán vốn** (NĐ 206/2026 + NĐ 193/2026) thay NĐ 10/2021 Điều 33–35 (đặc biệt hạn 9 tháng) | Đọc toàn văn NĐ 206/2026 + NĐ 193/2026/NĐ-CP |
| 7 | Số điều/phụ lục mới trong **NĐ 207/2026**: nhật ký thi công, bản vẽ hoàn công, danh mục hồ sơ hoàn thành, kế hoạch kiểm tra nghiệm thu (cũ: PL II, PL VI, Điều 13 NĐ 06/2021) | Đọc toàn văn NĐ 207/2026 (54 điều, 11 phụ lục) + TT 32/2026/TT-BXD |
| 8 | Số điều khoản về **biện pháp thi công** (ai lập, ai chấp thuận, nội dung bắt buộc) | Đọc toàn văn NĐ 207/2026 + TT 32/2026 |
| 9 | Nội dung hồ sơ thiết kế từng loại (TKCS/TKKT/TKBVTC) theo **NĐ 217/2026 Điều 19–23** | Đọc toàn văn NĐ 217/2026 |
| 10 | Hiệu lực hiện tại của TCVN 5671/5672/5673/5674:1992, TCVN 4513/4474/4519, và TCVN 5574 có bản 2018 thay 2012 hay không | Tra cổng tra cứu tiêu chuẩn quốc gia (TCVN — Tổng cục Tiêu chuẩn Đo lường Chất lượng) theo từng số hiệu |
| 11 | Tình trạng **QĐ 451/QĐ-BXD 2017** (hướng dẫn đo bóc cũ): không tìm thấy văn bản nào tuyên bố bãi bỏ; QĐ 1041 cũng không nhắc tới | Tra cứu văn bản bãi bỏ trên thuvienphapluat.vn / Công báo |
| 12 | Tỷ lệ hao hụt gạch ốp lát 1% (ceramic) / 3% (porcelain tráng men) từ reel Facebook 21/10/2026 | Chỉ là nguồn thứ cấp yếu; cần đối chiếu PL VII TT 38/2026 gốc trước khi dùng |
| 13 | Chiều dài **neo/nối cốt thép** cụ thể (theo ĐK thép, mác bê tông) | Tra TCVN 5574 (thiết kế BTCT) + bản vẽ thiết kế kết cấu của công trình cụ thể — không có trong quy tắc đo |
| 14 | Quy tắc đo **chống thấm** và **HVAC** (ống gió m², miệng gió cái) theo văn bản VN | Chưa có điều khoản VN trích dẫn được; cần tra định mức TT 38/2026 Phụ lục II/III (lắp đặt HTKT) + NRM2 §38 bản gốc (trả phí RICS) |

---

## 7. NGUỒN THAM KHẢO (đầy đủ, theo thứ tự sử dụng)

| # | Nguồn | URL |
|---|---|---|
| 1 | Luật Xây dựng mới, 6 NĐ + 8 TT hiệu lực 01/7/2026 (VietnamPlus, 29/6/2026) | https://www.vietnam.vn/bo-chung-chi-nang-luc-doanh-nghiep-rut-ngan-cap-phep-xay-dung-con-7-ngay |
| 2 | Khung pháp lý mới cho nhà thầu từ 01/7/2026 (Báo Đấu thầu) | https://baodauthau.vn/khung-phap-ly-dinh-hinh-san-choi-moi-cho-nha-thau-post203682.html |
| 3 | NĐ 206/2026/NĐ-CP — quản lý chi phí ĐTXD (thuvienphapluat) | https://thuvienphapluat.vn/van-ban/Xay-dung-Do-thi/Nghi-dinh-206-2026-ND-CP-huong-dan-quan-ly-chi-phi-dau-tu-xay-dung-457659.aspx |
| 4 | NĐ 217/2026 — số bước thiết kế, Điều 16 (thuvienphapluat) | https://thuvienphapluat.vn/chinh-sach-phap-luat-moi/vn/ho-tro-phap-luat/chinh-sach-moi/115882/quy-dinh-chung-ve-thiet-ke-xay-dung-tu-01-7-2026-theo-nghi-dinh-217-2026 |
| 5 | NĐ 217/2026 — quản lý công tác thiết kế từ 01/7/2026 (thuvienphapluat) | https://thuvienphapluat.vn/chinh-sach-phap-luat-moi/vn/ho-tro-phap-luat/chinh-sach-moi/115336/quy-dinh-ve-quan-ly-cong-tac-thiet-ke-xay-dung-tu-1-7-2026 |
| 6 | NĐ 207/2026 — nghiệm thu Điều 22–24, thay NĐ 06/2021 (nclighting) | https://nclighting.vn/nghiem-thu-cot-den-chieu-sang/ |
| 7 | NĐ 207/2026 — thông cáo báo chí Bộ Xây dựng (moc.gov.vn, PDF) | http://moc.gov.vn/Images/editor/files/Truy%E1%BB%81n%20th%C3%B4ng%20cs/2026/9739-Thong%20cao%20bao%20chi%20Nghi%20dinh%20207_2026_ND-CP.pdf |
| 8 | NĐ 207/2026 — hoàn thiện pháp luật QLCL/thi công/bảo trì (Báo Xây dựng) | https://baomoi.com/hoan-thien-phap-luat-ve-quan-ly-chat-luong-thi-cong-va-bao-tri-cong-trinh-xay-dung-c55492405.epi |
| 9 | QĐ 1041/QĐ-BXD — Hướng dẫn xác định khối lượng công trình (Trường Tạo, 16/9/2026) | https://truongtao.com.vn/xac-dinh-khoi-luong-cong-trinh/ |
| 10 | TT 37/2026 thay TT 13/2021 từ 01/7/2026 (Trường Tạo) | https://truongtao.com.vn/thong-tu-37-2026-thay-thong-tu-13-2021/ |
| 11 | TT 38/2026/TT-BXD ban hành định mức xây dựng từ 01/7/2026 (thuvienphapluat) | https://thuvienphapluat.vn/phap-luat-nha-dat/thong-tu-382026ttbxd-ban-hanh-dinh-muc-xay-dung-tu-172026-moi-nhat-17210.html |
| 12 | TT 36/2026/TT-BXD — xác định & quản lý chi phí (cpxd.vn, nguyên văn) | https://cpxd.vn/van-ban/2026-36-tt-bxd |
| 13 | NĐ 10/2021 hết hiệu lực; TT 11/12/13/14 → TT 36/38/37/40/2026 (Tư vấn XD Đà Nẵng) | https://tuvanxaydungdn.vn/laws/detail/Pho-bien-Nghi-dinh-10-2021-ND-CP-va-04-Thong-tu-11-12-13-14-2021-TT-BXD-do-Bo-Xay-dung-ban-hanh-10/ |
| 14 | Phụ lục VI TT 13/2021 — trích toàn văn phương pháp đo bóc (§I–§6) | https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ |
| 15 | TT 13/2021/TT-BXD (luatvietnam) | https://luatvietnam.vn/xay-dung/thong-tu-13-2021-tt-bxd-208825-d1.html |
| 16 | TT 11/2021/TT-BXD — xác định & quản lý chi phí (VCCI) | https://www.vcci.com.vn/legal-document/thong-tu-112021tt-bxd-huong-dan-noi-dung-xac-dinh-va-quan-ly-chi-phi-dau-tu-xay-dung |
| 17 | TT 12/2021/TT-BXD — định mức xây dựng (accgroup) | https://accgroup.vn/thong-tu-12-2021-tt-bxd |
| 18 | Định mức sử dụng vật liệu mới nhất — cấu trúc PL VII TT 12/2021 (thuvienphapluat) | https://thuvienphapluat.vn/chinh-sach-phap-luat-moi/vn/ho-tro-phap-luat/tu-van-phap-luat/56534/dinh-muc-su-dung-vat-lieu-xay-dung-moi-nhat |
| 19 | Hao hụt vật liệu PL VII TT 38/2026 — xi măng 1,0%, gạch 1,5%, thép 2,0% (gemaipm) | https://gemaipm.com/blog/quan-ly-vat-tu-cong-truong-nhap-xuat-kiem-ke.html |
| 20 | Cách tính vật liệu + bảng hao hụt 3 khâu + định mức 11.x/12.x (xaydungclc) | https://xaydungclc.vn/cach-tinh-vat-lieu-xay-nha/ |
| 21 | Công thức % hao hụt + định mức đã gồm hao hụt thi công (rdsic) | https://rdsic.edu.vn/blog/toan/cach-tinh-va-ung-dung-cua-cong-thuc-tinh-phan-tram-hao-hut-vi-cb.html |
| 22 | NĐ 15/2021, Điều 32–33 — nhiệm vụ + quy cách hồ sơ thiết kế (accgroup) | https://accgroup.vn/dieu-32-nghi-dinh-15-2021 |
| 23 | NĐ 15/2021 — giảm quy trình thẩm định thiết kế (Kinh tế Đô thị) | https://kinhtedothi.vn/giam-quy-trinh-tham-dinh-thiet-ke-xay-dung-go-kho-cho-doanh-nghiep.html |
| 24 | NĐ 06/2021, Phụ lục VI — hồ sơ đề nghị kiểm tra nghiệm thu hoàn thành (accgroup) | https://accgroup.vn/phu-luc-vi-nghi-dinh-06-2021-nd-cp |
| 25 | NĐ 06/2021 — 54 điều, 9 phụ lục (Cộng đồng Xây dựng) | https://congdongxaydung.vn/forums/threads/cac-nghi-dinh-moi-cap-nhat-theo-luat-xay-dung-sua-doi-2020-quan-ly-chat-luong-quan-ly-chi-phi-quan-ly-du-an.2002/ |
| 26 | Các giai đoạn nghiệm thu — NĐ 06/2021 Điều 21–22 (luatduonggia) | https://luatduonggia.vn/phap-luat/cac-giai-doan-nghiem-thu-cua-cong-trinh-xay-dung/ |
| 27 | Hồ sơ nghiệm thu công trình (cleeksy) | https://cleeksy.com/blog/giai-phap/xay-dung/ho-so-nghiem-thu/ |
| 28 | Kế hoạch kiểm tra, nghiệm thu — NĐ 06/2021 Điều 13 (hocthatnhanh) | https://hocthatnhanh.vn/index.php/ke-hoach-kiem-tra-nghiem-thu-cong-viec-xay-dung-nghiem-thu-giai-doan |
| 29 | Thanh toán/quyết toán HĐXD + vốn ĐTXD — NĐ 10/2021 Điều 33–35 (thuvienphapluat) | https://thuvienphapluat.vn/phap-luat/thoi-su-phap-luat/quy-trinh-thanh-toan-quyet-toan-hop-dong-xay-dung-va-von-dau-tu-xay-dung-duoc-thuc-hien-nhu-the-nao-15174.html?rel=goi-y-cung-tag |
| 30 | Thanh toán hợp đồng XD — NĐ 37/2015 Điều 19–20 (thuvienphapluat) | https://thuvienphapluat.vn/hoi-dap-phap-luat/quy-dinh-ve-thanh-toan-hop-dong-xay-dung-nhu-the-nao-138051220.html?rel=goi-y-cung-tag |
| 31 | Điều chỉnh khối lượng/đơn giá HĐXD — NĐ 37/2015 Điều 37 (thuvienphapluat) | https://thuvienphapluat.vn/hoi-dap-phap-luat/viec-dieu-chinh-khoi-luong-va-don-gia-trong-hop-dong-xay-dung-duoc-thuc-hien-nhu-the-nao-tu-2042023-138001203.html |
| 32 | 110 ký hiệu bản vẽ XD chuẩn TCVN — TCVN 5570/5571/5572/6084/4614/7 (IIC, ĐH Xây dựng HN) | https://iic.huce.edu.vn/bai-viet/ky-hieu-ban-ve-xay-dung.html |
| 33 | TCVN 5570:2012 toàn văn (Scribd) | https://www.scribd.com/document/669706388/01-He-Thong-Ky-Hieu-Duong-Truc-Va-Duong-Net-Trong-Ban-Ve-TCVN5570-2012 |
| 34 | Tra cứu TCVN xây dựng — TCVN 5687:2010, 5574/5575:2012, 7447:2012, 4513/4474/4519 (kscongtrinh) | https://kscongtrinh.com/tra-cuu-cac-tieu-chuan-viet-nam-trong-xay-dung/ |
| 35 | Danh mục TCVN xây dựng đến 2013 — TCVN 5671/5672/5673/5686/5687:1992 (bmktcn) | http://bmktcn.com/index.php?option=com_content&task=view&id=7016&Itemid=252 |

---
*File này là nghiên cứu, không phải tư vấn pháp lý. Trước khi đưa số liệu vào hồ sơ thật, đối chiếu toàn văn văn bản gốc (Công báo / thuvienphapluat.vn) và xác nhận với cơ quan thẩm tra của dự án.*
