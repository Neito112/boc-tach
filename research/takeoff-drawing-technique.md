# Kỹ thuật vẽ hồ sơ bóc tách (Takeoff Drawing Technique)

> Nghiên cứu bổ sung cho gói `boc-tach` v0.1.1. Ngày: 2026-12-01.
> Quy ước: mọi số đều từ nguồn thật (web / văn bản pháp quy / file dữ liệu Lobby); chỗ nào chưa tra được ghi rõ "chưa tra được", không bịa số, không bịa điều khoản.
> Tài liệu này nói về **cách vẽ / trình bày** hồ sơ bóc tách, khác với `research/standards-and-methods.md` (phương pháp đo + ngưỡng trừ lỗ) và `rules/takeoff-rules.md` (quy tắc đo theo đối tượng).

---

## 0. Phát hiện quan trọng — đọc trước

| # | Phát hiện | Nguồn |
|---|---|---|
| 0.1 | **TT 13/2021 Phụ lục VI KHÔNG bắt buộc "bản vẽ đo bóc".** Hồ sơ đo bóc theo §II.1.1 chỉ gồm: Bảng tổng hợp khối lượng xây dựng, Bảng chi tiết khối lượng công tác xây dựng, các Bảng thống kê chi tiết (nếu có). Không có thành phần nào tên "bản vẽ đo bóc" hay "hình vẽ tính toán" | TT 13/2021 Phụ lục VI §II.1.1 — https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ |
| 0.2 | **Liên kết BOQ ↔ bản vẽ mà pháp quy bắt buộc chỉ có 2 điểm:** cột (2) "Ký hiệu bản vẽ" trong mẫu Bảng chi tiết (§III khoản 2), và §II.1.4c — "Các ký hiệu dùng trong Bảng chi tiết phải phù hợp với ký hiệu đã thể hiện trong bản vẽ thiết kế" | TT 13/2021 Phụ lục VI §II.1.4c, §III — nguồn như trên |
| 0.3 | **Bản vẽ đo bóc (tô màu / đánh dấu / sketch tính toán) là thực hành nghề, không phải yêu cầu pháp quy.** Giá trị của nó là tính kiểm chứng được: người thứ ba cầm bản vẽ + bảng diễn giải phải lần ra được mỗi con số đến từ đâu. Không có nó, BOQ vẫn hợp lệ theo TT 13/2021 nhưng khó kiểm tra, khó đối chiếu khi bản vẽ đổi | Thực hành QS quốc tế — https://www.isbmlibrary.com/books/estimating-costing/chapter/quantity-take-off-principles-and-documentation (§3.2, §7); https://www.agileconstructionservice.com/blog/marked-up-plans-auditable-takeoffs |
| 0.4 | **VN không có TCVN nào quy định riêng "bản vẽ đo bóc".** Các TCVN chỉ quy định cách trình bày bản vẽ chung (nét, dim, ký hiệu, khung tên — xem §4). Cách tô/đánh dấu hạng mục đo là quy ước nội bộ của đơn vị lập BOQ, phải ghi thành legend trên từng tờ | Kết luận từ tra cứu §4 (chỉ xác minh được tên + số hiệu TCVN, không tìm thấy TCVN về đo bóc) |

---

## 1. Bản vẽ đo bóc (takeoff drawing) gồm những gì

Một bộ hồ sơ đo bóc đầy đủ có 4 lớp tài liệu liên kết 2 chiều (billed quantity → abstract → dimension entry → drawing reference, và ngược lại). Bản vẽ đo bóc là lớp "drawing reference" được đánh dấu.

| Thành phần | Vẽ / trình bày thế nào | Nguồn |
|---|---|---|
| **Bản vẽ gốc giữ nguyên** | Luôn giữ 1 bản gốc không sửa. Mọi đánh dấu đo bóc làm trên **bản sao** (in giấy tô màu, hoặc layer/file markup riêng trong CAD/PDF). Người kiểm tra đối chiếu bản markup với bản gốc | ISBM ch.3 §3.2: "Use colour or electronic annotations to show measured areas, but retain an unaltered original" |
| **Tô màu / hatch từng hạng mục đo** | Mỗi dòng BOQ = 1 màu (hoặc 1 mẫu hatch) riêng trên bản vẽ. Vd: vách = xanh lá, kính = xanh nhạt, sàn gỗ = nâu. Cùng 1 hạng mục ở nhiều vị trí thì cùng 1 màu. Vùng đã đo tô kín; vùng chưa đo để trắng — nhìn lướt là thấy sót | https://www.agileconstructionservice.com/blog/marked-up-plans-auditable-takeoffs ("Each line item gets its own color and label"); ISBM §3.2 |
| **Tag / bubble mã hạng mục** | Mỗi vùng đo gắn 1 tag hình tròn/bong bóng chứa mã BOQ (vd `21.01`, `23.01`) + số thứ tự vùng (vd `21.01-01`, `21.01-02`). Tag đặt bằng leader line trỏ đúng vào vùng đo, không đè lên dim gốc. Mã trên tag **khớp đúng** mã trong Bảng chi tiết | Thực hành chung — chưa có điều khoản trích dẫn; nguyên tắc khớp ký hiệu theo TT 13/2021 §II.1.4c |
| **Dim đo bóc riêng** | Dim phục vụ đo bóc vẽ trên layer riêng (vd `HX-XD-DIM`), tách khỏi dim thiết kế gốc. Chuỗi đo theo hướng hạng mục; tổng đóng kín để dạng tham chiếu `(…)` (ISO 129-1). Vách xiên dim aligned theo hướng vách, dày đo vuông góc | ISO 129-1:2018 (chuỗi tham chiếu); thực hành Lobby — `research/user-drawing-knowledge.md` §5 |
| **Legend / chú giải trên từng tờ** | Mỗi tờ markup đều có legend: màu/hatch ↔ mã BOQ ↔ tên hạng mục ↔ đơn vị. Không có legend thì markup vô dụng với người khác (phải mở bảng BOQ mới đọc được) | Agile: "Keep the legend on every sheet" |
| **Khung tên + revision** | Ghi rõ: số hiệu bản vẽ + revision + ngày phát hành, vùng đo (tầng/phòng/trục), người đo, ngày đo. Bản vẽ đổi revision → chỉ cập nhật các vùng bị ảnh hưởng (overlay bản mới lên markup cũ để thấy chỗ đổi) | ISBM §1.1 (xác nhận drawing numbers, revision status trước khi đo); Agile (addenda) |
| **Hình vẽ tính toán kèm theo** | Sketch đo (xem §2) đính kèm sau Bảng chi tiết, hoặc vẽ ngay trên tờ markup ở vùng trống. Mỗi sketch mang mã BOQ tương ứng | ISBM ch.3 §4 (squaring) |

