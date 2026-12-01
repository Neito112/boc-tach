# Bóc tách khối lượng (Quantity Takeoff) — Chuẩn & Phương pháp đo

> Tài liệu nghiên cứu generic phục vụ xây gói kiến thức bóc tách cho kiến trúc / nội thất.
> Không gắn tên sản phẩm hay bản vẽ cụ thể. Ngày nghiên cứu: 2026-11-30.
> Quy ước: mọi quy tắc dưới đây ghi rõ nguồn. Chỗ nào chỉ suy ra từ thực hành chung (không có điều khoản trích dẫn được) thì ghi rõ "thực hành chung — chưa có điều khoản trích dẫn".

---

## 0. ⚠️ CẢNH BÁO — Toàn bộ khung 2021 trong file này đã hết hiệu lực từ 01/7/2026

> **Bổ sung 2026-12-01 (v0.2.0).** Mọi trích dẫn TT 11/12/13/2021, NĐ 15/06/10/2021 trong file này — kể cả bảng §1.1 dưới đây (cột "Còn hiệu lực") — nay là **tham chiếu lịch sử**, không còn là quy định đang bắt buộc. **Không sửa nội dung gốc §1–§5** (giữ lại để đối chiếu lịch sử); khi dùng phải đọc kèm khung hiện hành.

| Nội dung | Chi tiết |
|---|---|
| **Hết hiệu lực 01/7/2026** | Luật 135/2025/QH15 + NĐ 206/207/210/217/2026/NĐ-CP bãi bỏ NĐ 15/06/10/2021; TT 36/37/38/2026/TT-BXD thay thế TT 11/12/13/2021 (TT 37/2026 giữ phần chỉ tiêu KTKT; phần đo bóc chuyển sang QĐ 1041). |
| **Hiện hành** | **QĐ 1041/QĐ-BXD** (26/6/2026, Hướng dẫn xác định khối lượng công trình — mức **tham khảo**, không phải văn bản quy phạm) + TT 36/2026 (chi phí) + TT 37/2026 (chỉ tiêu KTKT) + TT 38/2026 (định mức xây dựng, gồm Phụ lục VII định mức sử dụng vật liệu). |
| **Thuật ngữ** | "Đo bóc khối lượng" → **"xác định khối lượng công trình"**. |
| **Hệ quả** | QĐ 1041 **không còn quy tắc đo chi tiết theo từng công tác** (§5.x Phụ lục VI TT 13 cũ) — chỉ còn 6 nguyên tắc + 3 giai đoạn hình thành chi phí + 4 loại khối lượng. Các §5.x trong gói này giữ lại làm **thực hành tham chiếu**. Khối lượng từ **BIM/phần mềm đạt yêu cầu được dùng, không bắt buộc đo lại thủ công từ 2D**. |
| **Khung hiện hành đầy đủ** | Xem `research/construction-dossier.md` (§1 khung pháp lý + bảng thay thế, §1.3 độ sâu theo giai đoạn, §3 hao hụt, §4 kết cấu + MEP, §5 TCVN, §6 chỗ chưa chắc chắn). |

---

## 1. Chuẩn đo bóc tách

### 1.1. Việt Nam — văn bản pháp quy (bắt buộc với dự án dùng vốn nhà nước / lập dự toán theo quy định BXD)

| Chuẩn / văn bản | Nội dung dùng cho bóc tách | Trạng thái | Nguồn |
|---|---|---|---|
| **Thông tư 13/2021/TT-BXD** (31/8/2021, hiệu lực 15/10/2021), **Phụ lục VI — Phương pháp đo bóc khối lượng công trình** | Văn bản gốc quy định phương pháp đo bóc tại VN: hướng dẫn chung, hồ sơ đo bóc (Bảng tổng hợp + Bảng chi tiết), trình tự đo bóc, đo theo diện tích/công suất, đo theo nhóm công tác, đo theo từng công tác chủ yếu (xây, bê tông, ván khuôn, cốt thép, hoàn thiện, cửa, trần, sơn, mái, MEP, giàn giáo...). Làm tròn: kết quả thập phân lấy **3 số sau dấu phẩy**. | Còn hiệu lực; đã sửa đổi bởi TT 01/2025/TT-BXD và TT 60/2025/TT-BXD | https://luatvietnam.vn/xay-dung/thong-tu-13-2021-tt-bxd-208825-d1.html |
| **Văn bản hợp nhất 37/VBHN-BXD (2026)** | Bản hợp nhất TT 13/2021 + các lần sửa đổi (TT 01/2025, TT 60/2025...) — tra cứu tiện nhất, nội dung đo bóc vẫn ở Phụ lục VI | Bản hợp nhất mới nhất (2026) | https://luatvietnam.vn/xay-dung/van-ban-hop-nhat-37-vbhn-bxd-2026-huong-dan-xac-dinh-chi-tieu-kinh-te-ky-thuat-va-do-boc-khoi-luong-cong-trinh-438198-d5.html |
| **Thông tư 12/2021/TT-BXD** (31/8/2021) — Định mức xây dựng | Hệ thống **định mức dự toán**: mỗi công tác có mã hiệu, tên, **đơn vị tính**, thành phần công việc, hao phí vật liệu/nhân công/máy. Phụ lục II (định mức dự toán xây dựng công trình) gồm 13 chương theo nhóm công tác; Phụ lục VII là định mức sử dụng vật liệu. Khi lập BOQ/dự toán VN, tên + đơn vị tính phải khớp mã định mức. Đã sửa đổi bởi TT 09/2024, TT 08/2025, TT 60/2025. | Còn hiệu lực | https://accgroup.vn/phu-luc-2-thong-tu-12-2021-tt-bxd |
| **Thông tư 11/2021/TT-BXD** | Hướng dẫn xác định & quản lý chi phí đầu tư xây dựng (khung để đưa khối lượng đo bóc thành dự toán) | Còn hiệu lực (sửa đổi bởi TT 14/2023, TT 60/2025) | https://luatvietnam.vn/xay-dung/van-ban-hop-nhat-37-vbhn-bxd-2026-huong-dan-xac-dinh-chi-tieu-kinh-te-ky-thuat-va-do-boc-khoi-luong-cong-trinh-438198-d5.html |
| **Quyết định 451/QĐ-BXD (23/5/2017)** — Hướng dẫn đo bóc khối lượng xây dựng công trình | Văn bản hướng dẫn đo bóc trước TT 13/2021; thay thế QĐ 788/2010/QĐ-BXD. Nay chỉ còn giá trị tham khảo (đã bị thay thế về phương pháp bởi TT 13/2021 Phụ lục VI) | Đã thay thế | https://thuvienphapluat.vn/van-ban/Xay-dung-Do-thi/Quyet-dinh-451-QD-BXD-2017-cong-bo-huong-dan-do-boc-khoi-luong-xay-dung-cong-trinh-351211.aspx |
| **QĐ 788/2010/QĐ-BXD** | Hướng dẫn đo bóc cũ: bê tông không trừ thép/dây buộc; trừ khe/lỗ rỗng bê tông > 0,1 m³; ván khuôn trừ lỗ > 1 m²; hoàn thiện trừ lỗ > 0,5 m² | Đã thay thế (bởi QĐ 451/2017 rồi TT 13/2021) — chỉ tham khảo lịch sử | https://vxd.com.vn/vi/tong-hop-kinh-nghiem-khi-boc-khoi-luong-va-du-toan/ |

