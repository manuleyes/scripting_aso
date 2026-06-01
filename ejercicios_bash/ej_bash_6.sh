#!/usr/bin/env bash
# =============================================================================
# ej_bash_6.sh — lastlog.sh
#
# Muestra un listado ordenado con el nº de veces que se ha logueado cada
# usuario y el grupo al que pertenece.
#
# Salida esperada:
#   44 alumno1 smr1
#   32 alumno2 smr1
#   14 alumno3 asir1
#
# Uso: ./ej_bash_6.sh
# =============================================================================

last | awk 'NF > 0 && $1 != "reboot" && $1 != "wtmp" && $1 != "begins" { print $1 }' \
    | sort | uniq -c | sort -rn \
    | while read -r count usuario; do
        grupo=$(id -gn "$usuario" 2>/dev/null)
        echo "$count $usuario $grupo"
      done
