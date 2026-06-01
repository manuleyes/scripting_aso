#!/usr/bin/env bash
# =============================================================================
# ej_bash_11.sh — rnd.sh
#
# Muestra N números aleatorios del 1 al 10, seguidos del mismo número de As.
#
# Salida esperada:
#   1 A
#   3 AAA
#   6 AAAAAA
#
# Uso:
#   ./ej_bash_11.sh        → 5 números (por defecto)
#   ./ej_bash_11.sh 8      → 8 números
# =============================================================================

n=${1:-5}

for (( i=0; i<n; i++ )); do
    num=$(( (RANDOM % 10) + 1 ))
    as=$(printf '%0.s A' $(seq 1 $num))   # genera N veces " A"
    as="${as// /}"                         # quita espacios → "AAAA..."
    echo "$num $as"
done
