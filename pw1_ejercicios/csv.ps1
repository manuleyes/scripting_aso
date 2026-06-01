# csv.ps1
# Gestión de usuarios en un archivo CSV (usuarios.csv).
# Permite crear usuarios con contraseña aleatoria, borrarlos,
# mostrar datos de demostración y pedir ayuda.
#
# Usos:
#   .\csv.ps1 -usuario usuario1 -grupo GA       → crea usuario en grupo GA
#   .\csv.ps1 -delete usuario1                  → borra el usuario
#   .\csv.ps1 -demo                             → muestra comandos de ejemplo
#   .\csv.ps1 -help                             → muestra ayuda

param (
    [string]$usuario,           # Nombre del nuevo usuario a crear
    [string]$grupo  = "GA",     # Grupo asignado (valor por defecto: GA)
    [string]$delete,            # Nombre del usuario a eliminar
    [switch]$demo,              # Muestra comandos de ejemplo
    [switch]$help               # Muestra ayuda
)

$archivoCSV = "usuarios.csv"

# ─── Ayuda ──────────────────────────────────────────────────────────────────
function mostrar_ayuda {
    Write-Host "csv.ps1 -usuario [nombre] -grupo [grupo]" -ForegroundColor Gray
    Write-Host "csv.ps1 -delete [nombre]"                 -ForegroundColor Gray
    Write-Host "csv.ps1 -demo"                            -ForegroundColor Gray
}

# ─── Datos de demostración ───────────────────────────────────────────────────
function data_demo {
    Write-Host ".\csv.ps1 -usuario usuario1 -grupo GA" -ForegroundColor Gray
    Write-Host ".\csv.ps1 -usuario usuario2 -grupo GA" -ForegroundColor Gray
    Write-Host ".\csv.ps1 -usuario usuario3 -grupo GB" -ForegroundColor Gray
    Write-Host ".\csv.ps1 -usuario usuario4 -grupo GB" -ForegroundColor Gray
}

# ─── Generador de contraseña aleatoria de 8 caracteres ──────────────────────
function GenerarPassword {

    # Conjunto de caracteres válidos para la contraseña.
    $chars  = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#~$%&"
    $salida = ""

    for ($i = 0; $i -lt 8; $i++) {
        # Elegimos un índice aleatorio dentro del rango de la cadena.
        $r = Get-Random -Minimum 0 -Maximum $chars.Length
        # $chars[$r] accede al carácter en la posición $r.
        $salida += $chars[$r]
    }

    return $salida
}

# ─── Crear usuario ───────────────────────────────────────────────────────────
function crear_usuario {

    # Si el CSV no existe, lo creamos con la cabecera de columnas.
    if (!(Test-Path $archivoCSV)) {
        Write-Host "Se crea el archivo $archivoCSV" -ForegroundColor Green
        Write-Output "usuario,grupo,password" > $archivoCSV
    }

    # Cargamos el CSV para comprobar si el usuario ya existe.
    $usuariosExistentes = Import-Csv -Path $archivoCSV

    if ($usuariosExistentes | Where-Object { $_.usuario -eq $usuario }) {
        # Usuario duplicado: avisamos pero no creamos otro.
        Write-Host "El usuario $usuario ya existe." -ForegroundColor Green
    } else {
        # Usuario nuevo: generamos contraseña y añadimos la fila al CSV.
        $password = GenerarPassword
        Write-Output "$usuario,$grupo,$password" >> $archivoCSV
        Write-Host "El usuario $usuario ha sido creado con la password $password en el grupo $grupo." -ForegroundColor Green
        Get-Content $archivoCSV   # Mostramos el CSV actualizado
    }
}

# ─── Borrar usuario ──────────────────────────────────────────────────────────
function borrar_usuario {

    $usuariosExistentes = Import-Csv -Path $archivoCSV

    if ($usuariosExistentes | Where-Object { $_.usuario -eq $delete }) {

        # Filtramos el array excluyendo el usuario a borrar.
        # Where-Object -ne devuelve todos los usuarios EXCEPTO el indicado.
        $usuariosActualizados = $usuariosExistentes | Where-Object { $_.usuario -ne $delete }

        # Export-Csv reescribe el archivo completo con los usuarios restantes.
        # -NoTypeInformation elimina la línea #TYPE que añade PowerShell por defecto.
        # -UseQuotes Never evita que los valores queden entre comillas en el CSV.
        $usuariosActualizados | Export-Csv -Path $archivoCSV -NoTypeInformation -UseQuotes Never

        Write-Output "El usuario $delete ha sido eliminado del archivo."
    } else {
        Write-Output "El usuario $delete no existe, no se puede eliminar."
    }
}

# ─── Despachador principal ───────────────────────────────────────────────────
if ($help)   { mostrar_ayuda  }
if ($demo)   { data_demo      }
if ($usuario){ crear_usuario  }
if ($delete) { borrar_usuario }