---

## 2. Hình vẽ tính toán (sketch đo)

Sketch là hình vẽ tay / vẽ nhanh kèm công thức, để người kiểm tra **nhìn hình là hiểu số đo lấy từ đâu** mà không cần mở CAD.

| Dạng hình | Ghi số đo lên hình thế nào | Công thức viết kèm |
|---|---|---|
| Hình chữ nhật (vách, sàn, tường, tấm kính) | Ghi dài × rộng (hoặc dài × cao) ngay trên 2 cạnh hình; dim line + giá trị + đơn vị (m/mm). Thứ tự: dài → rộng → cao/dày | `A = L × H` (vd `5,473 × 3,0 = 16,42 m²`). Thứ tự ghi dài → rộng → cao theo IS 1200 / thực hành chung |
| Hình phức tạp (chữ L, vách gấp khúc, mặt bằng méo) | **Chia nhỏ thành các hình chuẩn** (chữ nhật, tam giác) rồi cộng/trừ từng phần; mỗi phần đánh số ① ② ③ trên hình; phần trừ (lỗ cửa, khoảng trống) vẽ nét đứt + ghi dấu trừ | ISBM §4: "For irregular shapes, divide the shape into suitable regular parts and add or subtract their quantities"; `Aw = L × H − ΣAo` (diện tích tường net = dài × cao − tổng diện tích lỗ) |
| Hình tròn / cung | Ghi bán kính R + tâm (hoặc dây + võng nếu chỉ đo được 2 số đó); cung ghi chiều dài cung, không ghi hình chiếu | Thực hành Lobby: cung lớn dây 11.869,1, võng 94,7, R 185.000 — `research/user-drawing-knowledge.md` §1.12 |
| Đếm theo cái (cửa, thiết bị, block) | Khoanh tròn từng vị trí trên hình + đánh số thứ tự (1, 2, 3…); ghi tổng số + kích thước từng loại bên cạnh | `n cái × (W × H)`; vd cửa: `2 cái × (0,9 × 2,2)` |
| Thứ tự đo trên hình | Đo từ tổng thể → chi tiết; trên mặt bằng đi theo trục từ trái → phải; trong công trình đi từ dưới → trên (móng → thân → mái). Thứ tự cố định giúp người kiểm đi cùng 1 đường, khó sót | ISBM §3.1 (measurement sequence); thực hành VN — https://aixaydung.com/boc-tach-khoi-luong-xay-dung-la-gi |
| Ghi chú trên sketch | Ghi rõ: nguồn số đo (dim trên bản vẽ / đo thực tế / lấy từ schedule), giả định (vd "cao 3000 lấy từ mặt đứng C2"), và vị trí (tầng/phòng/trục). Số đo giả định đánh dấu riêng, phải kiểm tra lại trước khi chốt | ISBM §3.2: "An assumed dimension must be marked as an assumption and reviewed" |
| Trừ lỗ / khoảng trống | Mỗi lỗ ghi vị trí + kích thước + lý do trừ (theo ngưỡng nào). Lập bảng trừ riêng khi nhiều lỗ: tổng trừ = Σ từng lỗ, không trừ gộp 1 số | ISBM §5 (deduction schedule): liệt kê gross item, từng deduction, net — "makes the calculation auditable" |

**Ví dụ mẫu (vách chữ nhật có 1 cửa, theo ISBM §4 worked example 2):** tường dài 6,00 m, cao 3,00 m, có 1 cửa 0,90 × 2,10 m và 2 cửa sổ 1,20 × 1,00 m → diện tích gross 18,00 m² − cửa 1,89 m² − sổ 2,40 m² = **13,71 m²** net; trát 2 mặt thì × 2 = 27,42 m² (nếu quy tắc cho phép nhân trực tiếp; mặt trong lỗ/reveal đo riêng).

---

## 3. Bảng bóc tách gắn với bản vẽ thế nào

