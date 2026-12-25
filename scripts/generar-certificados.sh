#!/bin/sh
set -e

# Crear el directorio si todavía no existe.
mkdir -p nginx/certs

# Generar una clave nueva y un certificado común para la web y el blog.
# En Git Bash evitamos que el CN se interprete como una ruta de Windows.
MSYS_NO_PATHCONV=1 openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
    -keyout nginx/certs/novaharvest.key \
    -out nginx/certs/novaharvest.crt \
    -subj "/CN=novaharvest.test" \
    -addext "subjectAltName=DNS:novaharvest.test,DNS:blog.novaharvest.test,DNS:localhost"
