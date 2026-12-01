# Ví dụ: vẽ khối lượng lên bản vẽ Lobby (mặt bằng + mặt đứng)

> Cách vẽ/trình bày bản vẽ bóc tách khối lượng — không chỉ tính số.
> Bản vẽ: `261119_Entrance Lobby.dwg`, task dim 20261130-182534 (1073 vật thể, 8 view C1–C8: 4 mặt bằng + 4 mặt đứng, 160 dim).
> Nguồn số: `lobby-takeoff-1825.json` + `lobby-boq-1825.csv` (26 dòng: 17 đo được, 3 mới đếm, 6 chưa kiểm chứng, 0 thiếu dữ liệu).
> Chi tiết phương pháp: `../../research/takeoff-drawing-technique.md` (§1–§4); quy tắc: `../../rules/takeoff-rules.md` §6.
> Ngày: 2026-12-01 · Phiên bản gói: 0.2.0.
>
> Lưu ý: các tag `21.01`, `K1–K9`, `D1/D2/D3` là **mã đề xuất để vẽ lên bản sao đo bóc** (chưa có sẵn trên bản vẽ gốc — bản gốc chỉ có dim + tên block). Cần user chốt mã trước khi vẽ thật.

## 1. Nguyên tắc vẽ (tóm tắt — xem `rules/takeoff-rules.md` §6)

| # | Nguyên tắc |
|---|---|
| 1 | Làm trên **bản sao** đo bóc (file/layer riêng), **giữ bản gốc nguyên** không sửa. |
| 2 | Mỗi dòng BOQ = **1 màu/hatch riêng** trên bản vẽ; tag mã BOQ bằng leader trỏ đúng vùng đo. |
| 3 | **Legend màu/hatch ↔ mã BOQ ↔ tên hạng mục ↔ đơn vị trên từng tờ** — không có legend thì markup không đọc được độc lập. |
| 4 | Ghi số hiệu + revision bản vẽ, vùng đo, ngày đo trên tờ đo bóc. |
| 5 | Hình phức tạp chia nhỏ thành hình chuẩn rồi cộng/trừ từng phần, mỗi phần đánh số; trừ lỗ ghi rõ từng lỗ; công thức viết ngay cạnh hình; số đo giả định đánh dấu riêng. |
| 6 | Truy vết 2 chiều: dòng BOQ → vùng vẽ, vùng vẽ → dòng BOQ (đối chiếu tổng dài ↔ chu vi, số cửa ↔ door schedule, diện tích sàn ↔ room schedule). |
| 7 | Hatch chưa xác định vật liệu thật thì chỉ ghi mã pattern + diện tích + dấu `?` — KHÔNG gán tên vật liệu, KHÔNG tô màu vật liệu. |

## 2. Mặt bằng C1-PLAN — vách xanh (mã 21.01 / 21.02 / 21.03)

| Hạng mục vẽ | Cách vẽ |
|---|---|
| Vùng đo | Vách chính phía tây, dài X 357099,3–368221,3, dày 30 (Y −462410,6..−462380,6). Trên bản sao đo bóc: **tô kín màu xanh lá nhạt** đúng hình vách (vách đã sẵn màu xanh lá RGB(0,255,63) nét 0,35 layer `HX-NT-NetCat` — nét cắt dày nhất hệ NT, là chủ thể đo). Tô thêm 1 lớp hatch mỏng cùng màu để phân biệt với nét vẽ gốc. |
| Dim đo bóc | Chuỗi đã có trên bản vẽ (dimplan1825 id 1–5): 36 + 4601,4 + **5648,6 (khoảng cửa — trừ khỏi diện tích vách)** + 800 + 36; tổng tham chiếu `(11122)` (id 6). Giữ nguyên chuỗi, thêm leader ghi "trừ khoảng cửa 5648,6" tại đoạn cửa. |
| Tag | Bubble tròn `21.01` đặt trên thân vách (đoạn 4601,4), leader trỏ vào vách; bubble `21.02` đặt cạnh, ghi chú "2 mặt — xem 21.01 × 2". |
| Công thức trên sketch | `(11122 − 5648,6) / 1000 × 3,0 = 16,42 m²` (1 mặt); `× 2 = 32,84 m²` (2 mặt). Cao 3,0 m lấy từ mặt đứng C2-ELEV (đế 100 + thân 2900) — ghi rõ nguồn cao trên sketch. |
| Vách C1 khác (21.03) | Hồi dọc + mảnh bắc + xiên (NetCat 17/18/19 mm): 13,865 m², cao 3000 — **đã kiểm chứng bằng DXF 2026-12-01**: hồi dọc phải cao ~3000 (đỉnh mặt đứng C2), KHÔNG phải 2200 theo cửa như từng nghi ngờ. Tag `21.03` đặt tại hồi dọc, không cần dấu `?` về chiều cao nữa. |
| Đối chiếu BOQ | Dòng 1 (`21.01`, 16,42 m²) + dòng 2 (`21.02`, 32,84 m²) + dòng 3 (`21.03`, 13,865 m²), cột (2) `261119_Entrance Lobby.dwg`. |

