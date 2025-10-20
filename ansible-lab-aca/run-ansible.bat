@echo off
REM ================================================
REM  Ejecutor de Ansible para Windows
REM  Detecta automáticamente WSL2 o Docker
REM ================================================

echo 🎮 Iniciando Game Center Ansible...

REM Verificar si WSL2 está disponible
wsl --list >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Usando WSL2 para ejecutar Ansible
    wsl bash -c "cd /mnt/c/Users/%USERNAME%/Downloads/ansible-lab-aca/ansible-lab-aca && chmod +x scripts/lab-manager.sh && ./scripts/lab-manager.sh"
) else (
    REM Verificar si Docker está disponible
    docker --version >nul 2>&1
    if %errorlevel% equ 0 (
        echo ✅ Usando Docker para ejecutar Ansible
        docker run -it --rm -v %cd%:/ansible -w /ansible python:3.9-slim bash -c "apt-get update && apt-get install -y ansible && chmod +x scripts/lab-manager.sh && ./scripts/lab-manager.sh"
    ) else (
        echo ❌ Necesitas instalar WSL2 o Docker para usar Ansible en Windows
        echo.
        echo 📋 Opciones:
        echo 1. Instalar WSL2: wsl --install
        echo 2. Instalar Docker Desktop
        echo 3. Usar una VM con Linux
        pause
    )
)