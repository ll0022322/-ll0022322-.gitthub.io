@echo off
rem 用 VS Code 打开博客目录
set "CODE=%LOCALAPPDATA%\Programs\Microsoft VS Code\Code.exe"
if exist "%CODE%" (
  start "" "%CODE%" "%~dp0"
) else (
  where code >nul 2>nul && (start "" code "%~dp0") || (
    echo 没有找到 VS Code，请手动打开并选择文件夹：
    echo %~dp0
    pause
  )
)
