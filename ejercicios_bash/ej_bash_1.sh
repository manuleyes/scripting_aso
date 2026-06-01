#!/usr/bin/env bash
# =============================================================================
# ej_bash_1.sh — disk.sh
#
# Crea un script que imprima el porcentaje que está ocupada la partición /home.
# Salida esperada:
#   75% /home
#
# Uso: ./ej_bash_1.sh
# =============================================================================

df /home | awk 'NR==2 { print $5, $6 }'
