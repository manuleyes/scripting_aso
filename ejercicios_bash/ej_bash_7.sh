#!/usr/bin/env bash
# =============================================================================
# ej_bash_7.sh — tabla_multiplicar_read.sh
#
# Pide un número al usuario y muestra su tabla de multiplicar.
#
# Uso: ./ej_bash_7.sh
# =============================================================================

read -p "Introduce un número: " n

echo ""
echo "--- Tabla del $n ---"
for (( i=1; i<=10; i++ )); do
    printf "%d x %2d = %3d\n" "$n" "$i" $(( n * i ))
done
