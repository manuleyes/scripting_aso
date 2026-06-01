#!/usr/bin/env bash
# =============================================================================
# ej_bash_4.sh — listar_usuario_grupo.sh
#
# Saca por pantalla el nombre de los usuarios creados en el sistema
# y el grupo al que pertenecen.
#
# Salida esperada:
#   alumno1 : smr1
#   alumno2 : smr1
#   alumno3 : asir1
#
# Uso: ./ej_bash_4.sh
# =============================================================================

while IFS=: read -r usuario _ uid _ _ _ _; do
    if [ "$uid" -ge 1000 ] && [ "$uid" -ne 65534 ]; then
        grupo=$(id -gn "$usuario" 2>/dev/null)
        echo "$usuario : $grupo"
    fi
done < /etc/passwd