| Cơ chế liên kết | Nội dung | Nguồn |
|---|---|---|
| Cột (2) Ký hiệu bản vẽ | Mỗi dòng Bảng chi tiết **bắt buộc** ghi ký hiệu bản vẽ nguồn (vd `261119_Entrance Lobby.dwg`). Đây là cầu nối pháp quy duy nhất giữa BOQ và bản vẽ | TT 13/2021 Phụ lục VI §III khoản 2, mẫu Bảng chi tiết 10 cột: (1) STT, (2) Ký hiệu bản vẽ, (3) Mã hiệu công tác, (4) Danh mục công tác, (5) Đơn vị tính, (6) Số bộ phận giống nhau, (7) Diễn giải tính toán, (8) Khối lượng 1 bộ phận, (9) Khối lượng toàn bộ, (10) Ghi chú |
| Cột (7) Diễn giải tính toán | Ghi công thức + cơ sở tính (số đo nào, lấy từ view nào). Phải đủ để người thứ ba tính lại ra cùng kết quả | TT 13/2021 §II.1.3; ISBM §3 (dimension-paper entry gồm description/location, dimensions, calculation, unit, drawing reference) |
| Cột (10) Ghi chú vị trí | Ghi vị trí: tầng / phòng / trục / cụm (vd "C1-PLAN, vách tây", "C4-ELEV"). TT 13/2021 §II.1.4a yêu cầu danh mục công việc "thể hiện được đầy đủ nội dung các công tác, vị trí các bộ phận công trình" | TT 13/2021 §II.1.4a |
| Mã hạng mục (3) ↔ tag trên bản vẽ | Mã trong cột (3) phải **trùng** mã trên tag/bubble trên bản vẽ đo bóc (§1). Đổi mã 1 bên thì đổi cả 2 bên. Mã ổn định, không đánh lại khi bản vẽ đổi revision | TT 13/2021 §II.1.4c (ký hiệu khớp bản vẽ); thực hành BOQ quốc tế (item no. ổn định để tham chiếu thầu/biến động/thanh toán) |
| Truy vết 2 chiều | Từ 1 dòng BOQ phải tìm được: bản vẽ nào → view nào → vùng tô màu/tag nào → số đo nào. Ngược lại, từ 1 vùng trên bản vẽ phải tìm được: dòng BOQ nào. Kiểm tra bằng cách đối chiếu: tổng dài tường đo được ↔ chu vi mặt bằng + khoảng trục; số cửa đếm được ↔ door schedule; diện tích sàn ↔ room schedule | ISBM §7 (drawing reconciliation); ISBM §1 (traceable in both directions) |
| Số hiệu + revision | Ghi số hiệu bản vẽ, revision, ngày phát hành, vùng đo, giả định ngay trong bảng bóc. Bản vẽ đổi revision mà không cập nhật BOQ là lỗi thường gặp nhất | TT 13/2021 §I.5, §1.4c; ISBM §1.1 |

**Ví dụ — 1 dòng BOQ tìm trên bản vẽ bằng gì (mẫu Lobby, số thật §5):**

| Dòng BOQ | Tìm trên bản vẽ bằng gì |
|---|---|
| `21.01` Vách xanh 16,42 m² | Cột (2) `261119_Entrance Lobby.dwg` → mặt bằng C1-PLAN → vùng tô màu xanh lá (layer `HX-NT-NetCat`) → tag `21.01` → dim chuỗi 36 + 4601,4 + 5648,6 + 800 + 36, tổng tham chiếu `(11122)` → cao 3000 lấy từ mặt đứng C2-ELEV |
| `23.01` Kính 28,71 m² | Mặt đứng C4-ELEV (tag K1–K6) + C6-ELEV (tag K7–K9) → mỗi tấm dim 1100 × 2900 → đếm 9 tấm |
| `22.0` Cửa 900×2200, 2 cái | Mặt bằng C1-PLAN + C3-PLAN → tag D1-01, D1-02 tại lỗ cửa dim 1014 → đối chiếu tên block `DW_CuaGo_1Canh-Mo1Chieu` |

---

## 4. Nét vẽ, ký hiệu, ghi chú khối lượng trên bản vẽ theo chuẩn nào

