# Bóc tách từ bản vẽ thật của user — kiến thức rút ra trên VM

- **Bản vẽ gốc:** `261119_Entrance Lobby.dwg` (dự án Đại học Kiểm sát, Hexagon), bản copy trên VM `~/workspace/iso-drawing-workflow/Lobby_current.dwg` (12.425.054 byte, copy 2026-11-30 11:18).
- **Template:** `ISOHEXA_CAD_Template v1.0` (DWT, DWG AutoCAD 2018).
- **Đơn vị:** mm, vẽ 1:1 trong modelspace (`$INSUNITS`=4). ⚠️ `$MEASUREMENT`=0 (imperial) — lệch với mm, chưa sửa.
- **Phạm vi đọc:** chỉ file trên VM, không động Hexa/ZWCAD/COM. File `opcot_draw_out.json` / `opcot_verify_out.json` **không có trên VM** (chỉ có script `.py` trỏ output về `D:\ni-oh\workspace\zwcad-dim\` trên Hexa) — số liệu cột opcot dưới đây lấy từ hằng số hình học trong `opcot_draw.py`, chưa có file kết quả kiểm chứng trên VM.
- **Quy ước:** số có trong file mới ghi; chỗ không có ghi **"chưa có dữ liệu"**. Diện tích m² nào ghi "tính từ số đo thật" là nhân trực tiếp 2 số đo thật trong file, không ước lượng thêm.

## 1. Đối tượng bóc tách từ bản vẽ Lobby (mặt bằng + mặt đứng)

| # | Đối tượng | Số đo thật | Layer + màu + nét | Vật liệu | Đo thế nào / đơn vị bóc tách | Nguồn file |
|---|---|---|---|---|---|---|
| 1 | Vách xanh NetCat (vách chính phía tây) | Dài X 11.122 (357099,3–368221,3); dày 30 (Y −462410,6..−462380,6); các đoạn 36 / 4.601,4 / 5.648,6 (khoảng cửa) / 800,0 / 36; đoạn quay dọc phải X 368185,3–368204,3; diện tích mặt bằng 0,334 m² (tính từ số đo thật: 11.122×30) | `HX-NT-NetCat`, xanh lá RGB(0,255,63), nét 0.35, Continuous — nét cắt dày nhất hệ NT, **chủ thể dim** | chưa có dữ liệu (chưa đối chiếu hatch/vật liệu thật) | Đo theo trục X (dài), vuông góc vách (dày); dim chuỗi đoạn + tổng để dạng tham chiếu `(11122)`; đơn vị: m dài / m² mặt bằng / m³ nếu có cao độ | `iso-drawing-workflow/PLAYBOOK.md`, `ap-dung-lobby.md`, `lobby-analysis.json` (`green`, `lobby_dims`), `iso-cad-library/README.md` §2 |
| 2 | Khung vách khu A (cụm 1, mặt bằng) | ~899×909 (X 372147–373046, Y −462672..−461763); tường tây dài 799,7, dày 30,0; tường đông dài 484,7; tường bắc dài 334,9; tường nam dài 886,1 (chuỗi X); tổng X (898,8), tổng Y (909,4) — tham chiếu | `HX-NT-NetCat` xanh lá 0.35 | chưa có dữ liệu | Vách xiên ~1,5° → dim thẳng hàng (aligned) theo hướng vách, không dim 0°/90°; dày đo vuông góc tại chỗ (Y-extent 40,2/44,7 đã gồm độ xiên, không lấy làm dày); đơn vị: m dài / cái khung | `iso-drawing-workflow/ap-dung-lobby.md` §4.1, `area350-detail.json` (`netcat`), `zwcad-dim/dimplan1588.json` (plan 1, frames) |
| 3 | Khung vách khu C (cụm 1, mặt bằng) | ~1.133×632 (X 381840–382973, Y −462672..−462040); khung chính 913,2×550,2; mảnh đầu hồi 132,7×106,7; tổng X (1.133,2), tổng Y (632,3) — tham chiếu | `HX-NT-NetCat` xanh lá 0.35 | chưa có dữ liệu | Dim aligned theo đầu hồi nghiêng; đơn vị: m dài / cái khung | `iso-drawing-workflow/ap-dung-lobby.md` §4.3, `area350-detail.json`, `zwcad-dim/dimplan1588.json` (plan 1, frames) |
| 4 | Khung vách 9 khung còn lại (cụm 3, 5, 7, 9, 11) | Cụm 3: 913,5×540,2 và 1.248,2×568,4; cụm 5: 1.071,9×559,2; cụm 7: 923,3×908,4 và 912,9×596,5; cụm 9: 1.125,8×596,5 và 912,9×614,8; cụm 11: 1.070,9×596,5 và 997,4×662,5; dày tất cả 29,9–30,0 | `HX-NT-NetCat` xanh lá 0.35 | chưa có dữ liệu | Như mục 2; tổng cộng 11 khung vách trong 6 cụm mặt bằng; đơn vị: cái / m dài | `zwcad-dim/dimplan1588.json` (plan 3/5/7/9/11, frames), `zwcad-dim/dim1588-assessment.json` (clusters 3/5/7/9/11) |
| 5 | Trụ cửa khu B (2 trụ 2 bên cửa 900) | Trụ tây 186,9, trụ đông 186,8; sâu 100,0 (Y −462075,6→−462175,6); tổng cụm (1.387,7) — tham chiếu | `HX-NT-NetCat` xanh lá 0.35 | chưa có dữ liệu | Đo X (rộng trụ) × Y (sâu); đơn vị: cái / m dài | `iso-drawing-workflow/ap-dung-lobby.md` §4.2 (B1–B4), `area350-detail.json` (`netcat`), `zwcad-dim/dimplan1588.json` (plan 1, groups post) |
| 6 | Cửa gỗ 1 cánh 900×2200 | 900×2200, 1 cái; lỗ cửa 1.014,0 (= cửa 900 + khe 2 bên, cần xác minh tại chỗ); insert tại (379839,9; −461960,6), xoay 180° | Block Revit `DW_CuaGo_1Canh-Mo1Chieu 900×2200`, layer `A-DOOR` | Gỗ (theo tên block; hãng/mã vật liệu: chưa có dữ liệu) | Đếm theo block INSERT; lỗ cửa đo X trên mặt bằng; đơn vị: cái (bộ cửa gồm cánh + khung + phụ kiện: chưa có dữ liệu chi tiết) | `iso-drawing-workflow/lobby-analysis.json` (`area350.inserts`, `doors`), `area350-detail.json` (`doors`), `ap-dung-lobby.md` §4.2 (B5) |
| 7 | Cửa 2 cánh `DOR_Cua-2-Canh` | Lỗ cửa 1.504,0; 8 cái (cụm 3: 2, cụm 5: 1, cụm 7: 1, cụm 9: 2, cụm 11: 2); tổng cụm 1.766,7–2.491,3 tùy vị trí | Block Revit `DOR_Cua-2-Canh`, layer `A-DOOR` | chưa có dữ liệu (kích thước cánh, chiều cao cửa: chưa có dữ liệu) | Đếm theo block INSERT; lỗ đo X trên mặt bằng; đơn vị: cái | `zwcad-dim/dimplan1588.json` (plan 3/5/7/9/11, doors), `zwcad-dim/dim1588-assessment.json` |
| 8 | Tường XD (tường xây, không phải chủ thể nội thất) | Dày 230 (1 dim duy nhất đo được); các đoạn tường còn lại: chưa có dữ liệu số đo tổng hợp (49 LINE `HX-XD-TUONG` trong khu 350; toàn selection 1588: 245 thực thể `HX-XD-TUONG`) | `HX-XD-TUONG`, cam RGB(255,127,0), nét 0.25, Continuous | chưa có dữ liệu (gạch/bê tông: chưa đối chiếu) | Đo dày vuông góc tường; dài đo theo trục tường; đơn vị: m dài / m² (dài×cao — cao: chưa có dữ liệu) / m³ (dài×dày×cao — cao: chưa có dữ liệu) | `iso-drawing-workflow/lobby-analysis.json` (`lobby_dims` meas 230.0), `iso-cad-library/README.md` §2, `zwcad-dim/dim1588-assessment.json` |
| 9 | Mặt đứng cụm cửa B | Rộng 1.014,0 (X 379332,9–380346,9), cao 3.000,0 (Y −459901,9..−456901,9); diện tích 3,042 m² (tính từ số đo thật); khung trong 920,7 / 876,7; đố ngang 40,0; đầu 44,0 | `HX-NT-NetThayNT` (76,76,38), nét 0.18, Continuous — nét thay/phương án, 80 thực thể trong khu 350 | chưa có dữ liệu (kính/đá: chưa đối chiếu) | Đo X (rộng) × Y (cao, trên mặt đứng); đơn vị: m² (rộng×cao, trừ lỗ cửa nếu có) | `iso-drawing-workflow/ap-dung-lobby.md` §4.2 (B6–B9), `area350-detail.json` (`netthaynt_sample`), `lobby-analysis.json` (`lobby_dims` meas 3000.0) |
| 10 | Mặt đứng 6 cụm (toàn selection 1588) | 47 module; tổng diện tích 146,107 m² (tính từ số đo thật từng module w×h); module điển hình: rộng 1.100 (19 module), 1.504 (8 — cửa 2 cánh), 899,7 (8), 899,0–997,7 (lẻ); cao 2.900 (đa số) / 3.000 (cửa); khe giữa module 100,0 (nhiều chỗ), 231,3–616,3 (lẻ) | `HX-NT-NetThayNT` + `HX-NT-HATCH` (537 NetThayNT + 258 hatch trong 6 cụm mặt đứng) | chưa có dữ liệu | Mỗi module đo rộng×cao, cộng dồn; khe/chỉ đo riêng, không cộng vào diện tích panel; đơn vị: m² / module (cái) | `zwcad-dim/dimplan1588.json` (elev 2/4/6/8/10/12, modules), `zwcad-dim/dim1588-assessment.json` (clusters 2/4/6/8/10/12), `zwcad-dim/dim1588_v2_out.json` (modChain 86) |
| 11 | Trục (grid) | 2 đường trục xiên ~1,5°, tại X≈372612 và X≈382288 (cụm 1), khoảng trục ~9.676 (9.675,8 đo từ hình học); cụm 3: X≈387661 và X≈397337, khoảng 9.675,8; **chưa có tên trục** | `HX-XD-TRUC` (CENTER, nét 0.09) + `HX-NT-NetTruc` (CENTER, 0.18); block ký hiệu `KH Truc` / `HEXA_KH TÊN TRỤC` | — | Khoảng trục đo X tại cùng Y; đơn vị: m dài (khoảng cách trục) | `iso-drawing-workflow/ap-dung-lobby.md` §4.4 (D1), `area350-detail.json` (`truc`), `zwcad-dim/dimplan1588.json` (plan 1/3, axes) |
| 12 | Vòng cung lớn (ARC ngang toàn khu) | Dây (chord) 11.869,1 (X 371647,8–383516,9); võng (sagitta) 94,7 (cụm 1) / 97,7 (cụm 3); bán kính R 185.000, tâm (377452,5; −277324,0) — tính từ hình học ARC; **chưa dim bán kính/tâm trên bản vẽ** | Chưa rõ layer của ARC (chưa có dữ liệu — cần đọc entity ARC) | chưa có dữ liệu | Đo dây + võng, suy R; hoặc đọc trực tiếp R/tâm từ entity ARC; đơn vị: m dài (dây/cung) | `iso-drawing-workflow/ap-dung-lobby.md` §4.4 (D2), `area350-detail.json` (`truc` ARC), `zwcad-dim/dimplan1588.json` (plan 1/3, arc) |
| 13 | Khoảng trống sảnh chính | 3.427 (368221,3→371647,8) giữa vách xanh và khu 350 | — | — | Đo X giữa 2 cụm; đơn vị: m dài | `iso-drawing-workflow/ap-dung-lobby.md` §4.4 (D4) |
| 14 | Toàn bộ Lobby (mặt bằng + mặt đứng) | Rộng X 26.418 (357099–383517), cao Y 6.183 (−463069..−456886); 1:100 vừa A3 (264,2×61,8 mm giấy); 1:50 không vừa A3 (528,4 mm > 390) | — | — | Đo bbox toàn vùng; đơn vị: m² mặt bằng tổng (chưa có dữ liệu diện tích sàn từng phòng — 0 text tên phòng) | `iso-drawing-workflow/ap-dung-lobby.md` §2, `lobby-analysis.json` (extmin/extmax) |
| 15 | Hatch — vật liệu theo mẫu hatch (khu 350) | `ANSI32`×25, `AR-CONC`×14, `ANSI31`×8, `SOLID`×7, `WOOD8`×5, `FP_1`×2, `FP_2`×1, `FP_3`×5 = 67 hatch; toàn selection 1588: 343 hatch | `HX-NT-HATCH` (53) + `HX-XD-HATCH` (13) trong khu 350 | Gợi ý theo mẫu: `AR-CONC` = bê tông, `ANSI31/32` = gạch/thạch cao, `WOOD8` = gỗ, `SOLID` = đặc — **chưa đối chiếu vật liệu thật, chưa có dữ liệu diện tích từng hatch** | Đếm hatch theo mẫu; diện tích = đọc diện tích từng hatch (chưa đo — cần đo thêm); đơn vị: m² theo vật liệu | `iso-drawing-workflow/lobby-analysis.json` (`area350.hatches`), `ap-dung-lobby.md` §1, `PLAYBOOK.md` §5.2, `zwcad-dim/dim1588-assessment.json` |
| 16 | Tủ PCCC `FF_TuPCCC1` | 2 cái (block Revit `FF_TuPCCC 2-5706083-A_MB_T2`) | INSERT, layer chưa rõ (chưa có dữ liệu) | chưa có dữ liệu (kích thước tủ: chưa có dữ liệu) | Đếm INSERT; đơn vị: cái | `iso-drawing-workflow/lobby-analysis.json` (`area350.inserts`) |
| 17 | Mullion (đố cửa/kính) | `Rectangular Mullion 100×200mm` ×1; `Rectangular Mullion 50×100mm` ×1 | INSERT (Revit) | chưa có dữ liệu | Đếm INSERT; kích thước lấy theo tên block (100×200 / 50×100 mm); đơn vị: cái / m dài | `iso-drawing-workflow/lobby-analysis.json` (`area350.inserts`) |
| 18 | Cột ốp `opcot` (⚠️ chưa kiểm chứng trên VM) | Mặt bằng: ngoài 1.032×1.032 (X 352735,1–353767,1; Y −462947,1..−461915,1), lõi 900×900 (X 352801,1–353701,1; Y −462881,1..−461981,1); mặt đứng: rộng 1.032, cao 3.000; 3 mối ngang → 4 dải đều 750; mối dọc 540 từ mép trái | Block `opcot` (handles 3127D, 2B19A trong ZWCAD trên Hexa); layer vẽ/dim: chưa có dữ liệu (file out không có trên VM) | chưa có dữ liệu (vật liệu ốp cột: chưa có dữ liệu) | Mặt bằng đo X×Y (ngoài/lõi); mặt đứng đo rộng×cao, chia dải 750; đơn vị: m² ốp (chu vi×cao, trừ mối) / m dài mối | `zwcad-dim/opcot_draw.py` (hằng số hình học trong script; file `opcot_draw_out.json` / `opcot_verify_out.json` **không có trên VM**) |
| 19 | Sàn | 24 thực thể `A-FLOR` trong khu 350 (toàn selection: chưa tổng hợp) | `A-FLOR` | chưa có dữ liệu (vật liệu sàn, diện tích từng phòng: chưa có dữ liệu) | Diện tích = bbox/đường bao sàn từng phòng (chưa đo); đơn vị: m² | `iso-drawing-workflow/lobby-analysis.json` (`area350.layers`), `zwcad-dim/dim1588-assessment.json` |
| 20 | Kính / vách kính | `A-GLAZ-CURT` ×4, `A-GLAZ-CWMG` ×4 trong khu 350 | `A-GLAZ-CURT`, `A-GLAZ-CWMG`; kính XD `HX-XD-KINH` xanh nhạt (127,191,255), nét 0.13 | Kính (theo layer; dày/loại kính: chưa có dữ liệu) | Đo rộng×cao trên mặt đứng; đơn vị: m² | `iso-drawing-workflow/lobby-analysis.json` (`area350.layers`), `iso-cad-library/README.md` §2 |
| 21 | Trần thạch cao | Chỉ có layer, chưa có đối tượng đo được trong file đã đọc | `HX-XD-THACHCAO`, cyan (0,255,255), nét 0.18 | Thạch cao (theo tên layer) | chưa có dữ liệu | `iso-cad-library/template-inventory.json` (layers), `iso-cad-library/README.md` §2 |
| 22 | Thép | Chỉ có layer, chưa có đối tượng đo được trong file đã đọc | `HX-XD-THEP`, đỏ (255,0,0), nét 0.13 | Thép (theo tên layer) | chưa có dữ liệu | `iso-cad-library/template-inventory.json` (layers) |

**Tổng hợp selection 1588 (6 cụm mặt bằng + 6 cụm mặt đứng):** 1.588 vật thể, bbox X 371647,8–466612,1, Y −463046,0..−456901,9; 207 thực thể `HX-NT-NetCat`, 245 `HX-XD-TUONG`, 537 `HX-NT-NetThayNT`, 343 hatch; 9 cửa, 11 khung vách, 47 module mặt đứng; đã đặt 313 dim mới (verify 313/313 đúng, 0 sai) + sửa 1 dim tổng vách xanh thành tham chiếu `(11122)` — nguồn: `zwcad-dim/dim1588-assessment.json`, `dimplan1588.json`, `dim1588_v2_out.json`, `verify1588_v2_log.txt`.

## 2. Hệ layer / màu / nét — căn cứ nhận diện đối tượng (template ISOHEXA)

| Layer | Màu | Nét (mm) | Kiểu nét | Dùng để bóc tách |
|---|---|---|---|---|
| `HX-NT-NetCat` | ACI 100 → RGB(0,255,63) xanh lá | 0.35 (lineweight 35) | Continuous | **Vách/cấu kiện nội thất đang thiết kế — chủ thể dim/bóc tách chính** |
| `HX-NT-Tuong` | ACI 5 → xanh dương (0,0,255) | 0.30 | Continuous | Tường nội thất (không phải chủ thể đang thiết kế) |
| `HX-NT-NetManh` | ACI 253 → xám (153,153,153) | 0.09 | Continuous | Cạnh nhìn thấy |
| `HX-NT-NetKhuat` | ACI 168 → gần đen (0,9,38) | 0.09 | HIDDEN | Nét khuất |
| `HX-NT-NetThayNT` | ACI 57 → (76,76,38) | 0.18 | Continuous | Mặt đứng / phương án thay thế |
| `HX-NT-NetTruc` | ACI 248 → (38,0,9) | 0.18 | CENTER | Trục NT |
| `HX-NT-NetTrichCT` | ACI 12 → đỏ (165,0,0) | 0.25 | HIDDEN (xref rác `110607 50TH FLOOR PLAN$0$HIDDEN`) | Nét trích chi tiết — cần dọn linetype trước khi dùng |
| `HX-NT-GhiChu` | ACI 9 → xám (192,192,192) | 0.13 | Continuous | Ghi chú |
| `HX-NT-HATCH` | ACI 59 → (38,38,19) | 0 (ByBlock) | Continuous | Hatch NT |
| `HX-NT-TEXT` | ACI 3 → xanh lá (0,255,0) | ByBlock | Continuous | Text NT |
| `HX-XD-TUONG` | ACI 30 → cam RGB(255,127,0) | 0.25 | Continuous | Tường XD — **không phải chủ thể dim nội thất** |
| `HX-XD-THAY` | ACI 90 → xanh lá (0,255,0) | 0.25 | Continuous | Nét thay XD |
| `HX-XD-KINH` | ACI 151 → xanh nhạt (127,191,255) | 0.13 | Continuous | Kính |
| `HX-XD-THEP` | ACI 1 → đỏ (255,0,0) | 0.13 | Continuous | Thép |
| `HX-XD-THACHCAO` | ACI 4 → cyan (0,255,255) | 0.18 | Continuous | Thạch cao |
| `HX-XD-KHUAT` | ACI 4 → cyan | 0.05 | HIDDEN2 | Nét khuất XD |
| `HX-XD-NETCAT` | ACI 50 → vàng (255,255,0) | 0.09 | **HIDDEN2** | ⚠️ **Bẫy tên:** cùng tên "NETCAT" nhưng khác hẳn `HX-NT-NetCat` (vàng, nét đứt, 0.09) — nét cắt XD, không dùng dim nội thất |
| `HX-XD-TRUC` | ACI 9 → xám | 0.09 | CENTER | Trục XD |
| `HX-XD-MANH` | ACI 9 → xám | 0.09 | Continuous | Nét mạnh XD |
| `HX-XD-DIM` | ACI 8 → xám (128,128,128) | 0.18 | Continuous | **Layer dim** |
| `HX-XD-TEXT` | ACI 7 → trắng | 0.18 | Continuous | Text XD |
| `HX-XD-HATCH` | ACI 252 → xám (102,102,102) | 0.13 | Continuous | Hatch XD |
| `HX-MEP-*` (15 layer) | Đỏ = điện/gas/chữa cháy; cyan = điện nhẹ/ống gió/báo cháy; xanh dương = nước | 0.15 (trừ `MẶT BẰNG` 0.05) | Riêng (GAS_LINE, THOAT PHAN, TTA, RUA, mem) | Cơ điện — chưa có đối tượng bóc tách trong file đã đọc |

Nguồn: `iso-cad-library/template-inventory.json` (42 layer, lineweight = số ×0,01 mm), `iso-cad-library/README.md` §2. Tổng template: 42 layer (HX-XD 13, HX-MEP 15, HX-NT 10, còn lại 0/Defpoints/HX_KY HIEU/*ADSK_SYSTEM_LIGHTS).

## 3. Thư viện block NASJI đợt 1 — kích thước thật để bóc tách theo cái (29 file)

Nguồn: `iso-cad-library/blocks/INDEX.md`, `blocks/verify-batch1.json` (29/29 mở được bằng ezdxf; 1 ngoại lệ `bath-tub.dxf` là sheet nhiều mẫu, không chèn trực tiếp). **Cảnh báo đơn vị:** file NASJI không đồng nhất — hệ số scale khi chèn vào bản vẽ mm: inch ×25,4; mét (header ghi sai là inch) ×1000; mm ×1.

| Nhóm | Block / file | Kích thước thật (mm) | Scale chèn |
|---|---|---|---|
| Nội thất | Giường đôi + tủ đầu giường `MAT-P02` | 2340×1900 | ×1000 |
| Nội thất | Giường king `BED-KING` | 1930×2032 (76"×80") | ×25,4 |
| Nội thất | Giường đơn `BED-TWIN` | 965×1981 (38"×78") | ×25,4 |
| Nội thất | Sofa 3 chỗ `SOFARND7` + 2 ghế `LOUNGRND` | sofa 2134×881; ghế 762×762 | ×1000 |
| Nội thất | Loveseat 2 chỗ | 1281×993 | ×1 |
| Nội thất | Ghế bành bọc nệm | 1202×1137 | ×1 |
| Nội thất | Bàn ăn tròn 6 ghế `table-8` | 2087×2265 | ×1000 |
| Nội thất | Bàn ăn vuông 4 ghế (ghế `SILLA` 572×415) | bàn+ghế ≈1700×2100 | ×1000 |
| Nội thất | Bàn làm việc `DESK-60X30` | 1524×762 (60"×30") | ×25,4 |
| Nội thất | Kệ sách `BOOKSHELF-48X12` | 1219×305 (48"×12") | ×25,4 |
| Nội thất | Ghế ăn `CHAIR-DINING` | 457×508 (18"×20") | ×25,4 |
| Nội thất | Cụm 4 bàn văn phòng `ut` | 3400×3400 | ×1000 |
| Bếp | Bếp chữ L (hình rời, layer `NOI THAT`, không phải block) | 3621×2509 | ×1000 |
| Bếp | Chậu rửa đôi | 815×831 | ×1 |
| Bếp | Tủ lạnh `FRIDGE-36` | 914×762 (36") | ×25,4 |
| Bếp | Bếp nấu `RANGE-30` | 762×635 (30") | ×25,4 |
| Bếp | Đảo bếp `ISLAND-KITCHEN` | 2134×914 (84"×36") | ×25,4 |
| Vệ sinh | Bồn cầu + két nước `toilet-3` | 563×709 | ×1000 |
| Vệ sinh | Bồn cầu `TOILET` | 508×737 (20"×29") | ×25,4 |
| Vệ sinh | Chậu rửa mặt | 570×430 | ×1 |
| Vệ sinh | Bồn tắm `TUB` | 1524×762 (60"×30") | ×25,4 |
| Vệ sinh | Sen tắm `SHOWER-60X32` | 1524×813 (60"×32") | ×25,4 |
| Vệ sinh | Sheet nhiều mẫu bồn tắm (1113/1115/1165) | chưa có dữ liệu (chỉ tra cứu, không chèn) | — |
| Cửa | Cửa đơn + cung mở 90° | 782×700 | ×1 |
| Cửa | Cửa đôi + cung mở | 1368×600 | ×1 |
| Cửa | Cửa xoay 36" `DOOR-SWING-36` | 1143×972 | ×25,4 |
| Cửa | Cửa gấp 60" `DOOR-BIFOLD-60` | 1753×276 | ×25,4 |
| Cửa sổ | Cửa sổ đơn 36" `WINDOW-SINGLE-36` | 914×114 | ×25,4 |
| Cửa sổ | Cửa sổ trượt 72" `WINDOW-SLIDER-72` | 1829×114 | ×25,4 |

Đơn vị bóc tách: **cái** (đếm INSERT) + kích thước phủ bì để tính m² chiếm chỗ. Vật liệu từng block: chưa có dữ liệu.

## 4. Block trong template ISOHEXA — chỉ có tên, chưa có kích thước đo

| Block | Ghi chú trong template | Kích thước thật |
|---|---|---|
| `SAP38`, `KINHSAP38`, `EA55-KINH`, `VACHXINFA 55` | Cửa/kính/vách nhôm Xingfa (SAP38: 6 thực thể; EA55-KINH: 594 thực thể LINE 372 + ARC 222) | chưa có dữ liệu (chưa đo bbox từng block) |
| `BETONG`, `TUONG`, `CATNT`, `VTC`, `VTCT`, `XUONGTC` | Vật liệu / chi tiết tường, thạch cao | chưa có dữ liệu |
| `KH Truc`, `HEXA_KH TÊN TRỤC` | Ký hiệu trục (vòng tròn + chữ/số) | chưa có dữ liệu |
| `KH Tencua`, `HEXA_KH THÔNG SỐ CỬA` | Ký hiệu tên + thông số cửa | chưa có dữ liệu |
| `GC Tenphong01`, `roomname`, `GC Tentang` | Ký hiệu tên phòng | chưa có dữ liệu |
| `HEXA_KH LỚP VẬT LIỆU` | Ký hiệu lớp vật liệu | chưa có dữ liệu |
| `codo`, `kihieucaodomcmd`, `CCD`, `DODOC`, `kihieuhuongdoc` | Cao độ, độ dốc, hướng đọc | chưa có dữ liệu |
| `HEXA_BIA KHUNG TEN1`, `XDHX-KBV`, `HEXA_KHUNG TEN HANG`, `HANGMUC`, `DMBV` | Khung tên A3 420×297, attributes TLBV/HANGMUC/CHUDAUTU/DIACHI/TENDUAN | 420×297 (khổ A3) |
| `truc cat nho`, `HEXA_KH TRÍCH DIỆN TƯỜNG SANG BV KHÁC` | Ký hiệu trích chi tiết / mặt cắt | chưa có dữ liệu |

Nguồn: `iso-cad-library/template-inventory.json` (49 block), `iso-cad-library/README.md` §1/§4, `iso-drawing-workflow/PLAYBOOK.md` §5.4.

## 5. Cách đo (quy tắc bóc tách rút ra từ file)

| Hạng mục bóc tách | Đo thế nào | Đơn vị | Nguồn |
|---|---|---|---|
| Dài vách/tường | Dim chuỗi đoạn nối tiếp theo hướng vách (aligned nếu vách xiên ~1,5°); tổng để dạng tham chiếu `(…)` — không đóng kín chuỗi | m | `PLAYBOOK.md` §4, `ap-dung-lobby.md` §4 |
| Dày vách/tường | Đo vuông góc với hướng vách tại chỗ; không lấy Y-extent/X-extent làm dày khi vách xiên | mm | `ap-dung-lobby.md` §4.1 (A5, A8) |
| Diện tích mặt đứng/panel | Rộng × cao từng module, cộng dồn; khe/chỉ đo riêng, không cộng vào panel | m² | `dimplan1588.json` (elev modules), mục 1 bảng trên |
| Diện tích mặt bằng vách | Dài × dày (chỉ khi vách thẳng; vách xiên/khung kín thì đọc diện tích polyline kín) | m² | Tính từ số đo thật mục 1 |
| Cửa | Đếm INSERT theo tên block; lỗ cửa đo X trên mặt bằng; kích thước cánh lấy theo tên block (900×2200 / 1504 lỗ) | cái | `lobby-analysis.json`, `dimplan1588.json` |
| Diện tích sàn/phòng | Đường bao sàn từng phòng (bbox/pline kín) — **chưa đo trong file đã đọc** | m² | `PLAYBOOK.md` §5.4 (block `roomname` + diện tích nếu có) |
| Vật liệu theo hatch | Đếm hatch theo mẫu (`AR-CONC`, `ANSI31/32`, `WOOD8`, `SOLID`, `FP_*`); diện tích từng hatch phải đo riêng — **chưa đo** | m² theo vật liệu | `PLAYBOOK.md` §5.2, `lobby-analysis.json` |
| Cao độ | Mét, 3 số lẻ, mốc ±0.000 — **0 cao độ trong bản vẽ** | m | `PLAYBOOK.md` §5.4, `ap-dung-lobby.md` §1 |
| Dimstyle | 1:20→`HX_1-20`, 1:100→`HX_1-100`; chữ giấy 2,2 mm, mũi tên 0,8; dec=0 cho dim kiến trúc (template đang dec=2 — sai, cần sửa); `HX_1-30` dimscale 20 (phải 30) | — | `iso-cad-library/README.md` §3, `template-inventory.json` (dimstyles) |

## 6. Thiếu dữ liệu — cần hỏi user hoặc đo thêm

| # | Thiếu gì | Vì sao cần | Cách lấy |
|---|---|---|---|
| 1 | Chiều cao vách (Z) | Không có cao độ → không tính được m² mặt đứng vách, m³ tường/vách, m² ốp/sơn | Đọc cao độ từ mặt đứng/mặt cắt, hoặc user cho cao trần (mặt đứng hiện cao 2900/3000 nhưng đó là cao module mặt đứng, chưa gắn với cao vách) |
| 2 | Diện tích sàn từng phòng + tên phòng | 0 text tên phòng trong khu 350 và toàn Lobby; không có đường bao phòng | User cho tên phòng; đo polyline kín sàn từng phòng |
| 3 | Vật liệu thật đối chiếu hatch | Hatch `ANSI32/AR-CONC/WOOD8` chưa đối chiếu vật liệu thật; vật liệu vách xanh, cửa 2 cánh, kính/đá mặt đứng chưa rõ | User xác nhận bảng vật liệu; đối chiếu mẫu hatch ↔ vật liệu thật |
| 4 | Diện tích từng hatch | Mới chỉ đếm số lượng hatch theo mẫu, chưa đo diện tích | Đo diện tích từng HATCH entity trong DXF |
| 5 | Kích thước block template (Xingfa SAP38/EA55, BETONG, TUONG…) | 49 block template chưa đo bbox | Đo bbox từng block trong `template.dxf` |
| 6 | Cột opcot — file kết quả | `opcot_draw_out.json` / `opcot_verify_out.json` không có trên VM (chỉ có trên Hexa); số liệu mục 1.18 lấy từ hằng số trong script, chưa kiểm chứng | Copy file out từ Hexa về VM, hoặc chạy lại probe trên Hexa |
| 7 | Tên trục, cao độ sàn (±0.000), hướng bắc | 0 trục có tên, 0 cao độ, 0 tên phòng trong Lobby | User quyết tên trục/phòng; đặt block `KH Truc`, `codo` |
| 8 | 3 quyết định user còn treo | (a) 20 dim mặt đứng cũ giữ hay xóa; (b) mặt đứng đặt trên hay dưới mặt bằng trên tờ; (c) tên phòng khu 350 | Hỏi user (đã ghi trong `ap-dung-lobby.md` §6) |
| 9 | Tường XD: dài/diện tích từng đoạn | Mới có 1 dim dày 230; 245 thực thể `HX-XD-TUONG` chưa đo dài từng đoạn | Đo từng LINE/POLYLINE `HX-XD-TUONG` theo cụm |
| 10 | Cửa 2 cánh: chiều cao, vật liệu, phụ kiện | Tên block `DOR_Cua-2-Canh` không kèm kích thước cao; chỉ có lỗ 1504 | Đọc block definition Revit hoặc user cho catalogue cửa |

---
*Ghi chú nguồn tổng:* `~/workspace/iso-drawing-workflow/PLAYBOOK.md`, `ap-dung-lobby.md`, `lobby-analysis.json`, `area350-detail.json`; `~/workspace/iso-cad-library/README.md`, `template-inventory.json`, `blocks/INDEX.md`, `blocks/verify-batch1.json`; `~/workspace/zwcad-dim/dim1588-assessment.json`, `dimplan1588.json`, `dim1588_v2_out.json`, `verify1588_v2_log.txt`, `opcot_draw.py` / `opcot_probe.py` / `opcot_verify.py` (script, không có file out trên VM). Ngày rút: 2026-11-30.
