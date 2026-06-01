#!/usr/bin/env bash
# =============================================================================
# ejercicio_examen_bash_2.sh — Gestión de capacidad de usuarios (cap.csv)
#
# Uso:
#   ./ejercicio_examen_bash_2.sh -help
#   ./ejercicio_examen_bash_2.sh -usuario [usuario] -capacidad [capacidad]
#   ./ejercicio_examen_bash_2.sh -usuario [usuario]          # capacidad aleatoria
#   ./ejercicio_examen_bash_2.sh -list
#   ./ejercicio_examen_bash_2.sh -listuser [usuario]
#   ./ejercicio_examen_bash_2.sh -delete [usuario]
# =============================================================================

CSV="cap.csv"

accion=""
usuario=""
capacidad=""

# --- Parseo manual de argumentos (permite cualquier orden) -------------------
args=("$@")
i=0
while [ $i -lt ${#args[@]} ]; do
    case "${args[$i]}" in
        -help)      accion="help" ;;
        -list)      accion="list" ;;
        -usuario)   accion="usuario";  i=$((i+1)); usuario="${args[$i]}" ;;
        -capacidad)                    i=$((i+1)); capacidad="${args[$i]}" ;;
        -listuser)  accion="listuser"; i=$((i+1)); usuario="${args[$i]}" ;;
        -delete)    accion="delete";   i=$((i+1)); usuario="${args[$i]}" ;;
    esac
    i=$((i+1))
done

# Sin argumentos → ayuda
if [ -z "$accion" ]; then
    accion="help"
fi

# --- Función de ayuda --------------------------------------------------------
mostrar_ayuda() {
    echo "-help"
    echo "-usuario [usuario] -capacidad [capacidad]"
    echo "-list"
    echo "-listuser [usuario]"
    echo "-delete [usuario]"
}

# =============================================================================
case "$accion" in

    # -------------------------------------------------------------------------
    help)
        mostrar_ayuda
        ;;

    # -------------------------------------------------------------------------
    usuario)
        # Si no se proporciona capacidad → número aleatorio 1-100
        if [ -z "$capacidad" ]; then
            capacidad=$(( (RANDOM % 100) + 1 ))
        fi

        if [ ! -f "$CSV" ]; then
            # El archivo NO existe → crearlo con cabecera y añadir entrada
            echo "user,size" > "$CSV"
            echo "$usuario,$capacidad" >> "$CSV"
            echo "Se crea el archivo cap.csv"
            echo "Se añade la entrada para el usuario $usuario"
        else
            # El archivo existe → comprobar si el usuario ya está
            existe=$(awk -F',' -v u="$usuario" 'NR>1 && $1==u { print; exit }' "$CSV")

            if [ -n "$existe" ]; then
                echo "EL $usuario no se añade ya que existe"
            else
                echo "$usuario,$capacidad" >> "$CSV"
                echo "Se añade la entrada para el usuario $usuario"
            fi
        fi
        ;;

    # -------------------------------------------------------------------------
    list)
        if [ ! -f "$CSV" ]; then
            echo "archivo no encontrado"
        else
            column -t -s ',' "$CSV"
        fi
        ;;

    # -------------------------------------------------------------------------
    listuser)
        if [ ! -f "$CSV" ]; then
            echo "archivo no encontrado"
        else
            entrada=$(awk -F',' -v u="$usuario" 'NR>1 && $1==u' "$CSV")

            if [ -n "$entrada" ]; then
                { head -1 "$CSV"; echo "$entrada"; } | column -t -s ','
            else
                echo "El usuario $usuario no existe"
            fi
        fi
        ;;

    # -------------------------------------------------------------------------
    delete)
        if [ ! -f "$CSV" ]; then
            echo "archivo no encontrado"
        else
            existe=$(awk -F',' -v u="$usuario" 'NR>1 && $1==u { print; exit }' "$CSV")

            if [ -n "$existe" ]; then
                tmp=$(mktemp)
                awk -F',' -v u="$usuario" 'NR==1 || $1!=u' "$CSV" > "$tmp"
                mv "$tmp" "$CSV"
                echo "El usuario $usuario ha sido borrado"
            else
                echo "El  $usuario no existe, no se puede borrar"
            fi
        fi
        ;;

esac

# =============================================================================
# Ejemplos de uso:
#
# ./ejercicio_examen_bash_2.sh -usuario mario33 -capacidad 30
# ./ejercicio_examen_bash_2.sh -usuario nerea22 -capacidad 30
# ./ejercicio_examen_bash_2.sh -usuario sarah55 -capacidad 115
# ./ejercicio_examen_bash_2.sh -usuario mario33 -capacidad 50
# ./ejercicio_examen_bash_2.sh -usuario ana44
# ./ejercicio_examen_bash_2.sh -help
# ./ejercicio_examen_bash_2.sh -list
# ./ejercicio_examen_bash_2.sh -listuser mario33
# ./ejercicio_examen_bash_2.sh -delete mario33
# ./ejercicio_examen_bash_2.sh -delete usuarioInexistente
# ./ejercicio_examen_bash_2.sh -list