**Lưu ý quan trọng:** Việt Nam **không có một TCVN riêng nào quy định phương pháp đo bóc khối lượng**. Việc đo bóc được quy định bằng thông tư/hướng dẫn của Bộ Xây dựng (TT 13/2021 Phụ lục VI là gốc hiện hành) + hệ thống định mức (TT 12/2021). Các TCVN chỉ quy định về kỹ thuật thi công / nghiệm thu từng loại công tác (ví dụ TCVN về bê tông, xây...), không phải quy tắc đo. Ai viện dẫn "TCVN đo bóc" cần kiểm chứng lại số hiệu — trong quá trình tra cứu không tìm thấy TCVN nào có tên/chức năng đó.

### 1.2. Quốc tế — chuẩn đo bóc & phân loại

| Chuẩn | Tổ chức / phạm vi | Dùng cho việc gì | Nguồn |
|---|---|---|---|
| **RICS NRM 1** — Order of cost estimating & cost planning (capital building works) | RICS, Anh | Ước tính chi phí sơ bộ + lập kế hoạch chi phí theo giai đoạn thiết kế (elemental cost plan) | https://dmbquantitysurveying.com/blogs/news/measurement-that-stands-up-to-scrutiny-a-practical-nrm-introduction |
| **RICS NRM 2** — Detailed measurement for building works (bản 2012, tái bản 2021; hiệu lực 1/12/2021) | RICS, Anh; dùng rộng rãi quốc tế | **Chuẩn đo chi tiết cho công trình xây dựng (building works)** — lập BOQ / schedule of rates để đấu thầu. Gồm 3 phần + phụ lục; Phần 3 là bảng quy tắc đo theo 41 work section (xem §1.3). **Đã thay thế SMM7** (từ 1/7/2013) | https://www.designingbuildings.co.uk/wiki/NRM2 |
| **RICS NRM 3** — Order of cost estimating & cost planning for building maintenance works | RICS, Anh | Ước tính + kế hoạch chi phí bảo trì / vòng đời công trình | https://dmbquantitysurveying.com/blogs/news/measurement-that-stands-up-to-scrutiny-a-practical-nrm-introduction |
| **SMM7** — Standard Method of Measurement, 7th edition | RICS, Anh (cũ) | Tiền thân của NRM2; vẫn gặp trên hợp đồng cũ. Đo theo CAWS. Không dùng cho dự án mới theo RICS | https://www.designingbuildings.co.uk/wiki/NRM2 |
| **CESMM4** — Civil Engineering Standard Method of Measurement, 4th edition | ICE, Anh | Đo bóc **hạ tầng / dân dụng**: đường, cầu, metro, thoát nước, đào đắp, cọc... 26 work class A–Z; BOQ ngắn gọn, tách riêng method-related charges | https://qsmentor.com/guides/pomi-vs-nrm2-vs-cesmm4 |
| **POMI** — Principles of Measurement (International), 1979, tái bản 2004 | RICS/BCIS | Chuẩn nguyên tắc cấp quốc tế cho building & fit-out khi không có chuẩn quốc gia; dùng nhiều ở Trung Đông. Chỉ nêu nguyên tắc + work section (GP, A–R), chi tiết để lại cho preambles của dự án | https://qsmentor.com/guides/pomi-vs-nrm2-vs-cesmm4 |
| **ICMS** (International Cost Management Standard, 2021) | Liên minh quốc tế | Lớp phân loại hài hòa **chi phí + carbon vòng đời** phía trên các chuẩn đo (NRM/POMI/CESMM) — không phải quy tắc đo chi tiết | https://www.brainscape.com/flashcards/quantification-costing-of-construction-w-16031864/packs/22098037 |
| **ISO 12006-2:2015** — Framework for classification of information | ISO/TC 59/SC 13 | **Khung phân loại** thông tin xây dựng (không phải quy tắc đo): nền tảng cho Uniclass 2015 (Anh), OmniClass (Mỹ), CCI (châu Âu); dùng để gắn mã phân loại cho đối tượng BIM/IFC rồi mới bóc khối lượng tự động | https://tnlab.org/en/bs-iso-12006-building-construction-organization-of-information-about-construction-works-classification-and-object-oriented-frameworks/ |
| **ISO 12006-3:2007** | ISO | Khung thông tin hướng đối tượng (nền tảng dữ liệu IFC — ISO 16739) | https://tnlab.org/en/bs-iso-12006-building-construction-organization-of-information-about-construction-works-classification-and-object-oriented-frameworks/ |
| **ISO 19650 series** | ISO | Quản lý thông tin BIM (mở rộng từ ISO 12006-2); xác định Level of Information Need (EN 17412-1) — quyết định model đủ chi tiết để bóc khối lượng hay không | https://www.nature.com/articles/s41598-023-50486-6 |
| **IPMS** — International Property Measurement Standards | Liên minh quốc tế | Định nghĩa ranh giới đo diện tích sàn: IPMS 1 (mặt ngoài), IPMS 2 (mặt trong chủ đạo — internal dominant face), IPMS 3 (diện tích riêng của người sử dụng — net) | https://exayard.com/learn/standard-methods-of-measurement |
| **IS 1200** (nhiều phần) | BIS, Ấn Độ | Chuẩn đo Ấn Độ, một phần cho mỗi nghề; nguyên tắc chung: đo net tại vị trí lắp đặt, kích thước tới 0,01 m, diện tích 0,01 m², thể tích 0,01 m³, thứ tự ghi dài → rộng → cao/dày | https://qscivilcalc.com/quantity-surveying-resources/ |
| **ANZSMM 2018** | Úc + New Zealand | Chuẩn đo building Úc/NZ, 36 nghề; thay ASMM6 | https://exayard.com/learn/standard-methods-of-measurement |
| **VOB/C (DIN 18299 + ATV từng nghề)** | Đức | Quy tắc đo có hiệu lực pháp lý; mỗi nghề có ATV riêng, ngưỡng trừ lỗ nằm trong ATV | https://exayard.com/learn/standard-methods-of-measurement |

