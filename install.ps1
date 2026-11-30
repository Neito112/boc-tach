# boc-tach — install script (Windows, PowerShell)
# Cài gói kiến thức bóc tách khối lượng kiến trúc / nội thất vào máy.
# Dùng:  powershell -ExecutionPolicy Bypass -File install.ps1
#        $env:BOC_TACH_HOME = "D:\boc-tach"; powershell -ExecutionPolicy Bypass -File install.ps1
# Gỡ:    Remove-Item -Recurse $env:BOC_TACH_HOME (mặc định %LOCALAPPDATA%\boc-tach)
$ErrorActionPreference = "Stop"

$Dest = if ($env:BOC_TACH_HOME) { $env:BOC_TACH_HOME } else { Join-Path $env:LOCALAPPDATA "boc-tach" }
$Src = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "boc-tach — cài đặt vào: $Dest"

# 1. Kiểm tra file nguồn
if (-not (Test-Path (Join-Path $Src "VERSION"))) {
    Write-Error "Không thấy VERSION — chạy install.ps1 từ thư mục gốc của gói."
    exit 1
}
$Version = (Get-Content (Join-Path $Src "VERSION") -Raw).Trim()
Write-Host "Phiên bản: $Version"

# 2. Copy gói (giữ nguyên cấu trúc; không cần quyền admin)
New-Item -ItemType Directory -Force -Path $Dest | Out-Null
foreach ($dir in @("data", "rules", "research", "scripts")) {
    $from = Join-Path $Src $dir
    if (Test-Path $from) {
        Copy-Item -Recurse -Force $from (Join-Path $Dest $dir)
    }
}
foreach ($file in @("VERSION", "README.md", "CHANGELOG.md", "LICENSE", "learning-log.md")) {
    $from = Join-Path $Src $file
    if (Test-Path $from) { Copy-Item -Force $from (Join-Path $Dest $file) }
}

# 3. Kiểm tra sau khi cài
$InstalledVersion = (Get-Content (Join-Path $Dest "VERSION") -Raw).Trim()
if ($InstalledVersion -ne $Version) {
    Write-Error "Kiểm tra VERSION sau khi cài thất bại."
    exit 1
}
Write-Host "Đã copy: data/ rules/ research/ scripts/ + README, CHANGELOG, LICENSE, learning-log, VERSION"

# 4. Kiểm tra python (cho scripts/takeoff.py)
$py = Get-Command python -ErrorAction SilentlyContinue
if ($py) { Write-Host "python: $(python --version)" } else {
    Write-Warning "Không thấy python — scripts/takeoff.py cần python để chạy."
}

Write-Host ""
Write-Host "Cài xong boc-tach v$Version."
Write-Host "  Thử ngay:  python $Dest\scripts\takeoff.py $Dest\data\examples\lobby-takeoff.json -o $env:TEMP\lobby-boq.csv"
Write-Host "  Đọc thêm:  $Dest\README.md"
