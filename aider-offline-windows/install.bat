@echo off
setlocal enabledelayedexpansion
chcp 65001 >nul
echo ============================================
echo   Aider 离线安装脚本（请勿关闭本窗口）
echo ============================================
echo.

cd /d "%~dp0"

REM 先检查命令是否存在，再调用，避免出现「不是内部或外部命令」的报错
REM 本离线包仅支持 Python 3.12，只使用 3.12 进行安装
set PY_CMD=
where py >nul 2>&1 && py -3.12 -c "import sys; sys.exit(0 if sys.version_info[:2]==(3,12) else 1)" >nul 2>&1 && set PY_CMD=py -3.12
if "!PY_CMD!"=="" where python >nul 2>&1 && python -c "import sys; sys.exit(0 if sys.version_info[:2]==(3,12) else 1)" >nul 2>&1 && set PY_CMD=python
if "!PY_CMD!"=="" where python3 >nul 2>&1 && python3 -c "import sys; sys.exit(0 if sys.version_info[:2]==(3,12) else 1)" >nul 2>&1 && set PY_CMD=python3
if "!PY_CMD!"=="" (
    echo [错误] 未检测到 Python 3.12。
    echo.
    echo 若您刚才看到「不是内部或外部命令」或「不是批处理文件也不是命令」，
    echo 说明本机尚未安装 Python 3.12，或安装时未勾选「Add Python to PATH」。
    echo.
    echo 请先安装 Python 3.12：
    echo   1. 打开本 U 盘中的 python-3.12-windows 文件夹；
    echo   2. 双击运行 python-3.12.9-amd64.exe；
    echo   3. 安装时务必勾选「Add python.exe to PATH」或「Add Python to PATH」；
    echo   4. 安装完成后关闭本窗口，重新双击 install.bat（若仍报错，可重启电脑后再试）。
    echo.
    pause
    exit /b 1
)
echo 将使用：!PY_CMD!
!PY_CMD! --version
echo.
echo 正在从本目录 wheels 文件夹离线安装 aider...
echo.
!PY_CMD! -m pip install --no-index --find-links=wheels aider-chat

if errorlevel 1 (
    echo.
    echo [失败] 安装出错。本包仅支持 Python 3.12，若您只有 3.14 请先安装 3.12 后再运行本脚本。
    echo.
    pause
    exit /b 1
)

echo.
echo ============================================
echo   安装完成！请打开本文件夹内的 配置一次.txt，按说明执行两行 setx 并复制 .aider.conf.yml 到主目录，新开 cmd 后输入 aider 即可运行。
echo ============================================
echo.
pause
