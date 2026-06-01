#!/usr/bin/env bash
# =============================================================================
# ej_bash_14.sh — piedra_papel_tijera.sh
#
# Simula el juego de Piedra, Papel o Tijera entre dos jugadores durante N
# partidas. Muestra los porcentajes de empate, victoria J1 y victoria J2.
#
# Uso:
#   ./ej_bash_14.sh <N>    N = número de partidas
#
# Ejemplo de uso encadenado:
#   for i in 10 50 100 1000 10000 100000; do
#     echo $i $(./ej_bash_14.sh $i)
#   done
# =============================================================================

partidas=${1:-10}
gana1=0
gana2=0
empates=0

for (( i=0; i<partidas; i++ )); do
    j1=$(( RANDOM % 3 ))    # 0=piedra  1=papel  2=tijera
    j2=$(( RANDOM % 3 ))

    if (( j1 == j2 )); then
        (( empates++ ))
    elif (( (j1==0 && j2==2) || (j1==1 && j2==0) || (j1==2 && j2==1) )); then
        (( gana1++ ))
    else
        (( gana2++ ))
    fi
done

pct_emp=$(echo "scale=2; $empates * 100 / $partidas" | bc)
pct_g1=$(echo  "scale=2; $gana1   * 100 / $partidas" | bc)
pct_g2=$(echo  "scale=2; $gana2   * 100 / $partidas" | bc)

# Asegurar formato con dos decimales aunque bc omita el cero inicial
printf "Empate = %05.2f %%, Gana 1 = %05.2f %%, Gana 2 = %05.2f %%\n" \
    "$pct_emp" "$pct_g1" "$pct_g2"