### 1.3. NRM2 — 41 work section (khung phân nhóm chuẩn quốc tế, dùng tham chiếu cho BOQ nội thất)

| Nhóm | Work section | Nhóm | Work section |
|---|---|---|---|
| 1 | Preliminaries | 22 | General joinery |
| 2 | Off-site manufactured materials, components and buildings | 23 | Windows, screens and lights |
| 3 | Demolitions | 24 | Doors, shutters and hatches |
| 4 | Alterations, repairs and conservation | 25 | Stairs, walkways and balustrades |
| 5 | Excavating and filling | 26 | Metalwork |
| 6 | Ground remediation and soil stabilisation | 27 | Glazing |
| 7 | Piling | 28 | Floor, wall, ceiling and roof finishings |
| 8 | Underpinning | 29 | Decoration |
| 9 | Diaphragm walls and embedded retaining walls | 30 | Suspended ceilings |
| 10 | Crib walls, gabions and reinforced earth | 31 | Insulation, fire stopping and fire protection |
| 11 | In-situ concrete works | 32 | Furniture, fittings and equipment |
| 12 | Precast/composite concrete | 33 | Drainage above ground |
| 13 | Precast concrete | 34 | Drainage below ground |
| 14 | Masonry | 35 | Site works |
| 15 | Structural metalwork | 36 | Fencing |
| 16 | Carpentry | 37 | Soft landscaping |
| 17 | Sheet roof coverings | 38 | Mechanical services |
| 18 | Tile and slate roof and wall coverings | 39 | Electrical services |
| 19 | Waterproofing | 40 | Transportation |
| 20 | Proprietary linings and partitions | 41 | Builder's work in connection with M&E |
| 21 | Cladding and covering | | |

Nguồn: https://www.designingbuildings.co.uk/wiki/NRM2 — https://takeoff.alvesrowe.com/guides/nrm2-work-sections

### 1.4. Nguyên tắc đo chung (áp dụng mọi chuẩn)

| Nguyên tắc | Nội dung | Nguồn |
|---|---|---|
| Đo **net, tại vị trí lắp đặt** (net as fixed in position) | Đo khối lượng/thể tích/diện tích thực tế đã lắp đặt xong, không cộng hao hụt, cắt vụn, chồng mí. Hao hụt nằm trong đơn giá, không nằm trong khối lượng (theo hệ RICS/NRM2, ANZSMM, CIQS). Ngoại lệ: thực hành Mỹ cộng thêm % hao hụt riêng cho khối lượng đặt hàng | https://exayard.com/learn/standard-methods-of-measurement — https://qscivilcalc.com/quantity-surveying-resources/ |
| Ngưỡng trừ lỗ nhỏ | Mọi chuẩn đều bỏ qua lỗ nhỏ vì vật liệu tiết kiệm được ≈ công cắt quanh. Ngưỡng **khác nhau theo nghề** (xem §2) | https://exayard.com/learn/standard-methods-of-measurement |
| Lỗ ở mép luôn trừ | Ngưỡng lỗ nhỏ chỉ áp cho lỗ nằm hoàn toàn trong diện tích đo; lỗ ở mép (ranh giới di chuyển) luôn trừ, bất kể nhỏ | https://exayard.com/learn/standard-methods-of-measurement |
| Đo theo đường tim với cong / nghiêng | Công tác cong đo theo đường tim vật liệu; mái dốc / lan can dốc đo theo **chiều dài phát triển thực** (true developed length), không đo hình chiếu bằng | https://exayard.com/learn/standard-methods-of-measurement |
| Làm tròn (NRM2) | Kích thước thô làm tròn tới **10 mm** gần nhất (≥ 5 mm làm tròn lên); khối lượng cuối làm tròn tới số nguyên; < 1 đơn vị tính là 1; thép/cốt thép tính bằng tấn tới 2 số thập phân | https://exayard.com/learn/standard-methods-of-measurement — https://legalclarity.org/bill-of-quantities-template-structure-sections-and-use/ |
| Làm tròn (VN — TT 13/2021) | Kết quả thập phân lấy **3 số sau dấu phẩy** | https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ |
| Thứ tự ghi kích thước | Dài → rộng → cao (hoặc dày) | https://qscivilcalc.com/quantity-surveying-resources/ |
| Phân biệt 3 con số | Khối lượng **chào thầu** (net đo được) ≠ khối lượng **đặt hàng** (net + hao hụt, làm tròn lên bước mua được) ≠ khối lượng **thanh toán** (đo lại theo đúng phương pháp trong hợp đồng) | https://exayard.com/learn/standard-methods-of-measurement |
| Truy vết được | Ghi số hiệu + revision bản vẽ, ngày phát hành, vùng đo, giả định; giữ lại công thức tính trong bảng bóc | https://dmbquantitysurveying.com/blogs/news/measurement-that-stands-up-to-scrutiny-a-practical-nrm-introduction |

---

## 2. Phương pháp đo theo từng hạng mục

### 2.1. Ngưỡng trừ lỗ / khoảng trống — đối chiếu VN vs NRM2

| Hạng mục | VN — TT 13/2021 Phụ lục VI | NRM2 (Anh) | Ghi chú |
|---|---|---|---|
| Xây (gạch/đá) | Không trừ khoảng trống không phải xây có diện tích **< 0,25 m²** (§5.3) | Không trừ lỗ **≤ 0,50 m²**; siết còn 0,10 m² với ống khói ở trụ/cột độc lập | VN trừ ít hơn NRM2 |
| Bê tông | Không trừ cốt thép hàm lượng < 2%, dây buộc, bản mã; không trừ lỗ rỗng **< 0,1 m³** (§5.4) | Không trừ lỗ < **0,05 m³** | |
| Ván khuôn | Không trừ lỗ rỗng **< 1 m²** (§5.5) | Không trừ lỗ (formwork) **< 5 m²** | Con số 5 m² hay bị trích nhầm sang xây/hoàn thiện — thực ra là quy tắc ván khuôn |
| Hoàn thiện (trát/láng/ốp/lát/sơn) | Không trừ lỗ rỗng/khoảng trống không hoàn thiện **< 0,25 m²** (§5.13a) | Không trừ lỗ **≤ 1,00 m²** với đa số finishes/coverings (§28–29) | |
| Kết cấu gỗ (sàn/vách/trần gỗ) | Không trừ khoảng trống/lỗ rỗng **< 0,25 m²** (§5.12) | — | |
| Kết cấu thép | Tính cả khối lượng khoét lỗ/rãnh mỗi lỗ **< 0,1 m²** (§5.11) | — | |
| Đào đắp | Không tính riêng khối lượng đất/đá khác cấp nếu **< 1 m³** (§5.2); không tính độ nở rời/co ngót/hao hụt | — | |
| Làm đường | Không trừ hố ga/hố thăm **< 1 m²** (§5.9) | — | |

