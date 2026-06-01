#!/usr/bin/env bash
# =============================================================================
# ej_bash_5.sh — lastlog_ip.sh
#
# Muestra un listado ordenado con el nº de veces que se ha logueado cada IP.
#
# Salida esperada:
#   16 10.2.104.100
#   11 10.2.3.100
#   10 139.47.103.76
#
# Uso: ./ej_bash_5.sh
# =============================================================================

last | grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' | sort | uniq -c | sort -rn