| Chuẩn | Tên đầy đủ (đã xác minh) | Quy định cái gì, dùng cho bản vẽ đo bóc ra sao | Tra cứu điều khoản |
|---|---|---|---|
| **TCVN 8-1:2015** (= ISO 128-1:2003) | Bản vẽ kỹ thuật — Nguyên tắc chung về biểu diễn — Phần 1: Phần mở đầu và bảng tra | Khung chung cho mọi bản vẽ kỹ thuật (cả bộ TCVN 8 = ISO 128) | Chỉ xác minh tên + số hiệu + quan hệ tương đương; **chưa tra được điều khoản cụ thể** |
| **TCVN 8-20:2002** (= ISO 128-20:1996) | Bản vẽ kỹ thuật — Nguyên tắc chung về biểu diễn — Phần 20: Các quy ước cơ bản về nét vẽ | Loại nét + nguyên tắc dùng nét; dãy rộng nét **0,13; 0,18; 0,25; 0,35; 0,5; 0,7; 1; 1,4; 2 mm** — căn cứ chọn nét cho dim đo bóc (0,18), nét cắt (0,35), nét khuất | Tên + dãy nét đã xác minh; điều khoản cụ thể **chưa tra được** |
| **TCVN 8-24:2002** | Nét vẽ trên bản vẽ cơ khí | Áp dụng nét vẽ — ít liên quan trực tiếp bản vẽ xây dựng | Chỉ xác minh tên + số hiệu |
| **TCVN 8-40:2003** | Quy ước cơ bản về mặt cắt và hình cắt | Cách thể hiện mặt cắt — dùng khi sketch đo cần mặt cắt (vd dày vách, lớp ốp) | Chỉ xác minh tên + số hiệu |
| **TCVN 7583-1:2006** (= ISO 129-1:2004) | Bản vẽ kỹ thuật — Ghi kích thước và dung sai — Phần 1: Nguyên tắc chung | **Chuẩn ghi kích thước chính tại VN**: đường dim, đường dóng, mũi tên, vị trí số đo, chuỗi đo, tổng tham chiếu `(…)`. Lưu ý: ISO đã có bản **129-1:2018** (bản 2), TCVN hiện hành vẫn căn theo bản 2004. TCVN này dẫn ISO 6284 cho quy tắc ghi kích thước riêng lĩnh vực xây dựng | Tên + quan hệ tương đương + dẫn ISO 6284 đã xác minh (xem lời nói đầu + §1); điều khoản cụ thể **chưa tra được** |
| **TCVN 5705:1993** | Nguyên tắc ghi kích thước (bản vẽ kỹ thuật) | Chuẩn ghi kích thước cũ, trước TCVN 7583-1:2006 | Chỉ xác minh tên + số hiệu |
| **TCVN 7285:2003** (= ISO 5457:1999) | Tài liệu kỹ thuật cho sản phẩm — Khổ giấy và cách trình bày tờ giấy vẽ | Khổ giấy, khung tờ — dùng khi in tờ markup đo bóc | Chỉ xác minh tên + số hiệu |
| **TCVN 7286:2003** (= ISO 5455:1979) | Bản vẽ kỹ thuật — Tỷ lệ | Tỷ lệ bản vẽ (1:50 / 1:100…) | Chỉ xác minh tên + số hiệu |
| **TCVN 7284-0:2003** (= ISO 3098-0:1997) | Tài liệu kỹ thuật — Chữ viết — Phần 0: Các yêu cầu chung | Chữ viết trên bản vẽ (tag, ghi chú) | Chỉ xác minh tên + số hiệu |
| **TCVN 5570:2012** | Hệ thống tài liệu thiết kế xây dựng — Ký hiệu đường trục và đường nét trong bản vẽ | Ký hiệu đường trục + đường nét riêng cho **bản vẽ xây dựng** (khác bộ TCVN 8 cơ khí) — căn cứ chọn nét trục, nét cắt cho bản vẽ Lobby | Chỉ xác minh tên + số hiệu; điều khoản cụ thể **chưa tra được** |
| **TCVN 4607:2012** | Hệ thống tài liệu thiết kế xây dựng — Ký hiệu quy ước trên bản vẽ tổng mặt bằng và mặt bằng thi công công trình | Ký hiệu quy ước trên mặt bằng — căn cứ vẽ ký hiệu cửa, cầu thang, thiết bị trên mặt bằng đo bóc | Chỉ xác minh tên + số hiệu; điều khoản cụ thể **chưa tra được** |
| **TCVN 4608:2012** | Hệ thống tài liệu thiết kế xây dựng — Chữ và chữ số trên bản vẽ xây dựng | Chữ/số trên bản vẽ xây dựng (tag, ghi chú khối lượng) | Chỉ xác minh tên + số hiệu |
| **TCVN 4614:2012** | Hệ thống tài liệu thiết kế xây dựng — Ký hiệu quy ước các bộ phận cấu tạo ngôi nhà | Ký hiệu tường, cột, dầm, sàn, cửa, mái… — căn cứ nhận diện đối tượng đo trên bản vẽ | Chỉ xác minh tên + số hiệu; điều khoản cụ thể **chưa tra được** |
| **TCVN 5571:2012** | Hệ thống tài liệu thiết kế xây dựng — Bản vẽ xây dựng — Khung tên | Khung tên bản vẽ (ghi số hiệu, revision — bắt buộc cho truy vết §3) | Chỉ xác minh tên + số hiệu |
| **TCVN 4455:1987** | Hệ thống tài liệu thiết kế xây dựng — Quy tắc ghi kích thước, chữ tiêu đề, các yêu cầu kỹ thuật và biểu bảng trên bản vẽ | Quy tắc ghi kích thước riêng cho bản vẽ xây dựng (cũ, 1987) | Chỉ xác minh tên + số hiệu |
| **TCVN 5671:2012** | Hệ thống tài liệu thiết kế xây dựng — Hồ sơ thiết kế kiến trúc | Thành phần hồ sơ thiết kế kiến trúc (bản vẽ nào thuộc hồ sơ — để biết BOQ trỏ về tờ nào) | Chỉ xác minh tên + số hiệu |
| **ISO 129-1:2018** (bản 2) | Technical product documentation — Presentation of dimensions and tolerances — Part 1: General principles | Bản ISO mới nhất về ghi kích thước (thay bản 2004 mà TCVN 7583-1:2006 căn theo) | Tên + năm bản đã xác minh |
| **ISO 128** (bộ) | Technical product documentation — General principles of presentation | Bộ chuẩn quốc tế về nét vẽ, hình chiếu, mặt cắt — gốc của bộ TCVN 8 | Tên đã xác minh |

**Kết luận §4:** Không có 1 chuẩn duy nhất cho "bản vẽ đo bóc". Thực tế dùng chồng 3 lớp: (1) **TCVN 8 / TCVN 7583-1** (nét + dim chung), (2) **TCVN 5570 / 4607 / 4614 / 4608 / 5571** (ký hiệu + khung tên riêng xây dựng), (3) **TT 13/2021 Phụ lục VI** (nội dung + mẫu bảng bóc). Mẫu hatch vật liệu (AR-CONC, WOOD8…) là pattern của CAD, **chưa tra được TCVN nào quy định** — xem §6.4.

---

## 5. Ví dụ thực tế từ bản vẽ Lobby (số thật, không bịa)

Bản vẽ: `261119_Entrance Lobby.dwg`, task dim 20261130-182534 (1073 vật thể, 8 view C1–C8: 4 mặt bằng + 4 mặt đứng, 160 dim mới).
Nguồn số: `data/examples/lobby-takeoff-1825.json`, `data/examples/lobby-boq-1825.csv`, `~/workspace/zwcad-dim/dimplan1825.json`, `~/workspace/zwcad-dim/materials1825.json`.
Lưu ý: các tag `21.01`, `K1–K9`, `D1/D2/D3` dưới đây là **mã đề xuất để vẽ lên bản đo bóc** (chưa có sẵn trên bản vẽ gốc — bản gốc chỉ có dim + tên block). Đối chiếu §6.5.

### 5.1. Mặt bằng — vách xanh (mã 21.01 / 21.02)