Nguồn VN: https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ (trích nguyên văn Phụ lục VI TT 13/2021).
Nguồn NRM2: https://exayard.com/learn/standard-methods-of-measurement — https://measora.ai/blog/measure-square-metres-from-a-floor-plan

### 2.2. Bảng phương pháp đo chi tiết (kiến trúc + nội thất)

| Hạng mục | Đo thế nào | Đơn vị | Trừ cửa / lỗ mở? | Đo theo tim hay mặt hoàn thiện? | Chiều cao / giới hạn đo | Nguồn |
|---|---|---|---|---|---|---|
| **Tường xây** (gạch, block) | Dài × cao × dày (dày = dày khối xây **không gồm lớp trát/ốp**; tường 200 gồm trát 2 mặt 10 mm thì khối xây chỉ 180 mm). Phân loại theo vật liệu, mác vữa, chiều dày, chiều cao công trình, bộ phận | m³ (VN) / m² kèm dày (NRM2 §14) | Không trừ khoảng trống < 0,25 m² (VN); ≤ 0,5 m² (NRM2). Phần nhô ra + chi tiết liên kết gắn liền tính vào | Đo theo kích thước thiết kế; cột/trụ cùng vật liệu + thi công cùng tường thì tính vào tường; tường độc lập dài ≤ 4× dày thì tính là cột/trụ | Tới mặt dưới dầm/sàn theo bản vẽ; giao cột–dầm cùng mác thì tính vào dầm, giao trong sàn tính vào sàn (bê tông) | TT 13/2021 §5.3: https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ |
| **Vách ngăn** (thạch cao / khung xương / panel) | Dài trên mặt bằng × cao theo loại vách × số lớp tấm 2 mặt. Khung xương, tấm, bông cách âm, nẹp tính theo cùng chiều dài/diện tích | m² (tấm + khung); m (nẹp, ray) | Trừ lỗ theo ngưỡng finishes (NRM2 ≤ 1 m² không trừ; vách chỉ đứt tại lỗ cao toàn phần — full-height void). Cửa trong vách: trừ diện tích cửa lớn, nhưng hao cắt quanh bù lại | Mặt hoàn thiện của vách; vách chống cháy/cách âm đo cao tới kết cấu (vượt trần) chứ không dừng ở trần | Cao tới trần, hoặc tới mặt dưới sàn/mái với vách chống cháy, cách âm | https://www.hsmuniversity.org/us/course/con-200-quantity-takeoff-and-estimating-i/lesson-11-finishes-takeoff-drywall-paint-flooring-ceilings-doors-and-hardware — https://exayard.com/learn/standard-methods-of-measurement |
| **Cửa đi / cửa sổ** | Đo **theo bộ** (nr/cái) hoặc theo bộ phận: khung, cánh, nẹp, hộp cửa, vật liệu chèn khe, khóa, phụ kiện tự đóng/mở. Ghi rõ chất liệu, nhóm gỗ/kim loại, cách liên kết, vị trí lắp (tường gạch/bê tông/gỗ), xử lý bề mặt | cái (bộ); m (khung/nẹp); m² (kính trong cửa — xem mục kính) | Không "trừ" — bản thân cửa là hạng mục đếm riêng; diện tích cửa được trừ khỏi tường/vách/hoàn thiện theo ngưỡng §2.1 | Kích thước lỗ chờ (structural opening) hoặc kích thước cánh/khung theo schedule cửa — lấy từ **door/window schedule**, không đo ước từ ký hiệu trên mặt bằng | Cao/rộng theo schedule; bậu cửa (sill), đầu cửa (head) và mặt trong lỗ (reveal/jamb) đo riêng theo m dài hoặc m² | TT 13/2021 §5.13d: https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ — https://www.hsmuniversity.org/us/course/con-200-quantity-takeoff-and-estimating-i/lesson-11-finishes-takeoff-drywall-paint-flooring-ceilings-doors-and-hardware |
| **Ốp tường / ốp cột** (đá, gỗ, gạch, panel) | Diện tích bề mặt cần ốp **tiếp xúc với nền kết cấu**, gồm cả chỗ nối, gờ, góc, lát quanh ống/dầm chìa, nắp hố thăm. Chi tiết trang trí ở gờ/góc/giao nhau tính riêng | m²; m (chỉ/phào/nẹp viền) | Không trừ lỗ < 0,25 m² (VN); ≤ 1 m² (NRM2 finishes) | Mặt hoàn thiện (mặt ngoài lớp ốp); ốp cột đo theo chu vi cột × cao | Tới cao độ ốp theo thiết kế (ốp lửng 1,2 m thì chỉ đo tới 1,2 m; phần trên đo sơn riêng) | TT 13/2021 §5.13c: https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ |
| **Sàn** (gạch, đá, gỗ, vinyl, thảm...) | Diện tích mặt bằng từng phòng, đo tới **mặt trong của tường** (net). Ngưỡng cửa: đóng phòng tại tim cửa; dải ngưỡng tính theo phòng mà lớp hoàn thiện chạy qua | m²; m (len chân tường/skirting, nẹp chuyển tiếp) | Không trừ lỗ ≤ 1 m² (NRM2 §28 — cột, hộp kỹ thuật nhỏ trong phòng vẫn tính); trừ giếng thang / lỗ sàn lớn | Mặt hoàn thiện trong phòng (net internal face) — khác với diện tích sàn xây dựng GIA (đo cả tường bao) | — | https://measora.ai/blog/measure-square-metres-from-a-floor-plan — https://www.hsmuniversity.org/us/course/con-200-quantity-takeoff-and-estimating-i/lesson-11-finishes-takeoff-drywall-paint-flooring-ceilings-doors-and-hardware |
| **Trần** (thạch cao, tấm, lam...) | Diện tích trên mặt bằng (bằng diện tích sàn phòng), điều chỉnh theo giật cấp/bulkhead. Tấm trần, hệ khung xương/ty treo, nẹp viền tính riêng hoặc theo hệ | m² (tấm); m (khung/ty/nẹp — hoặc gộp theo hệ trần) | Không trừ lỗ nhỏ (đèn, miệng gió...) theo ngưỡng finishes; bulkhead đo mặt đứng riêng (m² hoặc m dài × cao) | Mặt dưới trần hoàn thiện; cao độ trần lấy từ mặt cắt / ghi chú cao độ, không lấy số "thông thường" | Từ sàn tới mặt dưới trần; giật cấp đo từng cao độ riêng | TT 13/2021 §5.13đ: https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ — https://measora.ai/blog/painting-and-decorating-takeoff |
| **Trát / láng / bả / sơn** | Diện tích bề mặt cần hoàn thiện **tiếp xúc với nền kết cấu**, gồm khe nối, bờ, góc, chỗ giao cắt phẳng, phần lõm/lồi. Sơn ống: dài × chu vi ống (không trừ/thêm mặt bích, van, giá treo). Sơn thép: không tính chi tiết từng tấm nối/đinh tán/bu lông | m² (tường/trần/sàn); m² hoặc m (ống — dài × chu vi); cái (cửa tính theo mặt — mỗi mặt cửa tính riêng) | Không trừ lỗ < 0,25 m² (VN); ≤ 1 m² (NRM2 trang trí §29). **Lưu ý:** diện tích đo để báo giá (giữ cửa nhỏ trong diện tích, theo PCA P10) ≠ diện tích thực phủ sơn để mua sơn (trừ lỗ thật, × số lớp) | Mặt hoàn thiện; tường = chu vi phòng × cao | Tường: sàn → trần; sơn vá/dặm sau lắp đặt với thép sơn trước được cộng thêm | TT 13/2021 §5.13b,g: https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ — https://measora.ai/blog/painting-and-decorating-takeoff — https://www.tectonicbid.com/guides/painting-takeoff-guide |
| **Lan can / tay vịn** | Tay vịn đo theo chiều dài **phát triển trên dốc** (slope length), không đo hình chiếu bằng. Baluster/con tiện đếm theo cái hoặc theo m dài hệ; chân đế/nẹp tính riêng | m (tay vịn, thanh ngang — đo trên dốc); cái (trụ/baluster); m² (tấm kính lan can) | — | Đường tim tay vịn | Tới cao độ tay vịn theo thiết kế (thường 900–1100 mm) | https://exayard.com/learn/standard-methods-of-measurement — https://blog.quantiflow.co.uk/blog/nrm2-stair-measurement |
| **Cầu thang** | **NRM2:** thang đúc sẵn/lắp thành bộ → đếm theo **cái (nr)**, kèm mô tả kích thước + tham chiếu bản vẽ chi tiết; thang BTCT đổ tại chỗ → tách ra: bê tông m³ (§11) + ván khuôn m² + cốt thép kg/tấn. Lan can/tay vịn không liền khối với thang đo riêng; nẹp hoàn thiện sau lắp đặt đo theo §22 (general joinery) | cái (thang bộ); m³/m²/kg (thang BTCT tại chỗ); m (tay vịn) | — | — | Chiều cao đo từ mặt sàn kết cấu tầng dưới tới mặt sàn kết cấu tầng trên (structural floor to structural floor) | https://blog.quantiflow.co.uk/blog/nrm2-stair-measurement — https://blog.quantiflow.co.uk/blog/staircase-takeoff |
| **Đồ nội thất** (tủ, kệ, bàn, giường, quầy...) | **NRM2 §32 Furniture, fittings and equipment:** đếm theo cái (nr) kèm mô tả kích thước + vật liệu + phụ kiện; đồ đóng tại chỗ theo m dài (quầy/tủ bếp chạy dài) hoặc m² (mặt bàn/đợt). Phụ kiện (bản lề, ray, tay nắm) hoặc gộp trong giá bộ, hoặc đếm riêng | cái; m (tủ/quầy chạy dài); m² (mặt bàn, đợt kệ) | — | Kích thước phủ bì hoàn thiện (W × D × H) | — | https://www.designingbuildings.co.uk/wiki/NRM2 (mục §32) |
| **Kính** (vách kính, cửa kính, lan can kính, gương) | Diện tích tấm kính theo kích thước phủ bì (rộng × cao), phân loại theo loại kính (cường lực, dán, hộp, low-e...), chiều dày, xử lý cạnh. Khung/đố/kẹp chân/keo tính riêng theo m dài hoặc bộ | m² (tấm kính); m (khung/nẹp/keo); cái (kẹp, bản lề) | Trừ theo ngưỡng finishes khi kính nằm trong diện tích tường/trần đo; bản thân tấm kính đo đủ diện tích phủ bì | Mặt kính hoàn thiện; vách kính đo theo diện tích mặt đứng | Tới cao độ vách theo thiết kế | NRM2 §27 Glazing: https://www.designingbuildings.co.uk/wiki/NRM2 — thực hành chung (chưa có điều khoản trích dẫn riêng) |
| **Đá** (ốp lát đá tự nhiên/nhân tạo, mặt bếp, bậc thang) | Diện tích ốp/lát (m²) + chiều dày đá ghi trong mô tả; mặt bếp/bậc thang đo theo m dài (kèm rộng bản) hoặc m²; chỉ đá, phào đá đo theo m dài; hao cắt/bể nằm trong đơn giá | m² (ốp/lát); m (mặt bếp, bậc, chỉ, phào, bậu); cái (chậu rửa âm đá — nếu tách riêng) | Không trừ lỗ < 0,25 m² (VN, theo §5.13 hoàn thiện) | Mặt hoàn thiện đá | — | TT 13/2021 §5.13 (ốp/lát): https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ |
| **Kim loại** (khung thép, inox, nhôm, tay nắm...) | Kết cấu thép: khối lượng thanh/tấm thép tạo thành, gồm mối nối chồng theo tiêu chuẩn, cắt xiên/vát, khoét lỗ < 0,1 m²; gồm bu lông/đai ốc/con kê, **không gồm** bu lông gá lắp tạm. Nhôm/kính, inox trang trí: m dài hoặc m² theo hệ | kg / tấn (kết cấu thép); m (khung, nẹp); m² (tấm ốp kim loại) | — | Đường tim cấu kiện thép; mặt hoàn thiện với tấm ốp | — | TT 13/2021 §5.11: https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ |
| **Len chân tường / phào / chỉ** | Chiều dài chạy dọc chân tường/trần, đo theo mặt hoàn thiện | m | Trừ độ rộng cửa đi qua (len không chạy qua cửa); NRM2: finishes hẹp ≤ 600 mm đo theo **m dài** thay vì m² | Mặt hoàn thiện | — | https://measora.ai/blog/measure-square-metres-from-a-floor-plan — https://www.hsmuniversity.org/us/course/con-200-quantity-takeoff-and-estimating-i/lesson-11-finishes-takeoff-drywall-paint-flooring-ceilings-doors-and-hardware |

