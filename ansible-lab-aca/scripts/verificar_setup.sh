#!/bin/bash
# ========================================
# SCRIPT DE VERIFICACIÓN - GAME CENTER
# ========================================

echo " Verificando configuración del Game Center..."
echo "=============================================="

# Colores
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

PROJECT_PATH="$(pwd)"
INVENTORY="$PROJECT_PATH/inventory/host.ini"

# 1. Verificar que Ansible está instalado
echo -n " Verificando Ansible... "
if command -v ansible &> /dev/null; then
    echo -e "${GREEN}✓ Instalado$(ansible --version | head -n1 | cut -d' ' -f2)${NC}"
else
    echo -e "${RED}✗ No instalado${NC}"
    echo "Instala Ansible: sudo apt install ansible"
    exit 1
fi

# 2. Verificar archivos del proyecto
echo -n " Verificando estructura del proyecto... "
if [[ -f "$INVENTORY" && -f "playbooks/site.yml" ]]; then
    echo -e "${GREEN}✓ Completa${NC}"
else
    echo -e "${RED}✗ Faltan archivos${NC}"
    exit 1
fi

# 3. Mostrar inventario
echo "  Hosts configurados:"
echo "----------------------------------------"
cat "$INVENTORY" | grep -E "^[0-9]|^[a-zA-Z].*ansible_host" | head -5
echo "----------------------------------------"

# 4. Probar conectividad
echo " Probando conectividad con las PCs..."
echo "----------------------------------------"
ansible all -m ping -i "$INVENTORY" --one-line 2>/dev/null || {
    echo -e "${YELLOW}⚠️  Algunas PCs no responden. Verifica:${NC}"
    echo "   - Las IPs están correctas"
    echo "   - Las PCs están encendidas"
    echo "   - El usuario SSH existe"
    echo "   - Las claves SSH están configuradas"
}

echo ""
echo -e "${GREEN} Para ejecutar el gestor principal:${NC}"
echo "   ./scripts/lab-manager.sh"
echo ""
echo -e "${GREEN} Comandos útiles:${NC}"
echo "   ansible-playbook playbooks/site.yml -i inventory/host.ini"
echo "   ansible all -m setup -i inventory/host.ini | grep ansible_distribution"