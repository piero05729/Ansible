#!/bin/bash
# ======================================================
# Script de configuración inicial para el proyecto
# Ansible - Game Center
# Autor: Aron Márquez
# ======================================================

echo "🎓 Configurando proyecto Ansible para el Laboratorio Académico..."

# Colores para salida
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Funciones para mensajes
show_message() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

show_success() {
    echo -e "${GREEN}[OK]${NC} $1"
}

show_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

show_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# ==========================================
# 1. Verificar instalación de Ansible
# ==========================================
if ! command -v ansible &> /dev/null; then
    show_warning "Ansible no está instalado."
    show_message "Instalando Ansible..."
    
    if [[ "$OSTYPE" == "linux-gnu"* ]]; then
        if command -v apt &> /dev/null; then
            sudo apt update
            sudo apt install -y ansible
        elif command -v yum &> /dev/null; then
            sudo yum install -y ansible
        elif command -v dnf &> /dev/null; then
            sudo dnf install -y ansible
        fi
    elif [[ "$OSTYPE" == "darwin"* ]]; then
        if command -v brew &> /dev/null; then
            brew install ansible
        fi
    fi
fi

# Verificar instalación exitosa
if command -v ansible &> /dev/null; then
    show_success "Ansible $(ansible --version | head -n1 | cut -d' ' -f2) instalado correctamente."
else
    show_error "No se pudo instalar Ansible automáticamente. Instálalo manualmente e intenta de nuevo."
    exit 1
fi

# ==========================================
# 2. Generar clave SSH si no existe
# ==========================================
if [ ! -f ~/.ssh/id_rsa ]; then
    show_message "Generando clave SSH para conexión con las PCs del laboratorio..."
    ssh-keygen -t rsa -b 4096 -f ~/.ssh/id_rsa -N ""
    show_success "Clave SSH generada exitosamente."
else
    show_success "Ya existe una clave SSH configurada."
fi

# ==========================================
# 3. Crear estructura del proyecto
# ==========================================
PROJECT_PATH="$HOME/ansible-lab"

show_message "Creando estructura del proyecto en: $PROJECT_PATH"
mkdir -p "$PROJECT_PATH/playbooks"
mkdir -p "$PROJECT_PATH/scripts"
mkdir -p "$PROJECT_PATH/files"
mkdir -p "$PROJECT_PATH/group_vars"
mkdir -p "$PROJECT_PATH/host_vars"

# Archivo de inventario inicial
if [ ! -f "$PROJECT_PATH/inventory.ini" ]; then
cat <<EOF > "$PROJECT_PATH/inventory.ini"
[lab]
# Ejemplo de PCs del laboratorio académico
pc1 ansible_host=192.168.1.101 ansible_user=usuario ansible_password=tu_contraseña
pc2 ansible_host=192.168.1.102 ansible_user=usuario ansible_password=tu_contraseña
# Agrega más equipos según tu red
EOF
    show_success "Archivo de inventario creado: inventory.ini"
else
    show_warning "El archivo inventory.ini ya existe, no se sobrescribió."
fi

# ==========================================
# 4. Mover script principal si está en la raíz
# ==========================================
if [ -f "lab-manager.sh" ]; then
    show_message "Moviendo script lab-manager.sh a la carpeta scripts/..."
    mv lab-manager.sh "$PROJECT_PATH/scripts/lab-manager.sh"
    chmod +x "$PROJECT_PATH/scripts/lab-manager.sh"
    show_success "Script principal movido y con permisos listos."
else
    show_warning "No se encontró lab-manager.sh en la raíz actual."
fi

# ==========================================
# 5. Mensaje final
# ==========================================
echo ""
echo -e "${BLUE}=== COMANDOS ÚTILES DEL LABORATORIO ACADÉMICO ===${NC}"
echo " Verificar conexión con PCs:    ansible all -m ping -i inventory.ini"
echo " Crear usuarios y grupos:       ansible-playbook playbooks/crear_usuarios.yml -i inventory.ini"
echo " Instalar navegadores:          ansible-playbook playbooks/instalar_navegadores.yml -i inventory.ini"
echo " Actualizar sistema al apagar:  ansible-playbook playbooks/actualizar_shutdown.yml -i inventory.ini"
echo ""
echo -e "${GREEN} Proyecto Ansible del Laboratorio Académico configurado correctamente.${NC}"
echo -e "${GREEN}Ejecuta el panel principal con:${NC}  ./scripts/lab-manager.sh"
echo ""

