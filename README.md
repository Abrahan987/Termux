# Termux Toolbox 🛠️

Una colección sencilla de herramientas útiles para Termux.

## Herramientas incluidas:

1.  **Información del Sistema (`sysinfo.sh`):** Muestra el uso de CPU, RAM, disco y red.
2.  **Generador de Contraseñas (`passgen.sh`):** Crea contraseñas aleatorias seguras de 16 caracteres.
3.  **Consulta de Clima (`weather.sh`):** Obtiene el clima actual basado en tu ubicación (requiere internet).
4.  **Organizador de Archivos (`organizer.sh`):** Clasifica archivos en carpetas (Imagenes, Documentos, Musica, Videos) según su extensión.

## Requisitos:

- `curl` (para la herramienta de clima): `pkg install curl`

## Cómo usar:

1. Dale permisos de ejecución a los scripts:
   ```bash
   chmod +x *.sh
   ```

2. Ejecuta el menú principal:
   ```bash
   ./toolbox.sh
   ```

O puedes ejecutar cada herramienta por separado:
- `./sysinfo.sh`
- `./passgen.sh`
- `./weather.sh`
- `./organizer.sh`
