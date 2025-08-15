@echo off
:: Backup seguro de pastas do usuário — uso educacional
:: Requer: Windows 10/11
:: Executar: clique direito > Executar como administrador (opcional)

setlocal enableextensions

:: Destino do backup
set DEST=%USERPROFILE%\Backups\%DATE:/=-%_%TIME::=-%
set DEST=%DEST: =_%

:: Permite que o(a) usuário(a) informe outro destino
set /p DEST_INFORMADO=Digite o caminho de destino ou pressione Enter para usar o padrão [%DEST%]: 
if not "%DEST_INFORMADO%"=="" set DEST=%DEST_INFORMADO%

:: Cria pastas necessárias
if not exist "%DEST%" mkdir "%DEST%"
if not exist "%DEST%\logs" mkdir "%DEST%\logs"

:: Caminhos de origem
set SRC1=%USERPROFILE%\Documents
set SRC2=%USERPROFILE%\Pictures
set SRC3=%USERPROFILE%\Desktop

:: Arquivo de log
set LOG=%DEST%\logs\backup_%DATE:/=-%_%TIME::=-%.log
set LOG=%LOG: =_%

:: Robocopy — copia sem apagar no destino
robocopy "%SRC1%" "%DEST%\Documents" /E /Z /COPY:DAT /R:1 /W:1 /NFL /NDL /NP /LOG+:"%LOG%"
robocopy "%SRC2%" "%DEST%\Pictures"  /E /Z /COPY:DAT /R:1 /W:1 /NFL /NDL /NP /LOG+:"%LOG%"
robocopy "%SRC3%" "%DEST%\Desktop"   /E /Z /COPY:DAT /R:1 /W:1 /NFL /NDL /NP /LOG+:"%LOG%"

echo.
echo Backup concluído. Destino: %DEST%
echo Log: %LOG%
pause
endlocal
