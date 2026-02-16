#!/bin/bash

# Termux Toolbox - Menú Principal

show_menu() {
    clear
    echo "================================"
    echo "       TERMUX TOOLBOX"
    echo "================================"
    echo "1. Información del Sistema"
    echo "2. Generador de Contraseñas"
    echo "3. Consultar Clima"
    echo "4. Organizador de Archivos"
    echo "5. Salir"
    echo "================================"
    echo -n "Selecciona una opción [1-5]: "
}

while true; do
    show_menu
    read -r opcion
    case $opcion in
        1)
            ./sysinfo.sh
            echo ""
            echo "Presiona Enter para continuar..."
            read -r
            ;;
        2)
            ./passgen.sh
            echo ""
            echo "Presiona Enter para continuar..."
            read -r
            ;;
        3)
            ./weather.sh
            echo ""
            echo "Presiona Enter para continuar..."
            read -r
            ;;
        4)
            ./organizer.sh
            echo ""
            echo "Presiona Enter para continuar..."
            read -r
            ;;
        5)
            echo "¡Hasta luego!"
            exit 0
            ;;
        *)
            echo "Opción no válida. Inténtalo de nuevo."
            sleep 1
            ;;
    esac
done
