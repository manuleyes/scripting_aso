#!/usr/bin/env bash
# =============================================================================
# ej_bash_12.sh — adivina.sh
#
# Escoge un número aleatorio entre 1 y 20, pregunta al usuario, le indica
# si el número es más pequeño o más grande, y continúa hasta que acierte.
# Al acertar muestra el número de intentos.
#
# Uso: ./ej_bash_12.sh
# =============================================================================

secreto=$(( (RANDOM % 20) + 1 ))
intentos=0

echo "He pensado un número entre 1 y 20. ¡Adivínalo!"

while true; do
    read -p "Tu intento: " intento
    (( intentos++ ))

    if (( intento < secreto )); then
        echo "Es más grande"
    elif (( intento > secreto )); then
        echo "Es más pequeño"
    else
        echo "¡Correcto! Era $secreto. Necesitaste $intentos intento(s)."
        break
    fi
done
