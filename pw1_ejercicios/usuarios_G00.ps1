# usuarios_G00.ps1
# Crea, lista o borra usuarios locales aleatorios distribuidos en los grupos A, B y C.
# Los nombres de usuario tienen el formato uXNN donde X es el grupo y NN dos dígitos.
#
# Usos:
#   .\usuarios_G00.ps1 -crear 5            → crea 5 usuarios aleatorios
#   .\usuarios_G00.ps1 -listar             → lista los miembros de A, B y C
#   .\usuarios_G00.ps1 -borrar             → elimina todos los usuarios de A, B y C
#   .\usuarios_G00.ps1 -help               → muestra esta ayuda

param (
    [switch] $help,
    [switch] $listar,
    [switch] $borrar,
    [string] $Password = "@lumn0",   # Contraseña por defecto para usuarios creados
    [int]    $crear                  # Número de usuarios a crear
)

# ─── Ayuda ──────────────────────────────────────────────────────────────────
function Show-Help {
    Write-Host "-help               Mostrar esta ayuda."                                          -ForegroundColor Gray
    Write-Host "-crear <N>          Crear N usuarios aleatorios en los grupos A, B o C."          -ForegroundColor Gray
    Write-Host "-borrar             Borrar todos los usuarios de los grupos A, B y C."            -ForegroundColor Gray
    Write-Host "-listar             Mostrar los usuarios de los grupos A, B y C."                 -ForegroundColor Gray
}

# ─── Crear usuarios ──────────────────────────────────────────────────────────
function Crear_Usuarios {

    for ($i = 0; $i -lt $crear; $i++) {

        # Elegimos un grupo al azar entre A, B y C.
        $Grupo = "A", "B", "C" | Get-Random

        # Nombre de usuario: "u" + grupo + dos dígitos aleatorios (0-8).
        $nuevo_usuario = "u" + $Grupo + (Get-Random -Minimum 0 -Maximum 9) + (Get-Random -Minimum 0 -Maximum 9)

        # Convertimos la contraseña a SecureString, requerido por New-LocalUser.
        $cadena_secure_string = $Password | ConvertTo-SecureString -AsPlainText -Force

        # Comprobamos si el nombre ya existe antes de intentar crearlo.
        if (Get-LocalUser -Name $nuevo_usuario -ErrorAction SilentlyContinue) {
            Write-Host "El usuario $nuevo_usuario ya existe." -ForegroundColor Red
        } else {
            New-LocalUser -Name $nuevo_usuario -Password $cadena_secure_string -FullName $nuevo_usuario
            Add-LocalGroupMember -Group $Grupo -Member $nuevo_usuario
            Write-Host "Creado $nuevo_usuario y añadido al grupo $Grupo." -ForegroundColor Green
        }
    }
}

# ─── Listar usuarios de los grupos A, B, C ───────────────────────────────────
function Listar_Usuarios {

    $Grupos = @("A", "B", "C")

    for ($i = 0; $i -lt $Grupos.Length; $i++) {

        if (Get-LocalGroup -Name $Grupos[$i] -ErrorAction SilentlyContinue) {
            Write-Host "Miembros del grupo $($Grupos[$i]):" -ForegroundColor Green

            # ForEach-Object recorre cada miembro devuelto por Get-LocalGroupMember.
            # -split '\\' divide el nombre completo (DOMINIO\usuario) por la barra.
            # [-1] toma el último elemento del array → solo el nombre de usuario.
            Get-LocalGroupMember -Group $Grupos[$i] | ForEach-Object {
                Write-Host ($_.Name -split '\\')[-1]
            }
        } else {
            Write-Host "El grupo $($Grupos[$i]) no existe." -ForegroundColor Red
        }
    }
}

# ─── Borrar usuarios de los grupos A, B, C ───────────────────────────────────
function Borrar_Usuarios {

    $Grupos = @("A", "B", "C")

    for ($i = 0; $i -lt $Grupos.Length; $i++) {

        if (Get-LocalGroup -Name $Grupos[$i] -ErrorAction SilentlyContinue) {

            $miembros_grupo = Get-LocalGroupMember -Group $Grupos[$i]
            Write-Host "Borrando miembros del grupo $($Grupos[$i]):" -ForegroundColor Green

            foreach ($nombreUsuario in $miembros_grupo) {
                # Extraemos solo el nombre de usuario (sin el dominio/equipo).
                $nombre = ($nombreUsuario -split '\\')[-1]
                Remove-LocalUser -Name $nombre
                Write-Host "Eliminado: $nombre" -ForegroundColor Green
            }

        } else {
            Write-Host "El grupo $($Grupos[$i]) no existe." -ForegroundColor Red
        }
    }
}

# ─── Despachador principal ───────────────────────────────────────────────────
if ($help)           { Show-Help       }
if ($crear -gt 0)    { Crear_Usuarios  }
if ($listar)         { Listar_Usuarios }
if ($borrar)         { Borrar_Usuarios }