| Hạng mục vẽ | Cách vẽ lên mặt bằng C1-PLAN |
|---|---|
| Vùng đo | Vách chính phía tây, dài X 357099,3–368221,3, dày 30 (Y −462410,6..−462380,6). Trên bản sao đo bóc: **tô kín màu xanh lá nhạt** đúng hình vách (vách đã sẵn màu xanh lá RGB(0,255,63) nét 0,35 layer `HX-NT-NetCat` — nét cắt dày nhất hệ NT, là chủ thể đo). Tô thêm 1 lớp hatch mỏng cùng màu để phân biệt với nét vẽ gốc |
| Dim đo bóc | Chuỗi đã có trên bản vẽ (dimplan1825 id 1–5): 36 + 4601,4 + **5648,6 (khoảng cửa — trừ khỏi diện tích vách)** + 800 + 36; tổng tham chiếu `(11122)` (id 6). Trên tờ đo bóc giữ nguyên chuỗi này, thêm leader ghi "trừ khoảng cửa 5648,6" tại đoạn cửa |
| Tag | Bubble tròn `21.01` đặt trên thân vách (đoạn 4601,4), leader trỏ vào vách; bubble `21.02` đặt cạnh, ghi chú "2 mặt — xem 21.01 × 2" |
| Công thức trên sketch kèm theo | `(11122 − 5648,6) / 1000 × 3,0 = 16,42 m²` (1 mặt); `× 2 = 32,84 m²` (2 mặt). Cao 3,0 m lấy từ mặt đứng C2-ELEV (đế 100 + thân 2900) — ghi rõ nguồn cao trên sketch |
| Đối chiếu BOQ | Dòng 1 (`21.01`, 16,42 m²) + dòng 2 (`21.02`, 32,84 m²) trong `lobby-boq-1825.csv`, cột (2) `261119_Entrance Lobby.dwg` |

### 5.2. Mặt đứng — 9 tấm kính (mã 23.01)

| Hạng mục vẽ | Cách vẽ lên mặt đứng C4-ELEV + C6-ELEV |
|---|---|
| Đếm tấm | **9 tấm 1100×2900**: C4-ELEV 6 tấm + C6-ELEV 3 tấm (đếm từ `dimplan1825.json`, `mod_chain` = 1100,0: C4 = 6, C6 = 3). Cao thân 2900 + đế 100 = 3000 (dim `elev_base` 100 + `elev_main` 2900 + `elev_totalY_ref` 3000, đủ cả 4 mặt đứng C2/C4/C6/C8) |
| Đánh số | Mỗi tấm 1 tag `K1`–`K9` đặt giữa tấm (chữ cao 2,2 mm giấy, theo template): C4 từ trái → phải K1–K6, C6 từ trái → phải K7–K9. Thứ tự trái → phải, đúng thứ tự đo §2 |
| Tô màu | Tô xanh nhạt toàn bộ 9 tấm (khớp layer kính `HX-XD-KINH` xanh nhạt RGB(127,191,255) nét 0,13). Tấm nào chưa phân loại kính (cường lực/dán/low-e) thì thêm dấu `?` nhỏ cạnh tag — không tự gán loại kính |
| Dim đo bóc | Chuỗi module đã có: 1100 + khe 100 + 1100 + khe 100… (nẹp 20 gộp vào module, không dim riêng — theo quy tắc glass v0.1.1). Giữ nguyên chuỗi, thêm dim đứng 2900 + 100 = (3000) tham chiếu |
| Công thức | `9 tấm × 1,1 × 2,9 = 28,71 m²` → dòng 10 (`23.01`) trong `lobby-boq-1825.csv` |
| Lưu ý đối chiếu | File bóc tách ghi nguồn kính là "C2/C4/C6/C8" nhưng dim chuỗi 1100 chỉ đếm được ở C4+C6 — xem §6.6 (chênh nhỏ cần soi lại, không tự sửa số) |

### 5.3. Mặt bằng — cửa (mã 22.0, đề xuất tag D1/D2/D3)

| Tag đề xuất | Cửa thật | Lỗ cửa (dim thật) | Vị trí trên mặt bằng | Số lượng |
|---|---|---|---|---|
| **D1** | `DW_CuaGo_1Canh-Mo1Chieu` 900×2200 (gỗ, theo tên block) | 1014 (cửa 900 + khe 2 bên) | C1-PLAN (dim id 22), C3-PLAN (dim id 59) | 2 cái |
| **D2** | `DOR_Cua-2-Canh` 1400×2200 (theo tên block trong dim note) | 1504 | C5-PLAN ×2 (dim id 110, 111), C7-PLAN ×1 (dim id 149) | 3 cái |
| **D3** | `DOR_CTP_Mot-Canh` (kích thước cánh chưa xác định — chỉ có tên block) | 4063,8 (dim id 23, C1-PLAN) | C1-PLAN | 1 cái |

Cách vẽ: khoanh tròn từng lỗ cửa trên mặt bằng + tag `D1-01`, `D1-02`, `D2-01`… tại tim cửa; leader ghi `900×2200` / `1400×2200` ngay cạnh tag. D3 ghi thêm dấu `?` (lỗ 4063,8 rộng bất thường — xem §6.7). Đối chiếu BOQ: dòng 7–9 (`22.0`) trong `lobby-boq-1825.csv`. Chiều cao cửa lấy từ tên block (2200), **chưa kiểm tra khung/cánh/phụ kiện** — ghi rõ trong ghi chú dòng BOQ.

### 5.4. Hatch vật liệu (mã 24.*) — tô theo pattern đã có