## 3. Mặt đứng C4-ELEV + C6-ELEV — 9 tấm kính (mã 23.01)

| Hạng mục vẽ | Cách vẽ |
|---|---|
| Đếm tấm | **9 tấm 1100×2900**: C4-ELEV 6 tấm + C6-ELEV 3 tấm (đếm từ `dimplan1825.json`, `mod_chain` = 1100,0). **Chỉ C4 + C6 có module 1100 — C2/C8 không có** (nguồn cũ ghi "C2/C4/C6/C8" là sai, đã sửa 2026-12-01). Cao thân 2900 + đế 100 = 3000 (dim `elev_base` 100 + `elev_main` 2900 + `elev_totalY_ref` 3000, đủ cả 4 mặt đứng). |
| Đánh số | Mỗi tấm 1 tag `K1`–`K9` đặt giữa tấm (chữ cao 2,2 mm giấy, theo template): C4 từ trái → phải K1–K6, C6 từ trái → phải K7–K9. Thứ tự trái → phải, đúng thứ tự đo. |
| Tô màu | Tô xanh nhạt toàn bộ 9 tấm (khớp layer kính `HX-XD-KINH` xanh nhạt RGB(127,191,255) nét 0,13). Tấm nào chưa phân loại kính (cường lực/dán/low-e) thì thêm dấu `?` nhỏ cạnh tag — không tự gán loại kính. |
| Dim đo bóc | Chuỗi module đã có: 1100 + khe 100 + 1100 + khe 100… (nẹp 20 gộp vào module, không dim riêng). Giữ nguyên chuỗi, thêm dim đứng 2900 + 100 = (3000) tham chiếu. |
| Công thức | `9 tấm × 1,1 × 2,9 = 28,71 m²` → dòng 10 (`23.01`). |

## 4. Mặt bằng — cửa (mã 22.0, tag đề xuất D1/D2/D3)

| Tag đề xuất | Cửa thật | Lỗ cửa (dim thật) | Vị trí trên mặt bằng | Số lượng |
|---|---|---|---|---|
| **D1** | `DW_CuaGo_1Canh-Mo1Chieu` 900×2200 (gỗ, theo tên block) | 1014 (cửa 900 + khe 2 bên) | C1-PLAN (dim id 22), C3-PLAN (dim id 59) | 2 cái |
| **D2** | `DOR_Cua-2-Canh` 1400×2200 (theo tên block) | 1504 | C5-PLAN ×2 (dim id 110, 111), C7-PLAN ×1 (dim id 149) | 3 cái |
| **D3** | `DOR_CTP_Mot-Canh` (kích thước cánh chưa xác định — chỉ có tên block) | 4063,8 (dim id 23, C1-PLAN) | C1-PLAN | 1 cái |

Cách vẽ: khoanh tròn từng lỗ cửa trên mặt bằng + tag `D1-01`, `D1-02`, `D2-01`… tại tim cửa; leader ghi `900×2200` / `1400×2200` ngay cạnh tag. D3 ghi thêm dấu `?` (lỗ 4063,8 rộng bất thường — có thể là cụm cửa/vách kính, không phải 1 bộ cửa đơn). Đối chiếu BOQ: dòng 7–9 (`22.0`). Chiều cao cửa lấy từ tên block (2200), **chưa kiểm tra khung/cánh/phụ kiện** — ghi rõ trong ghi chú dòng BOQ.

## 5. Hatch vật liệu (mã 24.*) — tô theo pattern đã có

