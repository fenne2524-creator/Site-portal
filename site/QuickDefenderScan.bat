@echo off
:: Atualiza assinaturas e executa varredura (Microsoft Defender) — uso educacional
setlocal enableextensions

set DEFENDER="%ProgramFiles%\Windows Defender\MpCmdRun.exe"
if not exist %DEFENDER% set DEFENDER="%ProgramFiles(x86)%\Windows Defender\MpCmdRun.exe"

if not exist %DEFENDER% (
  echo Microsoft Defender não encontrado neste sistema.
  pause
  exit /b 1
)

echo Atualizando assinaturas...
%DEFENDER% -SignatureUpdate

echo Iniciando varredura rápida...
%DEFENDER% -Scan -ScanType 1

echo.
echo Para varredura completa, troque -ScanType 1 por -ScanType 2.
pause
endlocal
