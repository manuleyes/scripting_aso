#!/usr/bin/env bash
# =============================================================================
# ej_bash_16.sh — analizar_cal.sh
#
# Analiza el archivo calendario.dat con el formato:
#   Mes  Dia  Hora  Cita
#
# Uso:
#   ./ej_bash_16.sh --help           Muestra ayuda
#   ./ej_bash_16.sh -mes <mes>       Nº de citas en ese mes
#   ./ej_bash_16.sh -d <dia>         Nº de citas en ese día (todos los meses)
#   ./ej_bash_16.sh -resumen citas   Citas ordenadas por frecuencia
# =============================================================================

archivo="calendario.dat"

ayuda() {
    echo "Uso : analizar [OPCION]"
    echo "Options:"
    echo "  -mes <mes>      muestra el número de citas que hay en un mes"
    echo "  -d <día>        muestra el número de citas que hay para ese día para todos los meses"
    echo "  -resumen citas  muestra las citas de forma ordenada por frecuencia"
}

if [ $# -eq 0 ] || [ "$1" = "--help" ]; then
    ayuda
    exit 0
fi

if [ ! -f "$archivo" ]; then
    echo "Error: no se encuentra '$archivo'" >&2
    exit 1
fi

case "$1" in
    -mes)
        awk -v mes="$2" '$1 == mes { count++ } END { print count+0 }' "$archivo"
        ;;
    -d)
        awk -v dia="$2" '$2 == dia { count++ } END { print count+0 }' "$archivo"
        ;;
    -resumen)
        # Extraer la cita (campos 4 en adelante) y contar ocurrencias
        awk '{ $1=$2=$3=""; sub(/^[[:space:]]+/, ""); print }' "$archivo" \
            | sort | uniq -c | sort -rn
        ;;
    *)
        ayuda
        exit 1
        ;;
esac
