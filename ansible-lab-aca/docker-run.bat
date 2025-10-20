@echo off
REM Script para ejecutar Ansible desde Docker en Windows

echo ========================================
echo   🎮 GAME CENTER - ANSIBLE EN DOCKER
echo ========================================

REM Construir imagen Docker
echo 📦 Construyendo imagen Docker...
docker build -t ansible-gamecenter .

REM Ejecutar contenedor
echo 🚀 Iniciando contenedor Ansible...
docker run -it --rm -v %cd%:/ansible ansible-gamecenter

pause