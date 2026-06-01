#!/usr/bin/env bash
# =============================================================================
# ej_bash_13.sh — contar_monedas.sh
#
# Lee el número de monedas de cada línea de monedas.dat y muestra el total.
#
# Generar monedas.dat:
#   for((i=0;i<10;i++)); do echo $((RANDOM%10)); done > monedas.dat
#
# Uso: ./ej_bash_13.sh
# =============================================================================

archivo="monedas.dat"

if [ ! -f "$archivo" ]; then
    echo "Error: no se encuentra '$archivo'" >&2
    exit 1
fi

total=0
while IFS= read -r moneda; do
    (( total += moneda ))
done < "$archivo"

echo "Total de monedas: $total"
