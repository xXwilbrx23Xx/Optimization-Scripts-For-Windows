@echo off
:: --- OPTIMIZADOR DE SERVICIOS ADICIONALES ---
:: Objetivo: Eliminar servicios que consumen recursos innecesariamente en equipos modestos.

echo Deteniendo servicios de fondo no esenciales...

:: 1. SysMain (Superfetch): Responsable del alto uso de disco
net stop SysMain
reg add "HKLM\SYSTEM\CurrentControlSet\Services\SysMain" /v "Start" /t REG_DWORD /d 4 /f

:: 2. Servicio de Telemetría (Connected User Experiences and Telemetry)
net stop DiagTrack
reg add "HKLM\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d 4 /f

:: 3. Servicio de informe de errores (WerSvc)
net stop WerSvc
reg add "HKLM\SYSTEM\CurrentControlSet\Services\WerSvc" /v "Start" /t REG_DWORD /d 4 /f

:: 4. Servicio de búsqueda (Windows Search) - Opcional, libera CPU
:: Si no usas el buscador de Windows, esto ayuda mucho.
net stop WSearch
reg add "HKLM\SYSTEM\CurrentControlSet\Services\WSearch" /v "Start" /t REG_DWORD /d 4 /f

:: --- SALIDA DE MODO SEGURO ---
bcdedit /deletevalue {current} safeboot

echo.
echo --- OPTIMIZACION COMPLETADA ---
echo Los servicios SysMain, Telemetria, Errores y Busqueda han sido desactivados.
echo La PC se reiniciara en 5 segundos...
timeout /t 5
shutdown /r /t 0