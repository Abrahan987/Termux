#!/bin/bash

# Herramienta de Información del Sistema

echo "================================"
echo "   INFORMACIÓN DEL SISTEMA"
echo "================================"

echo "--- CPU & Tiempo de actividad ---"
uptime
echo ""

echo "--- Uso de Memoria (RAM) ---"
if [ -f /proc/meminfo ]; then
    grep -E "MemTotal|MemAvailable|MemFree" /proc/meminfo
else
    free -m
fi
echo ""

echo "--- Uso de Disco ---"
df -h / | grep -v "Filesystem"
echo ""

echo "--- Conectividad ---"
echo "IP Local: $(hostname -I | awk '{print $1}')"
echo "================================"