### 2.3. Cách làm việc thực tế khi bóc (quy trình)

| Bước | Việc làm | Nguồn |
|---|---|---|
| 1 | Nghiên cứu + kiểm tra bản vẽ, tài liệu kèm theo; yêu cầu thiết kế giải thích chỗ chưa rõ | TT 13/2021 §2.1: https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ |
| 2 | Lập Bảng chi tiết khối lượng: liệt kê công việc → chia thành công tác cụ thể, ưu tiên theo quy cách phân biệt trong định mức/đơn giá đã công bố; tên + đơn vị khớp mã định mức | TT 13/2021 §2.2: https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ |
| 3 | Đo bóc từng phòng (room-by-room): 1 dòng/phòng với diện tích sàn, chu vi, cao trần, lỗ cửa/sổ, mã hoàn thiện từ finish schedule — rồi cộng dồn theo loại hoàn thiện | https://www.hsmuniversity.org/us/course/con-200-quantity-takeoff-and-estimating-i/lesson-11-finishes-takeoff-drywall-paint-flooring-ceilings-doors-and-hardware |
| 4 | Đọc schedule trước, đo sau: room finish schedule, partition type schedule, door schedule, hardware schedule quyết định chủng loại + cao độ | https://www.hsmuniversity.org/us/course/con-200-quantity-takeoff-and-estimating-i/lesson-11-finishes-takeoff-drywall-paint-flooring-ceilings-doors-and-hardware |
| 5 | Tổng hợp vào Bảng tổng hợp khối lượng sau khi làm tròn; rà soát: đủ danh mục, đúng tên/đơn vị/diễn giải, đủ thông tin để xác định chi phí | TT 13/2021 §2.4–2.5: https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ |
| 6 | Ghi rõ nguồn số liệu: số hiệu bản vẽ, revision, phần mềm nào thống kê (nếu dùng số liệu phần mềm/BIM thì ghi rõ cách xác định + kiểm tra lại theo hướng dẫn) | TT 13/2021 §I.5, §1.4c: https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ |

---

## 3. Định dạng BOQ / dự toán

### 3.1. Cấu trúc bảng BOQ chuẩn (NRM2 + thực hành chung)

| Cột | Nội dung | Nguồn |
|---|---|---|
| Item No. / Mã hạng mục | Số thứ tự ổn định, không đánh lại khi bản vẽ đổi (vd 28.1, 28.2...) — để tham chiếu trong câu hỏi thầu, biến động, thanh toán | https://boqcalc.com/blog/boq-template — https://www.contractorcounter.com/blog/what-is-a-bill-of-quantities |
| Description (Mô tả) | Đủ cụ thể để báo giá không cần hỏi lại: vật liệu + kích thước + vị trí + tiêu chuẩn hoàn thiện. Vd: "Tấm thạch cao 12,5 mm chống ẩm ốp tường, bả + sơn 2 lớp" — không viết "thạch cao" chung chung | https://www.contractorcounter.com/blog/what-is-a-bill-of-quantities |
| Unit (Đơn vị) | m / m² / m³ / kg / tấn / cái (nr) / bộ — theo đúng cách nghề đó báo giá | https://boqcalc.com/blog/boq-template |
| Quantity (Khối lượng) | Đo từ bản vẽ, có diễn giải công thức trong bảng chi tiết | https://www.contractorcounter.com/blog/what-is-a-bill-of-quantities |
| Rate (Đơn giá) | Do nhà thầu điền (vật liệu + nhân công + máy, gộp hoặc tách) | https://boqcalc.com/blog/boq-template |
| Amount (Thành tiền) | Quantity × Rate | https://www.contractorcounter.com/blog/what-is-a-bill-of-quantities |

**Thứ tự sắp xếp trong BOQ theo NRM2:** đo khối trước (m³) → diện tích (m²) → dài (m) → đếm (cái) → trọn gói (item); trong mỗi nhóm, hạng mục chỉ nhân công đứng trước hạng mục nhân công + vật liệu; trong mỗi nhóm xếp từ rẻ tới đắt.
Nguồn: https://legalclarity.org/bill-of-quantities-template-structure-sections-and-use/

### 3.2. Các phần của một bộ BOQ hoàn chỉnh (NRM2)

| Phần | Nội dung |
|---|---|
| Form of tender | Mẫu chào thầu + chứng nhận chào thầu độc lập |
| Summary (Bảng tổng hợp) | Tổng hợp thành tiền từng Bill/section về 1 trang |
| Preliminaries | Chi phí không gắn với công tác đo được: lán trại, bảo hiểm, vận chuyển, quản lý... |
| Các Bill theo work section | 41 work section NRM2 (§1.3) hoặc theo trade (xem §3.3) |
| Provisional sums | Khoản tạm tính cho công việc chưa định nghĩa được (vd thiết bị chưa chọn) — tách riêng, không giấu trong trade section |
| Prime cost sums (PC sums) | Khoản chi cho vật tư/thiết bị do chủ đầu tư chỉ định nhà cung cấp |
| Contingency | Dự phòng (ghi riêng) |

Nguồn: https://legalclarity.org/bill-of-quantities-template-structure-sections-and-use/ — https://boqcalc.com/blog/boq-template

### 3.3. Cách phân nhóm hạng mục

| Cách phân nhóm | Khi nào dùng | Ưu điểm | Nguồn |
|---|---|---|---|
| **Theo trade / work section** (truyền thống) | Đấu thầu theo gói thầu nghề: nề, mộc, sơn, kính, đá... | Nhà thầu từng nghề báo giá quen thuộc; dễ chia gói thầu | https://legalclarity.org/bill-of-quantities-template-structure-sections-and-use/ |
| **Theo element** (theo cấu kiện) | So sánh phương án thiết kế / đối chiếu cost plan (NRM1) | So sánh chi phí từng cấu kiện (tường ngoài, mái, hoàn thiện nội thất...) giữa các phương án | https://legalclarity.org/bill-of-quantities-template-structure-sections-and-use/ |
| **Theo khu vực / tầng / phòng** | Nội thất, fit-out: mỗi tầng/khu vực/phòng là 1 section, bên trong chia theo trade | Chủ đầu tư hỏi theo phòng; dễ kiểm tra thiếu đủ theo mặt bằng; khớp cách đo room-by-room (§2.3) | Thực hành chung — suy ra từ phương pháp đo theo phòng: https://www.hsmuniversity.org/us/course/con-200-quantity-takeoff-and-estimating-i/lesson-11-finishes-takeoff-drywall-paint-flooring-ceilings-doors-and-hardware |
| **Theo work package** | Gói thầu do chủ đầu tư định nghĩa, có thể gộp nhiều trade | Linh hoạt theo cách chia thầu thực tế | https://legalclarity.org/bill-of-quantities-template-structure-sections-and-use/ |
| **Theo trình tự thi công** | BOQ nhỏ/vừa | Dễ đối chiếu với tiến độ thi công | https://boqcalc.com/blog/boq-template |

