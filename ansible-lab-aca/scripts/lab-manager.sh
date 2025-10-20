#!/bin/bash
# ================================================
#  Gestor de Laboratorio Académico con Ansible
#  Autor: Aron Márquez
#  Descripción: Automatiza tareas comunes en PCs del laboratorio
# ================================================

PROJECT_PATH="$(pwd)"
INVENTORY="$PROJECT_PATH/inventory/host.ini"

echo "=============================================="
echo "      GAME CENTER - AUTOMATIZADOR ANSIBLE"
echo "=============================================="
echo "Selecciona una opción:"
echo "1) Configurar red del Game Center"
echo "2) Crear grupos y usuarios"
echo "3) Instalar navegadores (Chrome, Brave y Opera)"
echo "4) Instalar software de gaming (Steam, Discord, etc.)"
echo "5) Configurar actualizaciones automáticas al apagar"
echo "6) Ejecutar configuración completa (1 al 6)"
echo "7) Verificar conectividad con todas las PCs"
echo "8) Salir"
echo "=============================================="
read -p "Opción: " opcion

case $opcion in
  1)
    echo "➡ Configurando red del Game Center..."
    ansible-playbook "$PROJECT_PATH/playbooks/configurar_red_gamecenter.yml" -i "$INVENTORY"
    ;;
  2)
    echo "➡ Ejecutando creación de grupos y usuarios..."
    ansible-playbook "$PROJECT_PATH/playbooks/crear_usuarios.yml" -i "$INVENTORY"
    ;;
  3)
    echo "➡ Instalando navegadores web..."
    ansible-playbook "$PROJECT_PATH/playbooks/instalar_navegadores.yml" -i "$INVENTORY"
    ;;

  4)
    echo "➡ Instalando software de gaming..."
    ansible-playbook "$PROJECT_PATH/playbooks/instalar_software_gaming.yml" -i "$INVENTORY"
    ;;
  5)
    echo "➡ Configurando actualizaciones automáticas al apagar..."
    ansible-playbook "$PROJECT_PATH/playbooks/actualizar_shutdown.yml" -i "$INVENTORY"
    ;;
  6)
    echo "➡ Ejecutando configuración completa del Game Center..."
    ansible-playbook "$PROJECT_PATH/playbooks/site.yml" -i "$INVENTORY"
    ;;
  7)
    echo "➡ Verificando conectividad con todas las PCs..."
    ansible all -m ping -i "$INVENTORY"
    ;;
  8)
    echo " Saliendo del gestor. ¡Hasta luego!"
    exit 0
    ;;
  *)
    echo " Opción no válida."
    ;;
esac
