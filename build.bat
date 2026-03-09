@echo off
chcp 65001 >nul
setlocal

:: Qt 5.12.9 + MSVC 2017 构建脚本
:: 检测到的路径（不改变系统环境，仅当前会话有效）

set QT_DIR=C:\Qt\Qt5.12.9\5.12.9\msvc2017_64
set "MSVC_VCVARS=C:\Program Files (x86)\Microsoft Visual Studio\2017\Community\VC\Auxiliary\Build\vcvars64.bat"

echo ========================================
echo Qt 5.12.9 + MSVC 2017 构建脚本
echo ========================================
echo.

:: 检查路径是否存在
if not exist "%QT_DIR%\bin\qmake.exe" (
    echo [错误] 找不到 qmake.exe: %QT_DIR%\bin\qmake.exe
    exit /b 1
)

if not exist "%MSVC_VCVARS%" (
    echo [错误] 找不到 MSVC 环境脚本: %MSVC_VCVARS%
    exit /b 1
)

echo [1/4] 加载 MSVC 2017 环境...
call "%%MSVC_VCVARS%%"

echo [2/4] 设置 Qt 环境变量（仅当前会话）...
set PATH=%QT_DIR%\bin;%PATH%
set QTDIR=%QT_DIR%

echo [3/4] 验证 Qt 版本...
qmake -query QT_VERSION
echo.

:: 创建并进入构建目录
echo [4/4] 编译项目...
if not exist build mkdir build
cd build

echo   - 生成 Makefile...
qmake ..\QtTestProject.pro

echo   - 编译...
nmake

if %ERRORLEVEL% == 0 (
    echo.
    echo ========================================
    echo 构建成功！
    echo 可执行文件: %CD%\QtTestProject.exe
    echo ========================================
) else (
    echo.
    echo ========================================
    echo 构建失败！
    echo ========================================
)

endlocal
