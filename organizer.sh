#!/bin/bash

# Organizador de Archivos por Extensión

echo "================================"
echo "    ORGANIZADOR DE ARCHIVOS"
echo "================================"

# Directorios de destino
mkdir -p Imagenes Documentos Musica Videos

# Función para mover archivos
mover_archivos() {
    exts=$1
    dir=$2
    for ext in $exts; do
        # Verificar si existen archivos con esa extensión
        if ls *.$ext >/dev/null 2>&1; then
            echo "Moviendo archivos .$ext a $dir/..."
            mv *.$ext "$dir/"
        fi
    done
}

# Mover según tipo
mover_archivos "jpg jpeg png gif webp" "Imagenes"
mover_archivos "pdf doc docx txt pptx xlsx" "Documentos"
mover_archivos "mp3 wav flac" "Musica"
mover_archivos "mp4 mkv avi mov" "Videos"

echo "¡Organización completada!"
echo "================================"
