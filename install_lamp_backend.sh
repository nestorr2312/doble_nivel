#!/bin/bash
# install_lamp_backend.sh
# Instalación del servidor de base de datos MariaDB (backend)

# Función para verificar el éxito del comando anterior
check_status() {
    if [ $? -ne 0 ]; then
        echo "ERROR: Falló el comando anterior. Saliendo del script."
        exit 1
    fi
}

# 1. Actualizar la lista de paquetes
sudo apt update
check_status

# 2. Instalar el servidor de base de datos MariaDB (alternativa a MySQL)
sudo apt install -y mariadb-server
check_status

# 3. Habilitar y arrancar el servicio de MariaDB
sudo systemctl enable mariadb
sudo systemctl start mariadb
check_status