| Mã BOQ | Pattern + layer (thật) | Diện tích (thật, COM 30/11) | Cách vẽ / legend trên tờ đo bóc |
|---|---|---|---|
| `24.ARCONC` | AR-CONC, `HX-NT-HATCH` 26 hatch = 65,07 m² + `HX-XD-HATCH` 24 hatch = 0,60 m² | **65,67 m²** | Legend: mẫu AR-CONC ↔ "Bê tông" ↔ mã 24.ARCONC. Hatch đã có sẵn — chỉ cần legend + tag vùng, không tô lại. |
| `24.WOOD8` | WOOD8, `HX-NT-HATCH` 32 hatch | **23,271 m²** | Legend: mẫu WOOD8 ↔ "Gỗ" ↔ mã 24.WOOD8. |
| `24.ANSI32` | ANSI32, `HX-NT-HATCH` 50 hatch | **7,882 m²** | Legend: ANSI32 ↔ "Gạch/thạch cao" ↔ mã 24.ANSI32. |
| `24.ANSI31` | ANSI31: `HX-NT-HATCH` 36 hatch = 0,159 m² + `HX-NT-NetThayNT` 2 hatch = 0,039 m² | **0,198 m²** | Như trên; diện tích nhỏ — tag đặt ngoài vùng, leader trỏ vào. |
| `24.ARRROOF` / `24.FP1` / `24.FP2` / `24.FP3` / `24.SOLID` | AR-RROOF 9,951 m²; FP_1 3,537 m²; FP_2 0,335 m²; FP_3 5,727 m²; SOLID 0,022 + 2,581 m² | Tổng 19,153 m² | **Chưa xác định vật liệu thật** — chỉ ghi mã pattern + diện tích + dấu `?`, KHÔNG gán tên vật liệu, KHÔNG tô màu vật liệu. Đo lại DXF 01/12 cho số hơi khác (FP_1 2,45 m² / FP_2 0,421 m² / FP_3 6,17 m² / AR-RROOF 6,542 m² / SOLID 2,684 m² trong 4 view) — chênh do bản vẽ đã sửa sau khi dàn lại trang; BOQ giữ số COM 30/11, ghi chú chênh lệch ở `research/lobby-unverified-measurements.md`. |

## 6. Chi tiết đếm được nay đã có chiều dài (mã 25.*) — đo lại DXF 2026-12-01

Trước đây 4 dòng này chỉ đếm được số cái (chưa có chiều dài từng cây → không vẽ được vị trí/kích thước từng cây lên bản đo bóc). Nay đã đo được từ block definition + mặt đứng cặp:

| Mã BOQ | Chi tiết | Số lượng đo lại (DXF 01/12) | Chiều dài mỗi cây | Tổng | Cách vẽ lên bản đo bóc |
|---|---|---|---|---|---|
| `25.01` | Thép hộp 50×50 | 50 cây (COM 30/11 đếm 57 — chênh do biên view + bản vẽ đã sửa) | 2900 (thân mặt đứng; 13/50 có đường đứng 2900 đúng vị trí X) | **145,0 m** (chưa quy kg — bề dày thành ống chưa biết; nếu chạy suốt xuống sàn 3000/cây = 150,0 m) | Tag `25.01-01…50` tại từng vị trí block trên mặt bằng (mỗi cây là 1 ô 50×50); leader ghi `50×50×2900` |
| `25.0` | Nẹp (20×10) | 22 cây (COM: 17) | 2900 (đường đứng 2900 đúng X ở 21/22) | **63,8 m** | Tag tại vị trí block trên mặt bằng; leader ghi `20×10×2900` |
| `25.0` | Khe (100×45) | 22 cây (COM: 21), cách nhau đúng 1200 theo module | 2900 (đường đứng 2900 đúng X ở 19/22) | **63,8 m** | Tag tại vị trí block; leader ghi `100×45×2900` |
| `25.0` | Opda rs (1100×30) | 12 tấm (COM: 9) | 1100 rộng × 2900 cao | **38,28 m²** (dài tổng 34,8 m) | Tag tại vị trí block; leader ghi `1100×2900` |

Đối chiếu BOQ: dòng 23–26. Vật liệu của nẹp/khe/opda vẫn **chưa xác định** (chỉ biết mặt cắt) — tag thêm `?` về vật liệu, không tự gán.

## 7. Bảng đối chiếu nhanh — dòng BOQ → vị trí trên bản vẽ Lobby

