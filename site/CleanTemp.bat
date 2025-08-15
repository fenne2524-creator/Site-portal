@echo off
:: Limpeza segura de temporários e Lixeira — uso educacional
setlocal enableextensions

echo Limpando pasta TEMP do usuário...
for /d %%G in ("%TEMP%\*") do rd /s /q "%%G" 2>nul
del /f /q "%TEMP%\*.*" 2>nul

echo Limpando arquivos temporários do sistema...
forfiles /p "%SystemRoot%\Temp" /s /m *.* /d -3 /c "cmd /c del /f /q @file" 2>nul
for /d %%H in ("%SystemRoot%\Temp\*") do forfiles /p "%%H" /s /m *.* /d -3 /c "cmd /c del /f /q @file" 2>nul

echo Limpando Lixeira...
powershell -NoProfile -Command "Clear-RecycleBin -Force" 2>nul

echo Limpando cache básico de DNS...
ipconfig /flushdns >nul 2>nul

echo Concluído.
pause
endlocal
