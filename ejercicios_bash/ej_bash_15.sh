#!/usr/bin/env bash
# =============================================================================
# ej_bash_15.sh — notas.sh
#
# Analiza el archivo calificaciones.txt con el formato:
#   Nombre Apellido: nota1, nota2, nota3, nota4, nota5
#
# Muestra:
#   - Nº de alumnos matriculados
#   - Nº de alumnos que aprobaron todos los módulos
#   - Nº de alumnos que suspendieron 1, 2 o >=3 módulos
#   - Porcentaje de aprobados/suspensos
#
# Uso: ./ej_bash_15.sh
# =============================================================================

archivo="calificaciones.txt"

if [ ! -f "$archivo" ]; then
    echo "Error: no se encuentra '$archivo'" >&2
    exit 1
fi

total=0
aprobados_todos=0
susp1=0
susp2=0
susp3mas=0

while IFS= read -r linea; do
    [ -z "$linea" ] && continue
    (( total++ ))

    # Extraer la parte de notas (después de ':')
    notas_str=$(echo "$linea" | cut -d':' -f2)
    suspensos=0

    IFS=',' read -ra notas <<< "$notas_str"
    for nota in "${notas[@]}"; do
        nota=$(echo "$nota" | tr -d ' ')
        if (( nota < 5 )); then
            (( suspensos++ ))
        fi
    done

    case $suspensos in
        0) (( aprobados_todos++ )) ;;
        1) (( susp1++ ))           ;;
        2) (( susp2++ ))           ;;
        *) (( susp3mas++ ))        ;;
    esac

done < "$archivo"

suspensos_total=$(( total - aprobados_todos ))
pct_ap=$(echo  "scale=2; $aprobados_todos  * 100 / $total" | bc)
pct_sus=$(echo "scale=2; $suspensos_total  * 100 / $total" | bc)

echo "Número de alumnos matriculados        : $total"
echo "Aprobados todos los módulos           : $aprobados_todos"
echo "Suspendido un módulo                  : $susp1"
echo "Suspendidos dos módulos               : $susp2"
echo "Suspendidos tres o más módulos        : $susp3mas"
echo "Aprobados: ${pct_ap}%   Suspensos: ${pct_sus}%"