| Dòng BOQ | Mã | Khối lượng | Tìm trên bản vẽ bằng gì |
|---|---|---|---|
| 1–2 | 21.01 / 21.02 | 16,42 / 32,84 m² | C1-PLAN, vách xanh NetCat, tag 21.01/21.02, dim chuỗi (11122), cao 3000 từ C2-ELEV |
| 3 | 21.03 | 13,865 m² (đã kiểm chứng cao 3000) | C1-PLAN, hồi dọc + mảnh bắc + xiên; cao 3000 đã kiểm chứng bằng DXF 01/12 |
| 4–6 | 21.13 / 21.15 / 21.17 | 16,557 / 13,907 / 7,799 m² | C3 / C5 / C7-PLAN, tổng cạnh dài piece chính × 3,0; chưa trừ lỗ cửa (cửa đếm riêng §4) |
| 7–9 | 22.0 | 1 + 3 + 2 cái | C1/C3/C5/C7-PLAN, tag D1/D2/D3 (§4) |
| 10 | 23.01 | 28,71 m² | C4-ELEV K1–K6 + C6-ELEV K7–K9 (§3) |
| 11–15 | 24.ANSI31/32/ARCONC | 0,198 / 7,882 / 65,67 m² | Hatch theo pattern, phân theo layer + cụm C1–C8 (§5) |
| 16–21 | 24.ARRROOF/FP*/SOLID | 19,153 m² | Hatch theo pattern, **chưa xác định vật liệu** (§5) |
| 22 | 24.WOOD8 | 23,271 m² | Hatch WOOD8, HX-NT-HATCH, cụm C2/C4/C6/C8 |
| 23–26 | 25.01 / 25.0 | 145,0 m / 63,8 m / 63,8 m / 38,28 m² | Vị trí block INSERT trên mặt bằng + chiều dài từ mặt đứng cặp (§6) |

## 8. Chỗ chưa chắc chắn (cần user / kiểm chứng thêm)

| # | Vấn đề | Trạng thái | Cách kiểm chứng |
|---|---|---|---|
| 1 | Các tag `21.01`, `K1–K9`, `D1/D2/D3` là mã **đề xuất**, chưa có trên bản vẽ gốc | Chờ user chốt | Hỏi user; template đã có sẵn block tag `KH Tencua`, `KH Truc`, `GC Tenphong01` — có thể dùng lại |
| 2 | Cửa D3 `DOR_CTP_Mot-Canh`: lỗ 4063,8 mm quá rộng so với 1 cánh | Chưa xác minh | Mở block definition trong DWG (hoặc hỏi user); không đếm là "1 bộ cửa" khi chưa rõ |
| 3 | FP_1/2/3 + SOLID + AR-RROOF: vật liệu thật chưa xác định (chỉ có mã pattern + diện tích) | Chưa kiểm chứng | Hỏi user / tra bảng legend vật liệu / file .pat của template (xem `research/lobby-unverified-measurements.md`) |
| 4 | Thép hộp 50×50: chưa quy ra kg (bề dày thành ống chưa biết); số lượng COM 57 vs DXF 50 (chênh 7 do biên view + bản vẽ đã sửa) | Chưa kiểm chứng | Mở block definition lấy bề dày thành ống (vd 50×50×2 → 2,93 kg/m); hỏi user chốt số lượng theo biên view nào |
| 5 | Nẹp/khe/opda: vật liệu chưa xác định (chỉ biết mặt cắt 20×10 / 100×45 / 1100×30) | Chưa kiểm chứng | Hỏi user vật liệu từng loại |
| 6 | Điều khoản cụ thể bên trong TCVN 5570:2012, 4607:2012, 4614:2012, 4608:2012, 5571:2012 (điều nào quy định ký hiệu tường/cửa, điều nào quy định nét cắt) | Chưa tra được — chỉ xác minh tên + số hiệu + quan hệ tương đương ISO | Đọc toàn văn từng TCVN (thuvienphapluat.vn / tieuchuan.vn) rồi bổ sung số điều |
| 7 | TCVN nào quy định mẫu hatch vật liệu (AR-CONC, WOOD8, ANSI31/32…) — hay pattern hatch chỉ là quy ước AutoCAD | Chưa tra được | Tra ISO 128-50 + danh mục TCVN 8; hỏi user về quy ước hatch của Hexagon |
| 8 | Tag/bubble mã hạng mục trên bản vẽ — có chuẩn nào quy định hình dạng tag không, hay là quy ước nội bộ | Chưa khẳng định — hiện ghi là "thực hành chung, chưa có điều khoản trích dẫn" | Tra TCVN 4614:2012 + ISO 128-22 xem có quy định tag không |