| Mã BOQ | Pattern + layer (thật) | Diện tích (thật) | Cách vẽ / legend trên tờ đo bóc |
|---|---|---|---|
| `24.ARCONC` | AR-CONC, `HX-NT-HATCH` 26 hatch = 65,07 m² + `HX-XD-HATCH` 24 hatch = 0,60 m² | **65,67 m²** | Legend: mẫu AR-CONC ↔ "Bê tông" ↔ mã 24.ARCONC. Hatch đã có sẵn trên bản vẽ — trên tờ đo bóc chỉ cần legend + tag vùng, không tô lại |
| `24.WOOD8` | WOOD8, `HX-NT-HATCH` 32 hatch | **23,271 m²** | Legend: mẫu WOOD8 ↔ "Gỗ" ↔ mã 24.WOOD8 |
| `24.ANSI32` | ANSI32, `HX-NT-HATCH` 50 hatch | **7,882 m²** | Legend: ANSI32 ↔ "Gạch/thạch cao" ↔ mã 24.ANSI32 |
| `24.ANSI31` | ANSI31: `HX-NT-HATCH` 36 hatch = 0,159 m² + `HX-NT-NetThayNT` 2 hatch = 0,039 m² | **0,198 m²** | Như trên; diện tích nhỏ — tag đặt ngoài vùng, leader trỏ vào |
| `24.ARRROOF` / `24.FP1` / `24.FP2` / `24.FP3` / `24.SOLID` | AR-RROOF 9,951 m²; FP_1 3,537 m²; FP_2 0,335 m²; FP_3 5,727 m²; SOLID 0,022 + 2,581 m² | Tổng 19,153 m² | **Chưa xác định vật liệu thật** — trên tờ đo bóc chỉ ghi mã pattern + diện tích + dấu `?`, KHÔNG gán tên vật liệu, KHÔNG tô màu vật liệu (tránh gán sai) |

### 5.5. Bảng đối chiếu nhanh — dòng BOQ → vị trí trên bản vẽ Lobby

| Dòng BOQ | Mã | Khối lượng | Tìm trên bản vẽ bằng gì |
|---|---|---|---|
| 1–2 | 21.01 / 21.02 | 16,42 / 32,84 m² | C1-PLAN, vách xanh NetCat, tag 21.01/21.02, dim chuỗi (11122), cao 3000 từ C2-ELEV |
| 3 | 21.03 | 13,865 m² (chưa kiểm chứng) | C1-PLAN, vách NetCat 17/18/19 mm (hồi dọc + mảnh bắc + xiên); cao 3000 là **giả định** — có thể 2200 theo cửa, tag thêm `?` |
| 4–6 | 21.13 / 21.15 / 21.17 | 16,557 / 13,907 / 7,799 m² | C3 / C5 / C7-PLAN, tổng cạnh dài piece chính × 3,0; chưa trừ lỗ cửa (cửa đếm riêng §5.3) |
| 7–9 | 22.0 | 1 + 3 + 2 cái | C1/C3/C5/C7-PLAN, tag D1/D2/D3 (§5.3) |
| 10 | 23.01 | 28,71 m² | C4-ELEV K1–K6 + C6-ELEV K7–K9 (§5.2) |
| 11–15 | 24.ANSI31/32/ARCONC | 0,198 / 7,882 / 65,67 m² | Hatch theo pattern, phân theo layer + cụm C1–C8 (§5.4) |
| 16–21 | 24.ARRROOF/FP*/SOLID | 19,153 m² | Hatch theo pattern, **chưa xác định vật liệu** (§5.4) |
| 22 | 24.WOOD8 | 23,271 m² | Hatch WOOD8, HX-NT-HATCH, cụm C2/C4/C6/C8 |
| 23–26 | 25.01 / 25.0 | 57 + 17 + 21 + 9 cái | Đếm block INSERT (thép hộp 50×50, nẹp, khe, opda rs) — **không có vị trí hình học từng cây** trên bản vẽ đo bóc (chỉ đếm được, chưa vẽ được từng vị trí); thép hộp chưa có chiều dài từng cây, chưa quy đổi kg |

---

## 6. Chỗ chưa chắc chắn / cần kiểm chứng thêm

| # | Vấn đề | Trạng thái | Cách kiểm chứng |
|---|---|---|---|
| 6.1 | Điều khoản cụ thể bên trong TCVN 5570:2012, 4607:2012, 4614:2012, 4608:2012, 5571:2012, 4455:1987 (vd điều nào quy định ký hiệu tường/cửa, điều nào quy định nét cắt) | Chưa tra được — chỉ xác minh tên + số hiệu + quan hệ tương đương ISO | Đọc toàn văn từng TCVN (thuvienphapluat.vn / tieuchuan.vn) rồi bổ sung số điều |
| 6.2 | TCVN nào quy định mẫu hatch vật liệu xây dựng (AR-CONC, WOOD8, ANSI31/32…) — hay pattern hatch chỉ là quy ước AutoCAD, không có chuẩn VN | Chưa tra được | Tra ISO 128-50 (mặt cắt/hình cắt) + danh mục TCVN 8 xem có phần tương đương không; hỏi user về quy ước hatch của Hexagon |
| 6.3 | NRM2 có yêu cầu riêng nào về bản vẽ đo bóc / marked-up drawing không (hay chỉ yêu cầu truy vết chung) | Chưa tra được — bản NRM2 gốc trả phí (RICS) | Đối chiếu bản NRM2 gốc khi có; hiện chỉ có nguyên tắc truy vết chung từ nguồn thứ cấp |
| 6.4 | Tag/bubble mã hạng mục trên bản vẽ (vd `21.01`, `K1`, `D1`) — có chuẩn nào quy định hình dạng tag không, hay là quy ước nội bộ | Chưa khẳng định — hiện ghi là "thực hành chung, chưa có điều khoản trích dẫn" | Tra TCVN 4614:2012 (ký hiệu bộ phận ngôi nhà) + ISO 128-22 (đường dẫn/chú dẫn) xem có quy định tag không |
| 6.5 | Các tag `21.01`, `K1–K9`, `D1/D2/D3` trong §5 là mã **đề xuất**, chưa có trên bản vẽ gốc — cần user chốt trước khi vẽ thật lên bản sao đo bóc | Chờ user chốt mã tag cửa (D1/D2/D3) + mã kính (K1–K9) | Hỏi user; template đã có sẵn block tag `KH Tencua` (ký hiệu tên + thông số cửa), `KH Truc`, `GC Tenphong01` — có thể dùng lại |
| 6.6 | Kính 23.01: file bóc tách ghi nguồn "C2/C4/C6/C8" nhưng dim chuỗi 1100 chỉ đếm được 9 tấm ở C4 (6) + C6 (3); C2/C8 không có module 1100 | Chênh nhỏ, chưa sửa số | Đọc lại DXF `Lobby_latest.dxf` bằng ezdxf: đếm panel NetThayNT 1100×2900 theo từng cụm C2/C4/C6/C8 rồi sửa nguồn cho đúng |
| 6.7 | Cửa D3 `DOR_CTP_Mot-Canh`: lỗ 4063,8 mm quá rộng so với 1 cánh cửa — có thể là cụm cửa/vách kính, không phải 1 bộ cửa đơn | Chưa xác minh | Mở block definition `DOR_CTP_Mot-Canh` trong DWG (hoặc hỏi user); không đếm là "1 bộ cửa" khi chưa rõ |
| 6.8 | Vách 21.03: cao 3000 là giả định theo mặt đứng; hồi dọc/mảnh bắc có thể chỉ cao 2200 theo cửa | Chưa kiểm chứng (đã ghi trong file bóc tách) | Đối chiếu mặt đứng C2/C4/C6/C8 tại vị trí hồi dọc/mảnh bắc, hoặc hỏi user |
| 6.9 | Thép hộp 50×50 (57 cái), nẹp (17), khe (21), opda rs (9): chỉ đếm block, chưa có chiều dài từng cây → không vẽ được vị trí/kích thước từng cây lên bản đo bóc | Thiếu dữ liệu | Mở block definition từng loại để lấy chiều dài, rồi mới vẽ/tag vị trí |

