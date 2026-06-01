# usuarios.ps1
# Menú interactivo para gestionar usuarios locales del sistema.
# Opciones: listar, crear, eliminar y renombrar usuarios.
#
# Uso: .\usuarios.ps1

# ─── Funciones ────────────────────────────────────────────────────────────────

function Listar-Usuarios {
    Write-Output "Usuarios en el sistema:"
    # Get-LocalUser devuelve todos los usuarios locales.
    # ForEach-Object itera sobre cada objeto y muestra solo su propiedad Name.
    Get-LocalUser | ForEach-Object { Write-Output $_.Name }
}

function Crear-Usuario {
    $nombreUsuario = Read-Host "Ingrese el nombre del nuevo usuario"

    # -AsSecureString oculta la contraseña mientras se escribe (muestra *).
    # Read-Host con -AsSecureString devuelve un objeto SecureString directamente,
    # listo para pasarlo a New-LocalUser sin conversión adicional.
    $password = Read-Host "Ingrese la contraseña del nuevo usuario" -AsSecureString

    # Comprobamos si el usuario ya existe antes de crearlo.
    # -ErrorAction SilentlyContinue evita que se muestre un error si no existe.
    if (Get-LocalUser -Name $nombreUsuario -ErrorAction SilentlyContinue) {
        Write-Output "El usuario $nombreUsuario ya existe."
    } else {
        New-LocalUser -Name $nombreUsuario -Password $password -FullName $nombreUsuario
        Write-Output "El usuario $nombreUsuario ha sido creado."
    }
}

function Eliminar-Usuario {
    $nombreUsuario = Read-Host "Ingrese el nombre del usuario a eliminar"

    if (Get-LocalUser -Name $nombreUsuario -ErrorAction SilentlyContinue) {
        Remove-LocalUser -Name $nombreUsuario
        Write-Output "El usuario $nombreUsuario ha sido eliminado."
    } else {
        Write-Output "El usuario $nombreUsuario no existe."
    }
}

function Modificar-Usuario {
    $nombreUsuario = Read-Host "Ingrese el nombre del usuario a renombrar"
    $nuevoNombre   = Read-Host "Ingrese el nuevo nombre"

    if (Get-LocalUser -Name $nombreUsuario -ErrorAction SilentlyContinue) {
        # Rename-LocalUser cambia únicamente el nombre de cuenta del usuario.
        Rename-LocalUser -Name $nombreUsuario -NewName $nuevoNombre
        Write-Output "El usuario $nombreUsuario ha sido renombrado a $nuevoNombre."
    } else {
        Write-Output "El usuario $nombreUsuario no existe."
    }
}

# ─── Menú principal (do-until) ────────────────────────────────────────────────
# do-until ejecuta el bloque al menos una vez y repite HASTA que la condición sea true.
# Es el equivalente a do-while con la condición negada.
do {
    Write-Host "`nMenú de Usuarios:"
    Write-Host "1. Listar usuarios"
    Write-Host "2. Crear usuario"
    Write-Host "3. Eliminar usuario"
    Write-Host "4. Modificar (renombrar) usuario"
    Write-Host "5. Salir"
    $opcion = Read-Host "Seleccione opción"

    switch ($opcion) {
        1 { Listar-Usuarios  }
        2 { Crear-Usuario    }
        3 { Eliminar-Usuario }
        4 { Modificar-Usuario }
        5 { Write-Host "Saliendo..." }
        Default { Write-Host "Opción incorrecta. Intente de nuevo." }
    }

} until ($opcion -eq 5)   # Sigue mostrando el menú hasta que el usuario elija 5
