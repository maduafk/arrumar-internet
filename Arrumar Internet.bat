@echo off
setlocal
title Arrumar Internet
call :speed
echo Velocidade atual do cabo: %MB% Mb/s
if %MB% GEQ 1000 (
  echo Ja esta em 1 Gb/s ou mais. Nao precisa fazer nada.
  goto end
)

net session >nul 2>&1
if errorlevel 1 (
  echo Pedindo permissao de administrador, clique em Sim...
  powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
  exit /b
)

echo Reiniciando a placa de rede. A internet cai por alguns segundos...
powershell -NoProfile -Command "Restart-NetAdapter -Name 'Ethernet' -Confirm:$false"
powershell -NoProfile -Command "Start-Sleep 8; for ($i=0; $i -lt 15 -and (Get-NetAdapter -Name 'Ethernet').Status -ne 'Up'; $i++) { Start-Sleep 1 }"
call :speed
echo Velocidade agora: %MB% Mb/s
if %MB% GEQ 1000 (
  echo Pronto! Voltou para 1 Gb/s.
) else (
  echo Nao subiu. Reencaixe o cabo nas duas pontas e rode de novo.
  echo Se continuar, teste outra porta do roteador ou outro cabo.
)

:end
echo.
pause
exit /b

:speed
set MB=0
for /f %%s in ('powershell -NoProfile -Command "$a = Get-NetAdapter -Name 'Ethernet'; if ($a.Status -eq 'Up') { [int]($a.ReceiveLinkSpeed / 1000000) } else { 0 }"') do set MB=%%s
exit /b