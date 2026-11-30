#!/bin/sh
# boc-tach — install script (Linux / macOS)
# Cài gói kiến thức bóc tách khối lượng kiến trúc / nội thất vào máy.
# Dùng:  bash install.sh            (cài vào ~/.local/share/boc-tach)
#        BOC_TACH_HOME=/opt/boc-tach bash install.sh   (cài vào vị trí khác)
# Gỡ:    rm -rf "$BOC_TACH_HOME" (mặc định ~/.local/share/boc-tach)
set -eu

DEST="${BOC_TACH_HOME:-$HOME/.local/share/boc-tach}"
SRC="$(cd "$(dirname "$0")" && pwd)"

echo "boc-tach — cài đặt vào: $DEST"

# 1. Kiểm tra file nguồn
if [ ! -f "$SRC/VERSION" ]; then
    echo "LỖI: không thấy VERSION — chạy install.sh từ thư mục gốc của gói." >&2
    exit 1
fi
VERSION="$(cat "$SRC/VERSION")"
echo "Phiên bản: $VERSION"

# 2. Copy gói (giữ nguyên cấu trúc; không cần quyền root)
mkdir -p "$DEST"
if command -v rsync >/dev/null 2>&1; then
    rsync -a --delete --exclude '.git' --exclude 'install.sh' "$SRC/" "$DEST/"
else
    cp -r "$SRC/data" "$SRC/rules" "$SRC/research" "$SRC/scripts" "$DEST/" 2>/dev/null || true
    cp "$SRC/VERSION" "$SRC/README.md" "$SRC/CHANGELOG.md" "$SRC/LICENSE" "$SRC/learning-log.md" "$DEST/"
fi

# 3. Kiểm tra sau khi cài
if [ ! -f "$DEST/VERSION" ] || [ "$(cat "$DEST/VERSION")" != "$VERSION" ]; then
    echo "LỖI: kiểm tra VERSION sau khi cài thất bại." >&2
    exit 1
fi
echo "Đã copy: data/ rules/ research/ scripts/ + README, CHANGELOG, LICENSE, learning-log, VERSION"

# 4. Kiểm tra python3 (cho scripts/takeoff.py)
if command -v python3 >/dev/null 2>&1; then
    echo "python3: $(python3 --version)"
else
    echo "CẢNH BÁO: không thấy python3 — scripts/takeoff.py cần python3 để chạy." >&2
fi

# 5. Lệnh tiện ích boctach (wrapper gọi takeoff.py)
mkdir -p "$DEST/bin"
cat > "$DEST/bin/boctach" <<EOF
#!/bin/sh
# boc-tach CLI — xuất BOQ CSV từ file số đo JSON
exec python3 "$DEST/scripts/takeoff.py" "\$@"
EOF
chmod +x "$DEST/bin/boctach"

echo ""
echo "Cài xong boc-tach v$VERSION."
echo "  Thử ngay:  $DEST/bin/boctach $DEST/data/examples/lobby-takeoff.json -o /tmp/lobby-boq.csv"
echo "  Đọc thêm:  $DEST/README.md"
case ":$PATH:" in
    *":$DEST/bin:"*) ;;
    *) echo "  (Tùy chọn) thêm vào PATH:  export PATH=\"\$PATH:$DEST/bin\"" ;;
esac
