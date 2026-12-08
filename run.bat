@echo off
rem 双击启动 FileGrep 图形界面（Windows）
setlocal
chcp 65001 >nul
cd /d "%~dp0" || exit /b 1

set "PY=.venv\Scripts\python.exe"
if exist "%PY%" goto :run

echo 未找到虚拟环境，正在创建…
set "BOOT=python"
where python >nul 2>nul || set "BOOT=py -3"
"%BOOT%" -m venv --system-site-packages .venv || exit /b 1
"%PY%" -m pip install -q --upgrade pip
"%PY%" -m pip install -q -r requirements.txt || exit /b 1

:run
"%PY%" -m filegrep --gui %*
