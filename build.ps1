# Qt 5.12.9 + MSVC 2017 构建脚本
# 不改变系统环境，仅在当前 PowerShell 会话中设置

$QT_DIR = "C:\Qt\Qt5.12.9\5.12.9\msvc2017_64"
$MSVC_VCVARS = "C:\Program Files (x86)\Microsoft Visual Studio\2017\Community\VC\Auxiliary\Build\vcvars64.bat"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Qt 5.12.9 + MSVC 2017 构建脚本" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 检查路径
if (!(Test-Path "$QT_DIR\bin\qmake.exe")) {
    Write-Host "[错误] 找不到 qmake.exe: $QT_DIR\bin\qmake.exe" -ForegroundColor Red
    exit 1
}

if (!(Test-Path $MSVC_VCVARS)) {
    Write-Host "[错误] 找不到 MSVC 环境脚本: $MSVC_VCVARS" -ForegroundColor Red
    exit 1
}

# 导入 MSVC 环境
Write-Host "[1/4] 加载 MSVC 2017 环境..." -ForegroundColor Yellow
$cmdOutput = cmd /c "`"$MSVC_VCVARS`" && set"
$cmdOutput | ForEach-Object {
    if ($_ -match "^(.*?)=(.*)$") {
        [Environment]::SetEnvironmentVariable($matches[1], $matches[2], "Process")
    }
}

# 设置 Qt 环境
Write-Host "[2/4] 设置 Qt 环境变量（仅当前会话）..." -ForegroundColor Yellow
$env:PATH = "$QT_DIR\bin;$env:PATH"
$env:QTDIR = $QT_DIR

# 验证
Write-Host "[3/4] 验证环境..." -ForegroundColor Yellow
$qtVersion = qmake -query QT_VERSION
Write-Host "  Qt 版本: $qtVersion"

# 编译
Write-Host "[4/4] 编译项目..." -ForegroundColor Yellow
if (!(Test-Path "build")) {
    New-Item -ItemType Directory -Path "build" | Out-Null
}
Set-Location build

Write-Host "  - 生成 Makefile..."
qmake ..\QtTestProject.pro

Write-Host "  - 编译..."
nmake

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "构建成功！" -ForegroundColor Green
    Write-Host "可执行文件: $(Get-Location)\QtTestProject.exe" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
} else {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "构建失败！" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
}
