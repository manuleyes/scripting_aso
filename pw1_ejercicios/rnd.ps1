# rnd.ps1
# Juego de adivinanza: el ordenador genera un número entre 1 y 20
# y el usuario debe adivinarlo. Se cuenta el número de intentos.
#
# Usa bucle do-while: ejecuta el cuerpo AL MENOS UNA VEZ antes de comprobar.

# Get-Random -Minimum 1 -Maximum 21 genera un entero entre 1 y 20.
# (El máximo es EXCLUIDO, por eso ponemos 21 para incluir el 20.)
$NumeroAleatorio = Get-Random -Minimum 1 -Maximum 21

# Inicializamos el contador de intentos a 0.
$contador = 0

Write-Output "He generado un número entre 1 y 20. ¡Intenta adivinarlo!"

# do-while: el bloque se ejecuta siempre al menos una vez.
# La condición se evalúa AL FINAL de cada iteración.
do {
    # [int] convierte la cadena leída con Read-Host a entero para poder comparar.
    [int]$respuesta = Read-Host "Introduce tu suposición"
    $contador++   # Contamos este intento

    # Pistas para orientar al jugador.
    if ($respuesta -lt $NumeroAleatorio) {
        Write-Output "El número es mayor que $respuesta. Intenta de nuevo."
    }

    if ($respuesta -gt $NumeroAleatorio) {
        Write-Output "El número es menor que $respuesta. Intenta de nuevo."
    }

    if ($respuesta -eq $NumeroAleatorio) {
        Write-Output "¡Felicidades! Has adivinado el número."
        Write-Output "Número de intentos: $contador"
    }

# El bucle continúa mientras la respuesta NO sea igual al número aleatorio.
} while ($respuesta -ne $NumeroAleatorio)
