@echo off
:: --- PASO 1: MATAR SERVICIOS DE UPDATE ---
echo Deteniendo y deshabilitando Windows Update...
net stop wuauserv
net stop bits
net stop dosvc
reg add "HKLM\SYSTEM\CurrentControlSet\Services\wuauserv" /v "Start" /t REG_DWORD /d 4 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\bits" /v "Start" /t REG_DWORD /d 4 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\dosvc" /v "Start" /t REG_DWORD /d 4 /f

:: --- PASO 2: BLOQUEO POR POLÍTICAS ---
echo Aplicando politicas de No-Update...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /t REG_DWORD /d 1 /f

:: --- PASO 3: ASEGURAR SALIDA DE SAFE MODE ---
echo Configurando arranque normal (quitando Safeboot)...
bcdedit /deletevalue {current} safeboot

:: --- PASO 4: REINICIO FINAL ---
echo.
echo --- TODO LISTO ---
echo La PC se reiniciara en 5 segundos para quedar nítida.
timeout /t 5
shutdown /r /t 0