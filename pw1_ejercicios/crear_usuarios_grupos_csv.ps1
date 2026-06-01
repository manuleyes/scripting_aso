# crear_usuarios_grupos_csv.ps1
# Lee un archivo users.csv y crea los grupos, usuarios y membresías descritos en él.
# El CSV debe tener las columnas: usuario, grupo, password, EntGraf
#   EntGraf = "Y" → el usuario necesita acceso al entorno gráfico (grupo Usuarios)
#
# Uso: .\crear_usuarios_grupos_csv.ps1
#      (el archivo users.csv debe estar en el mismo directorio)

# Import-Csv devuelve un array de objetos, uno por fila.
# Cada objeto tiene una propiedad por columna del CSV.
$users = Import-Csv -Path "users.csv"

foreach ($user in $users) {

    # Extraemos los campos de cada fila del CSV.
    $nombre_usuario  = $user.usuario
    $nombre_grupo    = $user.grupo
    $password        = $user.password
    $entorno_grafico = $user.EntGraf   # "Y" o cualquier otro valor

    # ── Crear el grupo si no existe ──────────────────────────────────────────
    if (-Not (Get-LocalGroup -Name $nombre_grupo -ErrorAction SilentlyContinue)) {
        Write-Output "El grupo $nombre_grupo no existe, se crea"
        New-LocalGroup -Name $nombre_grupo
    } else {
        Write-Output "El grupo $nombre_grupo existe, no se crea"
    }

    # ── Crear o verificar el usuario ─────────────────────────────────────────
    $usuarioExiste = Get-LocalUser -Name $nombre_usuario -ErrorAction SilentlyContinue

    if ($usuarioExiste) {
        Write-Output "El usuario $nombre_usuario existe, no se crea"

        # Aunque el usuario exista, puede no estar en su grupo todavía.
        $miembroDelGrupo = Get-LocalGroupMember -Group $nombre_grupo |
                           Where-Object { ($_.Name -split '\\')[-1] -eq $nombre_usuario }

        if ($miembroDelGrupo) {
            Write-Output "El usuario $nombre_usuario ya está en $nombre_grupo, no se hace nada"
        } else {
            Write-Output "El usuario $nombre_usuario no está en $nombre_grupo, se hace miembro"
            Add-LocalGroupMember -Group $nombre_grupo -Member $nombre_usuario
        }

    } else {
        # Creamos el usuario con la contraseña del CSV.
        # -PasswordNeverExpires y -UserMayNotChangePassword son opcionales pero
        # útiles en entornos de laboratorio para no tener que cambiar la contraseña.
        Write-Output "El usuario $nombre_usuario con grupo $nombre_grupo no existe, se crea"
        New-LocalUser -Name $nombre_usuario `
                      -Password (ConvertTo-SecureString $password -AsPlainText -Force) `
                      -PasswordNeverExpires `
                      -UserMayNotChangePassword

        Add-LocalGroupMember -Group $nombre_grupo -Member $nombre_usuario

        # Registramos en un archivo .dat que el usuario fue creado.
        # Out-File -Append añade la línea sin borrar el contenido anterior.
        "El usuario $nombre_usuario con $password en $nombre_grupo se ha creado" |
            Out-File -FilePath "lista_usuarios_creados.dat" -Append
    }

    # ── Acceso al entorno gráfico (grupo Usuarios) ────────────────────────────
    if ($entorno_grafico -eq "Y") {

        $miembroUsuarios = Get-LocalGroupMember -Group "Usuarios" |
                           Where-Object { ($_.Name -split '\\')[-1] -eq $nombre_usuario }

        if ($miembroUsuarios) {
            Write-Output "El usuario $nombre_usuario ya está en Usuarios, tiene acceso al entorno gráfico"
        } else {
            Write-Output "El usuario $nombre_usuario no está en Usuarios, se añade para acceso gráfico"
            Add-LocalGroupMember -Group "Usuarios" -Member $nombre_usuario
        }

    } else {
        Write-Output "El usuario $nombre_usuario no requiere acceso al entorno gráfico"
    }
}
