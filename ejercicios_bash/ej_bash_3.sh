#!/usr/bin/env bash
# =============================================================================
# ej_bash_3.sh — mac.sh
#
# Obtiene la dirección MAC de la primera tarjeta de red activa.
#
# Uso: ./ej_bash_3.sh
# =============================================================================

ip link show | awk '/ether/ { print $2; exit }'
