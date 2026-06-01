#!/usr/bin/env bash
# =============================================================================
# ej_bash_9.sh — imag.sh
#
# Cambia la extensión de todos los archivos de la carpeta actual a .png,
# conservando el nombre base del archivo.
#
# Preparación (ejecutar antes del script para generar los archivos de prueba):
#   for i in jpeg jpg png gif tiff bmp svg
#   do
#     for((j=0;j<10;j++))
#     do
#       echo imag_${RANDOM}.$i > imag_${RANDOM}.$i
#     done
#   done
#
# Uso: ./ej_bash_9.sh
# =============================================================================

for archivo in *; do
    [ -f "$archivo" ] || continue           # Solo archivos (no directorios)
    extension="${archivo##*.}"
    nombre="${archivo%.*}"
    if [ "$extension" != "png" ]; then
        mv "$archivo" "${nombre}.png"
        echo "Renombrado: $archivo → ${nombre}.png"
    fi
done