**Khuyến nghị cho gói nội thất:** phân nhóm 2 cấp — cấp 1 theo **khu vực/tầng/phòng**, cấp 2 theo **trade** (NRM2 §20–32: vách, ốp, mộc, cửa, kính, hoàn thiện, trang trí, trần treo, nội thất rời). Preliminaries + Provisional sums + Summary để riêng đầu/cuối.

### 3.4. Mẫu Bảng chi tiết khối lượng (VN — TT 13/2021 Phụ lục VI, khoản 2 mục III)

| (1) STT | (2) Ký hiệu bản vẽ | (3) Mã hiệu công tác | (4) Danh mục công tác | (5) Đơn vị tính | (6) Số bộ phận giống nhau | (7) Diễn giải tính toán | (8) Khối lượng 1 bộ phận | (9) = (6)×(8) Khối lượng toàn bộ | (10) Ghi chú |
|---|---|---|---|---|---|---|---|---|---|

Yêu cầu: cột (7) ghi rõ công thức + cơ sở tính; ký hiệu khớp bản vẽ thiết kế; tên + đơn vị khớp mã định mức (nếu có).
Nguồn: https://luatvietnam.vn/xay-dung/thong-tu-13-2021-tt-bxd-208825-d1.html

---

## 4. Bảng vật liệu nội thất thường dùng + đơn vị tính

| Nhóm vật liệu | Vật liệu cụ thể | Đơn vị tính thường dùng | Ghi chú khi bóc |
|---|---|---|---|
| **Đá** | Đá granite, marble, đá nhân tạo (quartz, solid surface), đá bazan | m² (ốp/lát); m (mặt bếp, bậc, chỉ, phào, bậu cửa); tấm (slab — khi đặt hàng) | Ghi chiều dày + chủng loại + xử lý bề mặt (bóng/mờ/khò) trong mô tả; hao cắt nằm trong đơn giá |
| **Gỗ** | Gỗ tự nhiên (sồi, óc chó, teak...), gỗ công nghiệp (MDF, HDF, plywood phủ melamine/laminate/veneer), gỗ nhựa | m³ (kết cấu gỗ, TT 13 §5.12); m² (ốp/ván sàn/vách gỗ); m (phào, nẹp, tay vịn); cái (đồ rời) | Ghi nhóm gỗ + quy cách + xử lý bề mặt; sàn/vách/trần gỗ không trừ lỗ < 0,25 m² (VN) |
| **Kính** | Kính cường lực, kính dán an toàn, kính hộp, kính low-e, gương, kính mờ | m² (tấm); m (khung/nẹp/keo); cái (kẹp, bản lề, tay nắm) | Ghi loại kính + chiều dày + xử lý cạnh; khung tính riêng |
| **Kim loại** | Thép (kết cấu + trang trí), inox 304/201, nhôm (hệ cửa/vách), đồng, đồng thau | kg / tấn (kết cấu thép); m (khung, nẹp, tay vịn); m² (tấm ốp) | Thép: gồm bu lông/đai ốc, không gồm bu lông gá tạm (TT 13 §5.11) |
| **Sơn / bả / vecni** | Sơn nước nội thất, sơn dầu, sơn PU, sơn epoxy, bả matit, vecni, sơn chống cháy | m² (tường/trần); m (ống — dài × chu vi); cái (cửa — tính theo mặt); lít/kg (khi đặt hàng sơn — quy đổi từ m² × số lớp ÷ độ phủ) | Ghi hệ sơn + số lớp + chủng loại bề mặt (mờ/bóng); diện tích báo giá ≠ diện tích mua sơn (xem §2.2 mục sơn) |
| **Gạch / ceramic** | Gạch men, gạch porcelain, gạch mosaic, gạch bông, gạch thẻ | m² (ốp/lát); viên (khi đặt hàng — quy đổi); m (chỉ gạch, nẹp) | Ghi kích thước viên + mạch ron + kiểu lát (xương cá, thẳng...); chi tiết trang trí gờ/góc tính riêng |
| **Thạch cao / tấm** | Tấm thạch cao (thường/chống ẩm/chống cháy), tấm cemboard, tấm PVC, tấm acoustic | m² (tấm); m (khung xương, nẹp); cái (tấm trần 600×600 — đếm tấm khi đặt hàng) | Vách: nhân số lớp tấm 2 mặt; trần: tấm + hệ khung/ty treo tính riêng hoặc theo hệ |
| **Sàn** | Sàn gỗ, sàn vinyl/SPC, thảm, sàn epoxy, sàn đá mài (terrazzo) | m²; m (len chân tường, nẹp chuyển tiếp) | Đo net từng phòng tới mặt trong tường; thảm: m² + ghi khổ cuộn |
| **Trần** | Trần thạch cao phẳng/giật cấp, trần nhôm, trần gỗ lam, trần xuyên sáng | m²; m (phào, nẹp, khung xương) | Giật cấp/bulkhead đo mặt đứng riêng |
| **Giấy dán tường / vải bọc** | Giấy dán tường, vải nỉ bọc tường, da | m²; cuộn (khi đặt hàng — quy đổi từ m² ÷ diện tích/cuộn + hao nối hoa văn) | Ghi khổ giấy + mẫu hoa (hao nối hoa văn lớn hơn giấy trơn) — thực hành chung |
| **Nhựa / composite** | Tấm PVC, lam nhựa, tấm compact HPL (vách vệ sinh), solid surface | m² (tấm); m (lam, nẹp); cái (vách vệ sinh — theo khoang) | Vách vệ sinh compact: đếm theo khoang (cái) kèm phụ kiện |
| **Vật liệu cách âm / cách nhiệt** | Bông khoáng, bông thủy tinh, xốp XPS, cao su non | m² (tấm/cuộn); m³ (đổ/xịt — ít gặp nội thất) | Thường gộp trong hệ vách/trần/sàn; tách riêng khi cần báo giá vật liệu |
| **Phụ kiện / thiết bị** | Bản lề, ray trượt, tay nắm, khóa, thiết bị vệ sinh, đèn, công tắc | cái (bộ) | Đếm theo cái; ghi rõ chủng loại + hãng (nếu chỉ định) trong mô tả |

