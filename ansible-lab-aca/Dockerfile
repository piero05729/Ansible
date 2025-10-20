# Dockerfile para ejecutar Ansible en Windows
FROM python:3.9-slim

# Instalar Ansible y dependencias
RUN apt-get update && \
    apt-get install -y openssh-client sshpass && \
    pip install ansible && \
    rm -rf /var/lib/apt/lists/*

# Crear directorio de trabajo
WORKDIR /ansible

# Copiar archivos del proyecto
COPY . .

# Hacer ejecutables los scripts
RUN chmod +x scripts/*.sh

# Comando por defecto
CMD ["/bin/bash"]