#!/usr/bin/env bash
# =============================================================================
# ej_bash_2.sh — mem.sh
#
# Obtiene solamente la memoria en MB ocupada y la escribe en free.log
# cada vez que se ejecute, sin borrar el registro anterior.
#
# Uso: ./ej_bash_2.sh
# =============================================================================

mem=$(free -m | awk 'NR==2 { print $3 }')
echo "$mem MB" >> free.log
echo "Memoria ocupada: $mem MB  (guardado en free.log)"
