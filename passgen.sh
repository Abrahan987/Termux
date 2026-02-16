#!/bin/bash

# Generador de Contraseñas Seguras

echo "================================"
echo "   GENERADOR DE CONTRASEÑAS"
echo "================================"

# Longitud por defecto o personalizada
longitud=${1:-16}

# Generar contraseña usando /dev/urandom
password=$(head /dev/urandom | tr -dc A-Za-z0-9 | head -c "$longitud")

echo "Tu nueva contraseña es: $password"
echo "Longitud: $longitud caracteres"
echo "================================"
