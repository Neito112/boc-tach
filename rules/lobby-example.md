# Ví dụ bóc tách — Entrance Lobby, Đại học Kiểm sát

> **Ví dụ làm việc (worked example)** từ 1 bản vẽ thật, không phải toàn bộ gói.
> Bản vẽ: `261119_Entrance Lobby.dwg` · Bản copy VM: `~/workspace/iso-drawing-workflow/Lobby_current.dwg` (12.425.054 byte, copy 2026-11-30 11:18).
> Đơn vị bản vẽ: mm, vẽ 1:1 trong modelspace (`$INSUNITS`=4). ⚠️ `$MEASUREMENT`=0 (imperial) — lệch với mm, chưa sửa.
> Dữ liệu máy đọc: `../data/examples/lobby-takeoff.json` · BOQ xuất ra: `../data/examples/lobby-boq.csv` (chạy `python3 scripts/takeoff.py data/examples/lobby-takeoff.json -o data/examples/lobby-boq.csv`).
> Chi tiết đầy đủ: `../research/user-drawing-knowledge.md`.

## 1. Số đo đã có

| Hạng mục | Số liệu | Đơn vị bóc | Nguồn |
|---|---|---|---|
| Vách xanh NetCat (vách chính phía tây) | Dài 11.122 (đoạn 36 / 4.601,4 / 5.648,6 khoảng cửa / 800,0 / 36); dày 30; S mặt bằng 0,334 m² | m dài / m² / m³ (khi có cao) | PLAYBOOK.md; lobby-analysis.json |
| Khung vách NetCat | 11 khung, 6 cụm mặt bằng (A ~899×909; C ~1.133×632; cụm 3/5/7/9/11) | cái / m dài | dimplan1588.json |
| Cửa gỗ 1 cánh 900×2200 | 1 cái; lỗ 1.014; insert (379839,9; −461960,6), xoay 180° | cái | lobby-analysis.json |
| Cửa 2 cánh DOR_Cua-2-Canh | 8 cái (lỗ 1.504) | cái | dimplan1588.json |
| Mặt đứng 6 cụm | 47 module; tổng 146,107 m² (module chuẩn 1.100×2.900; cửa 1.504×3.000) | m² / module | dimplan1588.json |
| Mặt đứng cụm cửa B | 1.014×3.000 = 3,042 m² | m² | ap-dung-lobby.md §4.2 |
| Cột ốp opcot ⚠️ | Ngoài 1.032×1.032, lõi 900×900, cao 3.000; 4 dải 750; ốp = chu vi × cao = 12,384 m² | m² ốp / m mối | opcot_draw.py (hằng số trong script — **chưa kiểm chứng**, file out không có trên VM) |
| Tường XD | Dày 230 (1 dim duy nhất đo được) | m dài / m² / m³ (khi có dài + cao) | lobby-analysis.json |
| Hatch theo mẫu (khu 350) | ANSI32×25, AR-CONC×14, ANSI31×8, SOLID×7, WOOD8×5, FP_1×2, FP_2×1, FP_3×5 | cái (đếm) → m² theo vật liệu (khi đo diện tích từng hatch) | lobby-analysis.json |
| Tủ PCCC FF_TuPCCC1 | 2 cái | cái | lobby-analysis.json |
| Mullion | 100×200mm ×1; 50×100mm ×1 | cái / m dài | lobby-analysis.json |
| Kính vách (khu 350) | A-GLAZ-CURT ×4, A-GLAZ-CWMG ×4 | cái → m² (khi đo rộng×cao) | lobby-analysis.json |
| Khoảng trục | ~9.676 (cụm 1: X≈372612 → X≈382288) | m | ap-dung-lobby.md §4.4 |
| Vòng cung lớn | Dây 11.869,1; võng 94,7/97,7; R 185.000 | m dài | ap-dung-lobby.md §4.4 |
| Toàn Lobby | Rộng X 26.418, cao Y 6.183; 1:100 vừa A3, 1:50 phải lên A1 | — | ap-dung-lobby.md §2 |

## 2. Hệ layer — căn cứ nhận diện đối tượng (template ISOHEXA, 42 layer)

| Layer | Màu | Dùng để bóc tách |
|---|---|---|
| `HX-NT-NetCat` | Xanh lá RGB(0,255,63), nét 0.35 | **Vách/cấu kiện nội thất đang thiết kế — chủ thể bóc tách chính** |
| `HX-NT-Tuong` | Xanh dương (0,0,255), 0.30 | Tường nội thất |
| `HX-NT-NetThayNT` | (76,76,38), 0.18 | Mặt đứng / phương án thay thế |
| `HX-NT-HATCH` | (38,38,19) | Hatch NT |
| `HX-XD-TUONG` | Cam RGB(255,127,0), 0.25 | Tường XD — **không phải chủ thể nội thất** |
| `HX-XD-KINH` | Xanh nhạt (127,191,255), 0.13 | Kính |
| `HX-XD-THEP` | Đỏ (255,0,0), 0.13 | Thép |
| `HX-XD-THACHCAO` | Cyan (0,255,255), 0.18 | Thạch cao |
| `HX-XD-NETCAT` | Vàng (255,255,0), 0.09, HIDDEN2 | ⚠️ **Bẫy tên:** ≠ `HX-NT-NetCat` — nét cắt XD, không dùng dim/bóc nội thất |
| `HX-XD-DIM` | Xám (128,128,128), 0.18 | Layer dim |

## 3. Thư viện block NASJI đợt 1 — bóc theo cái (29 block)

29/29 mở được bằng ezdxf; 28 đo được kích thước thật + 1 sheet bồn tắm chỉ tra cứu.
**Cảnh báo đơn vị:** file NASJI không đồng nhất — hệ số chèn vào bản vẽ mm: inch ×25,4 / mét (header ghi sai là inch) ×1000 / mm ×1.
Ví dụ: giường đôi 2340×1900; sofa 3 chỗ 2134×881; bàn ăn tròn 6 ghế 2087×2265; tủ lạnh 914×762; đảo bếp 2134×914; bồn cầu 563×709; bồn tắm 1524×762; cửa đơn 782×700; cửa sổ trượt 72" 1829×114. Chi tiết: `../research/user-drawing-knowledge.md` §3.

## 4. Thiếu dữ liệu — chưa bóc được (không ước lượng)

| # | Thiếu gì | Vì sao cần | Cách lấy |
|---|---|---|---|
| 1 | Chiều cao vách (Z) | Không tính được m² mặt đứng vách, m³ tường/vách, m² ốp/sơn | Đọc cao độ từ mặt đứng/mặt cắt, hoặc user cho cao trần |
| 2 | Diện tích sàn từng phòng + tên phòng | 0 text tên phòng trong Lobby | User cho tên phòng; đo polyline kín sàn từng phòng |
| 3 | Vật liệu thật ↔ hatch | Hatch chưa đối chiếu vật liệu thật | User xác nhận bảng vật liệu |
| 4 | Diện tích từng hatch | Mới chỉ đếm số lượng theo mẫu | Đo diện tích từng HATCH entity trong DXF |
| 5 | Kích thước 49 block template (Xingfa…) | Chưa đo bbox | Đo bbox từng block trong template.dxf |
| 6 | Cột opcot — file kết quả | File out chỉ có trên Hexa, không có trên VM | Copy file out từ Hexa về VM |
| 7 | Tên trục, cao độ sàn (±0.000), hướng bắc | 0 trục có tên, 0 cao độ, 0 tên phòng | User quyết |
