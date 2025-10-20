@echo off
REM ================================================
REM  Gestor de Game Center para Windows
REM  Requiere: WSL2 con Ansible o Docker
REM ================================================

title Game Center - Automatizador

:menu
cls
echo ==============================================
echo      🎮 GAME CENTER - AUTOMATIZADOR WINDOWS
echo ==============================================
echo Selecciona una opción:
echo 1) Configurar red del Game Center
echo 2) Crear grupos y usuarios  
echo 3) Instalar navegadores
echo 4) Instalar LibreOffice
echo 5) Instalar software de gaming
echo 6) Configurar actualizaciones automáticas
echo 7) Ejecutar configuración completa
echo 8) Verificar conectividad
echo 9) Abrir WSL2 (Ubuntu)
echo 0) Salir
echo ==============================================
set /p opcion="Opción: "

if "%opcion%"=="1" goto red
if "%opcion%"=="2" goto usuarios
if "%opcion%"=="3" goto navegadores
if "%opcion%"=="4" goto ofimatica
if "%opcion%"=="5" goto gaming
if "%opcion%"=="6" goto updates
if "%opcion%"=="7" goto completo
if "%opcion%"=="8" goto ping
if "%opcion%"=="9" goto wsl
if "%opcion%"=="0" goto salir
goto menu

:red
echo ➡ Configurando red del Game Center...
wsl ansible-playbook playbooks/configurar_red_gamecenter.yml -i inventory/host.ini
pause
goto menu

:usuarios
echo ➡ Creando grupos y usuarios...
wsl ansible-playbook playbooks/crear_usuarios.yml -i inventory/host.ini
pause
goto menu

:navegadores
echo ➡ Instalando navegadores...
wsl ansible-playbook playbooks/instalar_navegadores.yml -i inventory/host.ini
pause
goto menu

:ofimatica
echo ➡ Instalando LibreOffice...
wsl ansible-playbook playbooks/instalar_ofimatica.yml -i inventory/host.ini
pause
goto menu

:gaming
echo ➡ Instalando software de gaming...
wsl ansible-playbook playbooks/instalar_software_gaming.yml -i inventory/host.ini
pause
goto menu

:updates
echo ➡ Configurando actualizaciones...
wsl ansible-playbook playbooks/actualizar_shutdown.yml -i inventory/host.ini
pause
goto menu

:completo
echo ➡ Ejecutando configuración completa...
wsl ansible-playbook playbooks/site.yml -i inventory/host.ini
pause
goto menu

:ping
echo ➡ Verificando conectividad...
wsl ansible all -m ping -i inventory/host.ini
pause
goto menu

:wsl
echo ➡ Abriendo WSL2...
wsl
goto menu

:salir
echo 👋 Saliendo del gestor. ¡Hasta luego!
exit