---

## 7. Đề xuất tích hợp vào gói boc-tach (checklist cho parent áp dụng)

### (a) Mục mới trong `rules/takeoff-rules.md` — thêm **§6. Kỹ thuật vẽ hồ sơ bóc tách**

| Đề xuất | Nội dung tóm tắt (5–8 dòng) |
|---|---|
| §6.1 Bản vẽ đo bóc | Làm trên bản sao, giữ bản gốc nguyên; mỗi dòng BOQ = 1 màu/hatch riêng; tag mã BOQ bằng leader trỏ đúng vùng đo; legend màu↔mã↔tên trên từng tờ; ghi số hiệu + revision + vùng đo + ngày đo |
| §6.2 Hình vẽ tính toán | Hình chữ nhật ghi dài×rộng; hình phức tạp chia nhỏ thành hình chuẩn rồi cộng/trừ, mỗi phần đánh số; trừ lỗ ghi rõ từng lỗ; công thức viết ngay cạnh hình; số đo giả định đánh dấu riêng |
| §6.3 Liên kết BOQ ↔ bản vẽ | Cột (2) Ký hiệu bản vẽ bắt buộc (TT 13/2021); mã tag trên bản vẽ trùng mã cột (3); ghi chú vị trí tầng/phòng/trục ở cột (10); truy vết được 2 chiều (dòng BOQ → vùng vẽ, vùng vẽ → dòng BOQ) |
| §6.4 Chuẩn trình bày | Nét + dim theo TCVN 8-20:2002 / TCVN 7583-1:2006 (= ISO 128-20 / ISO 129-1:2004); ký hiệu xây dựng theo TCVN 5570:2012 / 4607:2012 / 4614:2012; khung tên TCVN 5571:2012; điều khoản cụ thể chưa tra được — xem research §4 |
| §6.5 Quy tắc Lobby | Vách đo = layer nét cắt (HX-NT-NetCat xanh lá 0,35), không đo tường XD cam; dim chuỗi + tổng tham chiếu `(…)`; cao vách lấy từ mặt đứng cùng cụm khi mặt bằng không ghi; hatch chưa xác định vật liệu thì không gán tên vật liệu |

### (b) Quy tắc máy đọc mới trong `data/measurement-rules.json` — thêm vào `global_rules`

| id đề xuất | Nội dung (1–2 dòng) |
|---|---|
| `takeoff-markup` | "Đánh dấu đo bóc làm trên bản sao/bản markup riêng (layer/file riêng), giữ bản gốc không sửa; mỗi dòng BOQ = 1 màu/hatch riêng trên bản vẽ." — nguồn: ISBM ch.3 §3.2; Agile marked-up plans |
| `takeoff-tag` | "Mỗi vùng đo gắn tag chứa mã BOQ trùng mã cột (3) Bảng chi tiết (TT 13/2021 §II.1.4c); tag đặt bằng leader trỏ đúng vùng đo; mã ổn định, không đánh lại khi bản vẽ đổi revision." |
| `takeoff-legend` | "Mỗi tờ markup đều có legend màu/hatch ↔ mã BOQ ↔ tên hạng mục ↔ đơn vị; không có legend thì markup không đọc được độc lập." — nguồn: Agile ("Keep the legend on every sheet") |
| `takeoff-sketch` | "Hình phức tạp chia nhỏ thành hình chuẩn rồi cộng/trừ từng phần, mỗi phần đánh số; trừ lỗ ghi rõ từng lỗ (vị trí + kích thước); công thức viết ngay cạnh hình; số đo giả định đánh dấu riêng." — nguồn: ISBM ch.3 §4–§5 |
| `takeoff-traceability` | "Từ 1 dòng BOQ phải tìm được bản vẽ → view → vùng/tag → số đo; ngược lại từ 1 vùng trên bản vẽ phải tìm được dòng BOQ. Kiểm tra bằng đối chiếu tổng dài ↔ chu vi mặt bằng, số cửa ↔ door schedule, diện tích sàn ↔ room schedule." — nguồn: ISBM ch.3 §1, §7; TT 13/2021 §II.1.4a,c |
| `takeoff-unidentified-hatch` | "Hatch chưa xác định vật liệu thật (vd FP_1/2/3, SOLID, AR-RROOF ở Lobby) thì trên bản đo bóc chỉ ghi mã pattern + diện tích + dấu '?', KHÔNG gán tên vật liệu, KHÔNG tô màu vật liệu." — nguồn: thực hành Lobby 2026-11-30 |