Nguồn đơn vị tính: hệ thống định mức TT 12/2021 (tên + đơn vị khớp mã định mức) — https://accgroup.vn/phu-luc-2-thong-tu-12-2021-tt-bxd ; phân loại theo NRM2 §20–32 — https://www.designingbuildings.co.uk/wiki/NRM2 ; cách đo theo TT 13/2021 §5.13 — https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/

---

## 5. Nguồn tham khảo đầy đủ

| # | Nguồn | URL |
|---|---|---|
| 1 | Thông tư 13/2021/TT-BXD (luatvietnam) | https://luatvietnam.vn/xay-dung/thong-tu-13-2021-tt-bxd-208825-d1.html |
| 2 | Văn bản hợp nhất 37/VBHN-BXD 2026 | https://luatvietnam.vn/xay-dung/van-ban-hop-nhat-37-vbhn-bxd-2026-huong-dan-xac-dinh-chi-tieu-kinh-te-ky-thuat-va-do-boc-khoi-luong-cong-trinh-438198-d5.html |
| 3 | QĐ 451/QĐ-BXD 2017 (thuvienphapluat) | https://thuvienphapluat.vn/van-ban/Xay-dung-Do-thi/Quyet-dinh-451-QD-BXD-2017-cong-bo-huong-dan-do-boc-khoi-luong-xay-dung-cong-trinh-351211.aspx |
| 4 | Phụ lục VI TT 13/2021 — trích toàn văn (kiemdinhxaydungmiennam) | https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ |
| 5 | TT 12/2021/TT-BXD — định mức xây dựng (accgroup) | https://accgroup.vn/phu-luc-2-thong-tu-12-2021-tt-bxd |
| 6 | Kinh nghiệm đo bóc + QĐ 788/2010 (vxd) | https://vxd.com.vn/vi/tong-hop-kinh-nghiem-khi-boc-khoi-luong-va-du-toan/ |
| 7 | NRM thực hành (DMB QS) | https://dmbquantitysurveying.com/blogs/news/measurement-that-stands-up-to-scrutiny-a-practical-nrm-introduction |
| 8 | NRM2 — Designing Buildings Wiki | https://www.designingbuildings.co.uk/wiki/NRM2 |
| 9 | NRM2 41 work sections (Kestrel) | https://takeoff.alvesrowe.com/guides/nrm2-work-sections |
| 10 | POMI vs NRM2 vs CESMM4 (QS Mentor) | https://qsmentor.com/guides/pomi-vs-nrm2-vs-cesmm4 |
| 11 | Standard methods of measurement — tổng quan + ngưỡng trừ + làm tròn (Exayard) | https://exayard.com/learn/standard-methods-of-measurement |
| 12 | IS 1200 — quy tắc chung (QSCivilCalc) | https://qscivilcalc.com/quantity-surveying-resources/ |
| 13 | ISO 12006 series (TNLab) | https://tnlab.org/en/bs-iso-12006-building-construction-organization-of-information-about-construction-works-classification-and-object-oriented-frameworks/ |
| 14 | ISO 12006-2 / IFC / QTO tự động (Nature) | https://www.nature.com/articles/s41598-023-50486-6 |
| 15 | BOQ template — cấu trúc + thứ tự sắp xếp (LegalClarity) | https://legalclarity.org/bill-of-quantities-template-structure-sections-and-use/ |
| 16 | BOQ là gì + ví dụ (ContractorCounter) | https://www.contractorcounter.com/blog/what-is-a-bill-of-quantities |
| 17 | BOQ template 2026 (BoqCalc) | https://boqcalc.com/blog/boq-template |
| 18 | Finishes takeoff — drywall/paint/flooring/ceiling/door (HSM University) | https://www.hsmuniversity.org/us/course/con-200-quantity-takeoff-and-estimating-i/lesson-11-finishes-takeoff-drywall-paint-flooring-ceilings-doors-and-hardware |
| 19 | Painting takeoff (Tectonic) | https://www.tectonicbid.com/guides/painting-takeoff-guide |
| 20 | Painting & decorating takeoff (Measora) | https://measora.ai/blog/painting-and-decorating-takeoff |
| 21 | Đo m² từ mặt bằng (Measora) | https://measora.ai/blog/measure-square-metres-from-a-floor-plan |
| 22 | NRM2 stair measurement (Quantiflow) | https://blog.quantiflow.co.uk/blog/nrm2-stair-measurement |
| 23 | Staircase takeoff NRM2 (Quantiflow) | https://blog.quantiflow.co.uk/blog/staircase-takeoff |

## 6. Chỗ chưa chắc chắn / cần kiểm chứng thêm

| # | Vấn đề | Trạng thái |
|---|---|---|
| 1 | Không tìm thấy **TCVN nào quy định phương pháp đo bóc** — kết luận "VN không có TCVN đo bóc, chỉ có thông tư BXD" dựa trên việc tra cứu không ra + vai trò của TT 13/2021; cần đối chiếu thêm với danh mục TCVN ngành xây dựng nếu muốn khẳng định tuyệt đối | Chưa khẳng định tuyệt đối |
| 2 | Số chương cụ thể trong Phụ lục II TT 12/2021 cho từng nhóm hoàn thiện (trát/ốp/lát/sơn/trần/cửa) — chưa tra được danh mục chương đầy đủ từ nguồn mở trong lần này | Chưa tra |
| 3 | Ngưỡng trừ lỗ NRM2 theo từng work section chi tiết (vd §28 vs §29 vs §20) — các nguồn thứ cấp thống nhất ở mức 1,00 m² cho finishes và 0,50 m² cho masonry, nhưng con số chính xác theo từng điều khoản cần đối chiếu bản NRM2 gốc (tài liệu trả phí của RICS) | Cần bản gốc |
| 4 | Quy tắc đo kính (§27), đồ nội thất (§32), ốp/cladding (§21) theo NRM2 — chỉ có tên work section + thực hành chung, chưa trích được điều khoản chi tiết từ bản gốc | Cần bản gốc |
| 5 | TT 60/2025/TT-BXD (30/12/2025) sửa đổi TT 12/2021 + TT 13/2021 — nội dung sửa đổi cụ thể phần đo bóc chưa đọc kỹ; bản hợp nhất 37/VBHN-BXD 2026 là nguồn tra cứu mới nhất | Cần đọc VBHN |
| 6 | Đơn giá / hao phí vật liệu cụ thể (vd hao hụt đá, gạch bao nhiêu %) nằm trong định mức TT 12/2021 Phụ lục VII — chưa bóc chi tiết từng mã | Ngoài phạm vi lần này |
