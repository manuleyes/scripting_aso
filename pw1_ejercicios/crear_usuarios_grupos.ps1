# crear_usuarios_grupos.ps1
# Crea grupos GPWS01..GPWS09 y dentro de cada uno los usuarios
# tunombre_gpwsXX_01..tunombre_gpwsXX_09. Añade cada usuario al grupo
# correspondiente y también al grupo "Usuarios" para que tenga
# acceso al entorno gráfico.
#
# Uso: .\crear_usuarios_grupos.ps1

$nombre_base = "tunombre_gpws"   # Prefijo común a todos los usuarios
$contraseña  = "alumno"          # Contraseña inicial (cambiar si hay restricciones)

# ─── Bucle exterior: grupos GPWS01..GPWS09 ───────────────────────────────────
for ($i = 1; $i -le 9; $i++) {

    # {0:D2} formatea $i como entero con mínimo 2 dígitos (01, 02 ... 09).
    $nombre_grupo = "GPWS{0:D2}" -f $i

    # Where-Object filtra la lista de grupos buscando el nombre exacto.
    $grupo_existe = Get-LocalGroup | Where-Object { $_.Name -eq $nombre_grupo }

    if ($grupo_existe) {
        Write-Output "El grupo $nombre_grupo existe, no se crea"
    } else {
        New-LocalGroup -Name $nombre_grupo -Description "Grupo $nombre_grupo creado automáticamente"
        Write-Output "El grupo $nombre_grupo no existe, se crea"
    }

    # ─── Bucle interior: usuarios XX_01..XX_09 dentro de cada grupo ──────────
    for ($j = 1; $j -le 9; $j++) {

        # Nombre de usuario: tunombre_gpwsXX_YY  (XX = grupo, YY = usuario)
        $nombre_usuario = "{0}{1:D2}_{2:D2}" -f $nombre_base, $i, $j

        # Comprobamos si el usuario ya existe antes de intentar crearlo.
        $usuario_existe = Get-LocalUser | Where-Object { $_.Name -eq $nombre_usuario }

        if ($usuario_existe) {
            Write-Output "El usuario $nombre_usuario existe, no se crea"
        } else {
            # ConvertTo-SecureString convierte la contraseña en texto plano
            # a SecureString, requerido por New-LocalUser.
            New-LocalUser -Name $nombre_usuario `
                          -Password (ConvertTo-SecureString $contraseña -AsPlainText -Force) `
                          -FullName $nombre_usuario
            Write-Output "El usuario $nombre_usuario con grupo $nombre_grupo no existe, se crea"
        }

        # ── Membresía en el grupo específico ─────────────────────────────────
        $miembro_del_grupo = Get-LocalGroupMember -Group $nombre_grupo |
                             Where-Object { ($_.Name -split '\\')[-1] -eq $nombre_usuario }

        if ($miembro_del_grupo) {
            Write-Output "El usuario $nombre_usuario ya está en $nombre_grupo, no se hace nada"
        } else {
            Add-LocalGroupMember -Group $nombre_grupo -Member $nombre_usuario
            Write-Output "El usuario $nombre_usuario no está en $nombre_grupo, se hace miembro"
        }

        # ── Membresía en "Usuarios" (acceso a entorno gráfico) ────────────────
        $miembro_de_usuarios = Get-LocalGroupMember -Group "Usuarios" |
                               Where-Object { ($_.Name -split '\\')[-1] -eq $nombre_usuario }

        if ($miembro_de_usuarios) {
            Write-Output "El usuario $nombre_usuario ya está en Usuarios, no se hace nada"
        } else {
            Add-LocalGroupMember -Group "Usuarios" -Member $nombre_usuario
            Write-Output "El usuario $nombre_usuario no está en Usuarios, se hace miembro"
        }
    }
}