### (c) Ví dụ mới trong `data/examples/` — thêm **`lobby-takeoff-drawing.md`**

| File đề xuất | Nội dung tóm tắt |
|---|---|
| `data/examples/lobby-takeoff-drawing.md` | Mô tả cách vẽ khối lượng lên mặt bằng + mặt đứng Lobby (lấy từ research §5): mặt bằng C1 tô vách xanh + tag 21.01/21.02 + dim chuỗi (11122) + trừ khoảng cửa 5648,6; mặt đứng C4/C6 đánh số K1–K9 cho 9 tấm kính 1100×2900; cửa tag D1 (900×2200 ×2) / D2 (1400×2200 ×3) / D3 (lỗ 4063,8, chưa rõ); legend hatch AR-CONC 65,67 m² / WOOD8 23,271 m² / ANSI32 7,882 m² / ANSI31 0,198 m² + nhóm chưa xác định vật liệu ghi `?`; bảng đối chiếu 26 dòng BOQ → vị trí bản vẽ; kèm mục "chưa chắc chắn" (§6.5–6.9) |

---

## 8. Nguồn tham khảo (đã dùng, có URL)

| # | Nguồn | URL |
|---|---|---|
| 1 | TT 13/2021/TT-BXD Phụ lục VI — trích toàn văn (hồ sơ đo bóc §II.1.1, ký hiệu §II.1.4c, mẫu Bảng chi tiết §III) | https://kiemdinhxaydungmiennam.com/tinh-khoi-luong-cua-ket-cau/ |
| 2 | TT 13/2021/TT-BXD (luatvietnam) | https://luatvietnam.vn/xay-dung/thong-tu-13-2021-tt-bxd-208825-d1.html |
| 3 | Quantity Take-off Principles and Documentation — dimension paper, squaring, abstract, BOQ; marking drawings §3.2; worked examples §4; checks §7 (ISBM Library) | https://www.isbmlibrary.com/books/estimating-costing/chapter/quantity-take-off-principles-and-documentation |
| 4 | Why Marked-Up Plans Make Take-offs Auditable — colour per line item, legend on every sheet, addenda (Agile Construction Service) | https://www.agileconstructionservice.com/blog/marked-up-plans-auditable-takeoffs |
| 5 | Bóc tách khối lượng là gì — bảng diễn giải phải tìm lại được phòng + kích thước (NAMI Design) | https://namidesign.vn/boc-tach-khoi-luong.html |
| 6 | Bóc tách khối lượng xây dựng — đánh số trục/tên cấu kiện, ghi diễn giải + vị trí (AI Xây Dựng) | https://aixaydung.com/boc-tach-khoi-luong-xay-dung-la-gi |
| 7 | TCVN 7583-1:2006 (= ISO 129-1:2004) — toàn văn lời nói đầu + §1–§3 (dulieuphapluat) | https://dulieuphapluat.vn/van-ban/linh-vuc-khac-van-ban/tieu-chuan-quoc-gia-tcvn-7583-12006-iso-129-12004-ve-ban-ve-ky-thuat-ghi-kich-thuoc-va-dung-sai-phan-1-nguyen-tac-chung-592923.html |
| 8 | TCVN 8-1:2015 (= ISO 128-1:2003) — lời nói đầu, bộ TCVN 8 (thuvienphapluat) | https://thuvienphapluat.vn/TCVN/Xay-dung/TCVN-8-1-2015-Ban-ve-ky-thuat-Nguyen-tac-chung-bieu-dien-Phan-mo-dau-bang-tra-915369.aspx?tab=3 |
| 9 | Tổng hợp TCVN bản vẽ kỹ thuật — TCVN 8-20/8-24/8-40, 7284, 7285, 7286, 7583-1 + quan hệ tương đương ISO (hoccokhi.org) | https://hoccokhi.org/tieu-chuan-ban-ve-ky-thuat-co-khi-viet-nam/ |
| 10 | Danh mục TCVN hệ thống tài liệu thiết kế + bản vẽ xây dựng (TCVN 4607/4608/4614/5570/5571/5671/4455…) — cập nhật 15/05/2026 | https://cdn.prod.website-files.com/6088e2bd5ac1496930778cf0/6a04621f20cdda6bc1344c1b_Danh%20muc%20TCVN%20ve%20he%20thong%20TLTK%20%26%20ban%20ve%20XD%20-%2015.05.2026.pdf |
| 11 | QĐ 3621/QĐ-BKHCN 2012 công bố TCVN (TCVN 4607:2012, 4608:2012, 5570:2012, 5571:2012) | https://thuvienphapluat.vn/van-ban/Cong-nghe-thong-tin/Quyet-dinh-3621-QD-BKHCN-nam-2012-cong-bo-Tieu-chuan-quoc-gia-183434.aspx?tab=3 |
| 12 | ISO 129-1:2018 (bản 2) — Technical product documentation, dimensions and tolerances, general principles | https://cdn.standards.iteh.ai/samples/64007/426c238f9dbe454eb17901d1d32bfc90/ISO-129-1-2018.pdf |
| 13 | Dữ liệu Lobby (nội bộ gói): `data/examples/lobby-takeoff-1825.json`, `data/examples/lobby-boq-1825.csv` | `~/workspace/boc-tach/data/examples/` |
| 14 | Dim + vật liệu Lobby thật: `dimplan1825.json` (160 dim, 8 view C1–C8), `materials1825.json` (hatch + block) | `~/workspace/zwcad-dim/` |
| 15 | Kiến thức bản vẽ Lobby: `research/user-drawing-knowledge.md` (§1–§5: layer, block tag, cách đo) | `~/workspace/boc-tach/research/` |
