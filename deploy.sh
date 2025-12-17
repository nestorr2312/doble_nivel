#!/bin/bash
# deploy.sh
# Despliegue de WordPress sobre /var/www/html


# Pedir los datos de conexión a la base de datos (BD)
read -p "Nombre de la Base de Datos (ej: wordpress_db): " DB_NAME
read -p "Usuario de la Base de Datos (ej: wp_user): " DB_USER
read -s -p "Contraseña del Usuario de la Base de Datos: " DB_PASSWORD
echo # Salto de línea después de la contraseña oculta
read -p "IP o Hostname del servidor de la Base de Datos (backend): " DB_HOST

if [ -z "$DB_NAME" ] || [ -z "$DB_USER" ] || [ -z "$DB_PASSWORD" ] || [ -z "$DB_HOST" ]; then
    echo "ERROR: Todos los campos de la BD deben estar llenos. Saliendo."
    exit 1
fi

# Función para verificar el éxito del comando anterior
check_status() {
    if [ $? -ne 0 ]; then
        echo "ERROR: Falló el comando anterior. Saliendo del script."
        exit 1
    fi
}


# 1. Limpiar el directorio web por defecto
sudo rm -rf /var/www/html/*
check_status

# 2. Descargar la última versión de WordPress
wget -qO wordpress.tar.gz https://wordpress.org/latest.tar.gz
check_status

# 3. Descomprimir WordPress en el directorio web
sudo tar -xzf wordpress.tar.gz -C /var/www/html --strip-components=1
check_status
rm wordpress.tar.gz

# 4. Generar el archivo wp-config.php con los datos de la BD
cd /var/www/html
sudo cp wp-config-sample.php wp-config.php

# Reemplazar los valores de la BD en wp-config.php
sudo sed -i "s/database_name_here/$DB_NAME/g" wp-config.php
sudo sed -i "s/username_here/$DB_USER/g" wp-config.php
sudo sed -i "s/password_here/$DB_PASSWORD/g" wp-config.php
sudo sed -i "s/localhost/$DB_HOST/g" wp-config.php

# Opcional: Solicitar sales y keys a WordPress API para mayor seguridad
SALTS=$(wget -qO - https://api.wordpress.org/secret-key/1.1/salt/)
sudo sed -i '/#@-/d' wp-config.php
sudo sed -i '/\* @since 2.6.0/a '"$SALTS"'' wp-config.php

check_status

# 5. Configurar los permisos de archivos
# Establecer el propietario del directorio a 'www-data' (usuario de Apache)
sudo chown -R www-data:www-data /var/www/html
# Establecer permisos
sudo find /var/www/html/ -type d -exec chmod 755 {} \;
sudo find /var/www/html/ -type f -exec chmod 644 {} \;
check_status
