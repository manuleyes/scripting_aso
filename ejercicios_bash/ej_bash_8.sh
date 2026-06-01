#!/usr/bin/env bash
# =============================================================================
# ej_bash_8.sh — tabla_multiplicar.sh
#
# Muestra la tabla de multiplicar del número pasado como argumento.
#
# Uso:
#   ./ej_bash_8.sh <N>         Tabla de N (1-10)
#   ./ej_bash_8.sh --help      Muestra ayuda
#   ./ej_bash_8.sh             Muestra ayuda (sin argumentos)
#   ./ej_bash_8.sh X Y Z       Error: más de un argumento
# =============================================================================

ayuda() {
    echo "Uso: ./ej_bash_8.sh <N>"
    echo "Muestra la tabla de multiplicar de N (1-10)"
    echo ""
    echo "Opciones:"
    echo "  --help   Muestra este mensaje de ayuda"
}

if [ $# -eq 0 ] || [ "$1" = "--help" ]; then
    ayuda
    exit 0
fi

if [ $# -gt 1 ]; then
    echo "No se puede dar más de un argumento"
    exit 1
fi

n=$1

echo ""
echo "--- Tabla del $n ---"
for (( i=1; i<=10; i++ )); do
    printf "%d x %2d = %3d\n" "$n" "$i" $(( n * i ))
done
