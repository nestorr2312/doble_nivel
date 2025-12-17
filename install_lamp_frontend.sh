#!/bin/bash
# install_lamp_frontend.sh
# Instalación de Apache y PHP (frontend)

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

# 2. Instalar el servidor web Apache
sudo apt install -y apache2
check_status

# 3. Habilitar y arrancar el servicio de Apache
sudo systemctl enable apache2
sudo systemctl start apache2
check_status

# 4. Instalar PHP y módulos necesarios (incluyendo el módulo para MySQL/MariaDB)
# Nota: La versión de PHP puede variar. Usamos 8.1 como ejemplo.
sudo apt install -y php8.1 libapache2-mod-php8.1 php8.1-mysql php8.1-cli php8.1-curl php8.1-gd php8.1-mbstring php8.1-xml php8.1-zip
check_status

# 5. Reiniciar Apache para aplicar los cambios de PHP
sudo systemctl restart apache2
check_status
