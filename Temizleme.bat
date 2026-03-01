@echo off
title Proje Temizlik Aracı - Fatih
echo Masaustundeki projeler taranıyor...
echo C#, Flutter, Java, Next.js ve Python copleri temizlenecek.
echo.

powershell -ExecutionPolicy Bypass -Command "Get-ChildItem -Path '%USERPROFILE%\Desktop' -Recurse -Include bin,obj,build,.dart_tool,target,node_modules,.next,__pycache__,venv,.venv,env,.pytest_cache -Directory -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -Verbose"

echo.
echo ===========================================
echo Temizlik islemi basariyla tamamlandi!
echo ===========================================
pause