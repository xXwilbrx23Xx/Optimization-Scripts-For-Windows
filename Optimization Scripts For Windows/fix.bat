@echo off
:: --- PASO 1: INTENTAR RENOMBRAR EN ARCHIVOS DE PROGRAMA ---
echo Intentando renombrar en Program Files...
ren "C:\Program Files\Windows Defender\MsMpEng.exe" MsMpEng.exe.bak
if %errorlevel%==0 (echo [OK] Archivo renombrado en Program Files) else (echo [X] No se encontro o ya estaba listo)

:: --- PASO 2: INTENTAR RENOMBRAR EN LA RUTA DE ACTUALIZACIONES (PLATFORM) ---
echo.
echo Intentando renombrar en ProgramData (Platform)...
for /d %%i in ("C:\ProgramData\Microsoft\Windows Defender\Platform\4*") do (
    ren "%%i\MsMpEng.exe" MsMpEng.exe.bak && echo [OK] Exito en subcarpeta: %%i
)

:: --- PASO 3: DESACTIVAR EL SERVICIO DESDE EL REGISTRO ---
echo.
echo Deshabilitando el inicio del servicio WinDefend...
reg add "HKLM\SYSTEM\CurrentControlSet\Services\WinDefend" /v "Start" /t REG_DWORD /d 4 /f

:: --- PASO 4: QUITAR EL MODO SEGURO PARA EL PROXIMO INICIO ---
echo.
echo Configurando el arranque normal...
bcdedit /deletevalue {current} safeboot

echo.
echo --- PROCESO TERMINADO ---
echo Si viste algun [OK], el Defender ya no arrancara.
pause
echo Reiniciando...
shutdown /r /t 0
