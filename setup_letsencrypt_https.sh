#!/bin/bash
# setup_letsencrypt_https.sh
# Configuración de HTTPS con Let's Encrypt y Certbot


# Pide al usuario el dominio y un email para el certificado
read -p "Introduce tu dominio principal (ej: midominio.com): " DOMAIN
read -p "Introduce tu dirección de correo electrónico: " EMAIL

if [ -z "$DOMAIN" ] || [ -z "$EMAIL" ]; then
    echo "ERROR: El dominio y el email no pueden estar vacíos. Saliendo."
    exit 1
fi

# Función para verificar el éxito del comando anterior
check_status() {
    if [ $? -ne 0 ]; then
        echo "ERROR: Falló el comando anterior. Saliendo del script."
        exit 1
    fi
}

# 1. Instalar Certbot y el plugin de Apache
sudo apt update
sudo apt install -y certbot python3-certbot-apache
check_status

# 2. Habilitar el módulo SSL de Apache (si no está ya habilitado)
sudo a2enmod ssl
sudo systemctl restart apache2
check_status

# 3. Solicitar el certificado y configurar Apache automáticamente
# Certbot automáticamente crea el archivo de configuración VirtualHost en /etc/apache2/sites-available/
sudo certbot --apache -d "$DOMAIN" --non-interactive --agree-tos -m "$EMAIL" --redirect
check_status
