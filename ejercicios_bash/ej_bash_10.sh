#!/usr/bin/env bash
# =============================================================================
# ej_bash_10.sh — temperatura.sh
#
# Lee las temperaturas del archivo temperatura.dat (una por línea) y muestra
# la temperatura media.
#
# Formato temperatura.dat:
#   23.5
#   18.2
#   25.0
#   ...
#
# Uso: ./ej_bash_10.sh
# =============================================================================

archivo="temperatura.dat"

if [ ! -f "$archivo" ]; then
    echo "Error: no se encuentra '$archivo'" >&2
    exit 1
fi

awk '
    NF > 0 { suma += $1; count++ }
    END {
        if (count == 0) { print "Sin datos"; exit 1 }
        printf "Temperatura media: %.2f\n", suma / count
    }
' "$archivo"
