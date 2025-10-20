#!/usr/bin/env python3
"""
Script de prueba de conectividad para Game Center
Alternativa a ansible ping cuando Ansible no funciona en Windows
"""

import socket
import sys
from concurrent.futures import ThreadPoolExecutor

# IPs de tu Game Center
hosts = {
    "Servidor Ubuntu": "192.168.1.100",
    "PC Admin": "192.168.1.101", 
    "PC Cliente 1": "192.168.1.102",
    "PC Cliente 2": "192.168.1.103"
}

def check_host(name, ip, port=22):
    """Verifica si un host está accesible en el puerto SSH"""
    try:
        sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        sock.settimeout(3)
        result = sock.connect_ex((ip, port))
        sock.close()
        
        if result == 0:
            return f"✅ {name} ({ip}) - ACCESIBLE"
        else:
            return f"❌ {name} ({ip}) - NO ACCESIBLE"
    except Exception as e:
        return f"❌ {name} ({ip}) - ERROR: {e}"

def main():
    print("🎮 VERIFICANDO CONECTIVIDAD DEL GAME CENTER")
    print("=" * 50)
    
    with ThreadPoolExecutor(max_workers=4) as executor:
        futures = [executor.submit(check_host, name, ip) for name, ip in hosts.items()]
        
        for future in futures:
            print(future.result())
    
    print("=" * 50)
    print("💡 Si algún host no es accesible:")
    print("   - Verifica que esté encendido")
    print("   - Verifica la configuración de red")
    print("   - Verifica que SSH esté habilitado")

if __name__ == "__main__":
    main()