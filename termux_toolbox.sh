#!/bin/bash

# Colores para la interfaz
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # Sin color

# Función para limpiar pantalla (opcional en scripts de Termux)
clear

while true; do
    echo -e "${BLUE}=======================================${NC}"
    echo -e "${YELLOW}       TERMUX MULTI-TOOL BOX           ${NC}"
    echo -e "${BLUE}=======================================${NC}"
    echo -e "${GREEN}1.${NC} Información del Sistema (RAM/Disco)"
    echo -e "${GREEN}2.${NC} Herramientas de Red (IP/Ping)"
    echo -e "${GREEN}3.${NC} Mantenimiento (Update/Upgrade)"
    echo -e "${GREEN}0.${NC} Salir"
    echo -e "${BLUE}=======================================${NC}"
    read -p "Selecciona una opción: " opt

    case $opt in
        1)
            echo -e "\n${YELLOW}--- Estado de la Memoria ---${NC}"
            free -m
            echo -e "\n${YELLOW}--- Uso del Disco ---${NC}"
            df -h | grep '^/' || df -h
            echo ""
            ;;
        2)
            echo -e "\n${YELLOW}--- IP Local ---${NC}"
            ip addr show | grep "inet " | grep -v 127.0.0.1 | awk '{print $2}' | cut -d/ -f1
            echo -e "\n${YELLOW}--- Probando Conexión (Ping Google) ---${NC}"
            ping -c 3 google.com
            echo ""
            ;;
        3)
            echo -e "\n${YELLOW}--- Buscando gestor de paquetes ---${NC}"
            if command -v pkg > /dev/null; then
                echo -e "${GREEN}Usando pkg...${NC}"
                pkg update
            elif command -v apt > /dev/null; then
                echo -e "${GREEN}Usando apt...${NC}"
                apt update
            else
                echo -e "${RED}No se encontró pkg ni apt.${NC}"
            fi
            echo ""
            ;;
        0)
            echo -e "${BLUE}¡Hasta luego!${NC}"
            exit 0
            ;;
        *)
            echo -e "${RED}Opción no válida. Intenta de nuevo.${NC}"
            ;;
    esac

    # Pausa para que el usuario vea el resultado antes de que el menú vuelva a aparecer
    if [ "$opt" != "0" ]; then
        read -n 1 -s -r -p "Presiona cualquier tecla para continuar..."
        echo -e "\n"
    fi
done
