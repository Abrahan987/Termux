#!/bin/bash

# Consulta de Clima CLI

echo "================================"
echo "        CONSULTA DE CLIMA"
echo "================================"

# Verificar si curl está instalado
if ! command -v curl &> /dev/null; then
    echo "Error: 'curl' no está instalado."
    echo "Instálalo con: pkg install curl"
    echo "================================"
    exit 1
fi

# Intentar obtener el clima basado en la IP actual
echo "Obteniendo clima para tu ubicación..."
curl -s "wttr.in/?format=3"

if [ $? -ne 0 ]; then
    echo "Error: No se pudo conectar con wttr.in"
fi

echo "================================"
