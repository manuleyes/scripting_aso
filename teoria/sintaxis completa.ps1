
# =============================================================================
#              GUIA COMPLETA DE SCRIPTING EN POWERSHELL
#              Desde cero: sintaxis, estructuras y ejercicios
# =============================================================================

# Para ejecutar una sección, selecciónala y pulsa F8.
# Para ejecutar el script completo, pulsa F5.

# =============================================================================
# 1. COMENTARIOS
# =============================================================================

# Comentario de una sola línea (con #)

<#
   Comentario
   de múltiples
   líneas (bloque)
#>


# =============================================================================
# 2. VARIABLES
# =============================================================================
# Las variables en PowerShell siempre empiezan con $
# No es necesario declarar el tipo (tipado dinámico)
# Pero se puede forzar un tipo colocándolo entre corchetes

$nombre     = "Ana"                # String
$edad       = 25                   # Int
$precio     = 9.99                 # Double
$activo     = $true                # Boolean ($true / $false)
$vacio      = $null                # Null

# Tipos explícitos
[int]    $entero   = 42
[string] $texto    = "Hola"
[double] $decimal  = 3.14
[bool]   $bandera  = $false

# Ver el tipo de una variable
$nombre.GetType()           # Devuelve System.String
$edad.GetType().Name        # Devuelve "Int32"

# Mostrar variables por pantalla
Write-Host "Nombre: $nombre"                    # Interpolación directa
Write-Host "Edad: $($edad + 1)"                 # Expresión dentro de cadena
Write-Host ('Precio: ' + $precio)               # Concatenación con +
Write-Output $activo                            # Escribe al pipeline

# Constantes (usando New-Variable con -Option Constant)
New-Variable -Name PI -Value 3.14159 -Option Constant


# =============================================================================
# 3. OPERADORES
# =============================================================================

# --- Aritméticos ---
$a = 10; $b = 3
$a + $b     # 13  Suma
$a - $b     # 7   Resta
$a * $b     # 30  Multiplicación
$a / $b     # 3.33 División
$a % $b     # 1   Módulo (resto)
[Math]::Pow($a, $b)     # 1000  Potencia

# --- Comparación ---
# En PowerShell los operadores de comparación son palabras clave
$a -eq $b   # Equal            (igual)
$a -ne $b   # Not Equal        (distinto)
$a -gt $b   # Greater Than     (mayor)
$a -ge $b   # Greater or Equal (mayor o igual)
$a -lt $b   # Less Than        (menor)
$a -le $b   # Less or Equal    (menor o igual)

# Cadenas: comparaciones no distinguen may/min por defecto
"hola" -eq "HOLA"    # $true
"hola" -ceq "HOLA"   # $false  (case-sensitive con 'c' delante)

# --- Lógicos ---
$true -and $false   # AND
$true -or  $false   # OR
-not $true          # NOT   (también se puede usar !)
$true -xor $false   # XOR

# --- Cadenas ---
"Hola" + " Mundo"           # Concatenar
"Ha" * 3                    # "HaHaHa"
"PowerShell" -like "*Shell" # Coincidencia con comodín (* y ?)
"PowerShell" -match "^Power" # Regex  → $true
"abc" -replace "b","X"      # "aXc"
"a,b,c" -split ","          # Array: @("a","b","c")
@("a","b","c") -join "-"    # "a-b-c"

# --- Rango ---
1..5        # @(1, 2, 3, 4, 5)
'a'..'e'    # @('a','b','c','d','e')

# --- Asignación compuesta ---
$x = 10
$x += 5     # $x = 15
$x -= 3     # $x = 12
$x *= 2     # $x = 24
$x /= 4     # $x = 6
$x++        # $x = 7
$x--        # $x = 6


# =============================================================================
# 4. STRINGS - MÉTODOS ÚTILES
# =============================================================================

$s = "  Hola, PowerShell!  "

$s.ToUpper()                    # "  HOLA, POWERSHELL!  "
$s.ToLower()                    # "  hola, powershell!  "
$s.Trim()                       # "Hola, PowerShell!"   (quita espacios extremos)
$s.TrimStart()                  # Quita espacios al inicio
$s.TrimEnd()                    # Quita espacios al final
$s.Length                       # Longitud (con espacios)
$s.Replace("PowerShell","PS")   # "  Hola, PS!  "
$s.Contains("Hola")             # $true
$s.StartsWith("  Hola")         # $true
$s.EndsWith("!  ")              # $true
$s.IndexOf("P")                 # Posición del primer 'P'
$s.Substring(7, 10)             # Subcadena desde pos 7, longitud 10
$s.Split(",")                   # Array separando por coma

# Cadenas multilínea (here-string)
$multilinea = @"
Línea 1
Línea 2
Línea 3
"@

Write-Host $multilinea


# =============================================================================
# 5. ENTRADA DEL USUARIO
# =============================================================================

# Read-Host lee una línea del usuario (siempre devuelve String)
$inputNombre = Read-Host "Escribe tu nombre"
Write-Host "Hola, $inputNombre!"

# Convertir la entrada a número
$inputEdad = [int](Read-Host "Escribe tu edad")
Write-Host "El año que viene tendrás $($inputEdad + 1) años"

# Leer una contraseña (queda oculta)
# $pass = Read-Host "Contraseña" -AsSecureString


# =============================================================================
# 6. IF / ELSEIF / ELSE
# =============================================================================

$nota = 72

if ($nota -ge 90) {
    Write-Host "Sobresaliente"
}
elseif ($nota -ge 70) {
    Write-Host "Notable"
}
elseif ($nota -ge 50) {
    Write-Host "Aprobado"
}
else {
    Write-Host "Suspenso"
}

# --- Operador ternario (PowerShell 7+) ---
$resultado = ($nota -ge 50) ? "Aprobado" : "Suspenso"
Write-Host $resultado

# --- Operador de fusión nula (PowerShell 7+) ---
$valor = $null
$definitivo = $valor ?? "Valor por defecto"
Write-Host $definitivo


# =============================================================================
# 7. SWITCH (CASE)
# =============================================================================
# Switch evalúa una variable contra múltiples condiciones
# Por defecto NO distingue mayúsculas/minúsculas

$dia = "lunes"

switch ($dia) {
    "lunes"     { Write-Host "Inicio de semana" }
    "martes"    { Write-Host "Segundo día" }
    "miércoles" { Write-Host "Mitad de semana" }
    "jueves"    { Write-Host "Casi viernes" }
    "viernes"   { Write-Host "¡Por fin viernes!" }
    "sábado"    { Write-Host "Fin de semana" }
    "domingo"   { Write-Host "Último día" }
    default     { Write-Host "Día no reconocido" }
}

# Switch con números
$opcion = 2
switch ($opcion) {
    1 { Write-Host "Opción 1 seleccionada" }
    2 { Write-Host "Opción 2 seleccionada" }
    3 { Write-Host "Opción 3 seleccionada" }
    default { Write-Host "Opción inválida" }
}

# Switch con condiciones (usar cuando no es una comparación simple)
$numero = 42
switch ($numero) {
    { $_ -lt 0 }           { Write-Host "Negativo" }
    { $_ -eq 0 }           { Write-Host "Cero" }
    { $_ -gt 0 -and $_ -le 100 } { Write-Host "Entre 1 y 100" }
    default                { Write-Host "Mayor que 100" }
}

# Switch con -Wildcard (comodines) o -Regex
switch -Wildcard ("PowerShell") {
    "Power*" { Write-Host "Empieza por Power" }
    "*Shell" { Write-Host "Termina en Shell" }
}
# Nota: ambos bloques se ejecutan si los dos coinciden


# =============================================================================
# 8. BUCLE WHILE
# =============================================================================
# Se ejecuta MIENTRAS la condición sea verdadera

$contador = 1
while ($contador -le 5) {
    Write-Host "While - iteración: $contador"
    $contador++
}


# =============================================================================
# 9. BUCLE DO WHILE  (y DO UNTIL)
# =============================================================================
# DO WHILE: ejecuta al menos una vez, luego comprueba la condición
# DO UNTIL: ejecuta hasta que la condición sea verdadera

$i = 1
do {
    Write-Host "Do-While - iteración: $i"
    $i++
} while ($i -le 5)

# Do-Until
$j = 1
do {
    Write-Host "Do-Until - iteración: $j"
    $j++
} until ($j -gt 5)   # se detiene cuando $j > 5


# =============================================================================
# 10. BUCLE FOR
# =============================================================================

for ($k = 0; $k -lt 5; $k++) {
    Write-Host "For - índice: $k"
}

# Recorrer al revés
for ($k = 5; $k -ge 1; $k--) {
    Write-Host "Contando atrás: $k"
}


# =============================================================================
# 11. BUCLE FOREACH
# =============================================================================
# Recorre cada elemento de una colección

$frutas = @("manzana", "pera", "naranja", "uva")

foreach ($fruta in $frutas) {
    Write-Host "Fruta: $fruta"
}

# Foreach con rango
foreach ($n in 1..10) {
    Write-Host "Número: $n"
}

# ForEach-Object (en pipeline) — alias %
1..5 | ForEach-Object { Write-Host "Pipeline: $_" }

# Where-Object (filtrar en pipeline) — alias ?
$numeros = 1..20
$pares = $numeros | Where-Object { $_ % 2 -eq 0 }
Write-Host "Pares: $pares"


# =============================================================================
# 12. BREAK, CONTINUE Y RETURN EN BUCLES
# =============================================================================

# break  → sale del bucle inmediatamente
for ($m = 0; $m -lt 10; $m++) {
    if ($m -eq 5) { break }
    Write-Host "Break demo: $m"
}

# continue → salta a la siguiente iteración
for ($m = 0; $m -lt 10; $m++) {
    if ($m % 2 -eq 0) { continue }   # salta los pares
    Write-Host "Continue demo (impares): $m"
}


# =============================================================================
# 13. ARRAYS
# =============================================================================

# Crear arrays
$vacio2  = @()                              # Array vacío
$colores = @("rojo", "verde", "azul")       # Array de strings
$mixto   = @(1, "dos", $true, 3.14)        # Array mixto
$rango   = 1..10                            # Array del 1 al 10

# Acceso por índice (base 0)
$colores[0]         # "rojo"
$colores[-1]        # "azul" (último)
$colores[0..1]      # @("rojo","verde") (slice)

# Propiedades y métodos
$colores.Count      # 3
$colores.Length     # 3
$colores -contains "verde"   # $true

# Agregar elementos (crea un nuevo array)
$colores += "amarillo"

# Eliminar → filtrar
$colores = $colores | Where-Object { $_ -ne "verde" }

# Ordenar
$nums = @(5,1,3,2,4)
$nums | Sort-Object                 # Ascendente
$nums | Sort-Object -Descending     # Descendente

# Iterar
foreach ($c in $colores) { Write-Host $c }

# Arrays de tipo fijo (más eficientes)
[int[]] $enteros = 1..5


# =============================================================================
# 14. HASHTABLES (DICCIONARIOS)
# =============================================================================

# Crear
$persona = @{
    Nombre = "Carlos"
    Edad   = 30
    Ciudad = "Madrid"
}

# Acceso
$persona["Nombre"]      # "Carlos"
$persona.Edad           # 30

# Añadir / modificar
$persona["Profesion"] = "Ingeniero"
$persona.Edad = 31

# Eliminar
$persona.Remove("Ciudad")

# Recorrer
foreach ($clave in $persona.Keys) {
    Write-Host "$clave : $($persona[$clave])"
}

# Comprobar existencia
$persona.ContainsKey("Nombre")    # $true
$persona.ContainsValue("Carlos")  # $true

# Hashtable ordenada (mantiene el orden de inserción)
$ordenada = [ordered]@{
    uno = 1
    dos = 2
    tres = 3
}


# =============================================================================
# 15. FUNCIONES
# =============================================================================

# Sintaxis básica
function Saludar {
    Write-Host "¡Hola desde una función!"
}
Saludar    # Llamada a la función

# Función con parámetros
function Sumar {
    param(
        [int]$a,
        [int]$b
    )
    return $a + $b
}
$resultado2 = Sumar -a 5 -b 3
Write-Host "5 + 3 = $resultado2"

# Función con parámetros predeterminados
function Potencia {
    param(
        [double]$base,
        [int]$exponente = 2    # Valor por defecto
    )
    return [Math]::Pow($base, $exponente)
}
Potencia -base 4            # 16  (exponente = 2 por defecto)
Potencia -base 2 -exponente 8   # 256

# Función con parámetro obligatorio
function Dividir {
    param(
        [Parameter(Mandatory=$true)]
        [double]$dividendo,
        [Parameter(Mandatory=$true)]
        [double]$divisor
    )
    if ($divisor -eq 0) {
        Write-Error "División por cero"
        return
    }
    return $dividendo / $divisor
}

# Función que devuelve múltiples valores (como array)
function MinMax {
    param([int[]]$numeros)
    $min = ($numeros | Measure-Object -Minimum).Minimum
    $max = ($numeros | Measure-Object -Maximum).Maximum
    return @($min, $max)
}
$resultado3 = MinMax -numeros @(3, 1, 7, 2, 9, 4)
Write-Host "Min: $($resultado3[0])  Max: $($resultado3[1])"

# Parámetros desde pipeline
function Doblar {
    process {
        $_ * 2
    }
}
1..5 | Doblar   # 2 4 6 8 10

# Alcance de variables (scope)
# Las variables dentro de una función son locales por defecto
# $global: para acceder/modificar variables globales
$global:contadorGlobal = 0
function Incrementar {
    $global:contadorGlobal++
}
Incrementar; Incrementar
Write-Host "Contador global: $global:contadorGlobal"   # 2


# =============================================================================
# 16. MANEJO DE ERRORES (TRY / CATCH / FINALLY)
# =============================================================================

try {
    $num = [int]"no es un número"    # Error de conversión
    Write-Host "Esto no se ejecuta"
}
catch [System.FormatException] {
    Write-Host "Error de formato: $_"
}
catch {
    Write-Host "Error genérico: $($_.Exception.Message)"
}
finally {
    Write-Host "El bloque finally SIEMPRE se ejecuta"
}

# Forzar que un error no terminante se convierta en terminante
$ErrorActionPreference = "Stop"     # Global
# O por comando: Get-Item "noexiste.txt" -ErrorAction Stop


# =============================================================================
# 17. SCRIPTS Y PARAMETROS DE SCRIPT
# =============================================================================

# Al inicio de un script puedes declarar sus parámetros así:
# (Normalmente va al principio del archivo)

<#
param(
    [Parameter(Mandatory=$true)]
    [string]$Nombre,
    [int]$Edad = 18,
    [switch]$Verbose    # Flag booleano, presente = $true
)
Write-Host "Ejecutando como: $Nombre, $Edad años"
#>


# =============================================================================
# 18. TRABAJO CON ARCHIVOS Y RUTAS
# =============================================================================

# Rutas
$ruta = "C:\Temp\archivo.txt"
Split-Path $ruta -Leaf        # "archivo.txt"
Split-Path $ruta -Parent      # "C:\Temp"
[System.IO.Path]::GetExtension($ruta)   # ".txt"

# Leer y escribir archivos
# Set-Content   → Sobrescribe el archivo
# Add-Content   → Agrega al final
# Get-Content   → Lee el archivo (devuelve array de líneas)
# Out-File      → Escribe la salida de un pipeline

Set-Content  -Path ".\prueba.txt" -Value "Línea 1`nLínea 2"
Add-Content  -Path ".\prueba.txt" -Value "Línea 3"
$lineas = Get-Content -Path ".\prueba.txt"
foreach ($linea in $lineas) { Write-Host $linea }

# Comprobar existencia
Test-Path ".\prueba.txt"        # $true o $false

# Eliminar
Remove-Item ".\prueba.txt" -Force


# =============================================================================
# 19. CLASES (PowerShell 5+)
# =============================================================================

class Animal {
    [string]$Nombre
    [string]$Especie
    [int]   $Edad

    # Constructor
    Animal([string]$nombre, [string]$especie, [int]$edad) {
        $this.Nombre  = $nombre
        $this.Especie = $especie
        $this.Edad    = $edad
    }

    # Método
    [string] Describir() {
        return "$($this.Nombre) es un $($this.Especie) de $($this.Edad) años"
    }

    # Método estático
    static [string] Reino() {
        return "Animalia"
    }
}

# Herencia
class Perro : Animal {
    [string]$Raza

    Perro([string]$nombre, [string]$raza, [int]$edad) : base($nombre, "Perro", $edad) {
        $this.Raza = $raza
    }

    [string] Ladrar() {
        return "$($this.Nombre) dice: ¡Guau!"
    }
}

$miPerro = [Perro]::new("Rex", "Pastor Alemán", 3)
Write-Host $miPerro.Describir()
Write-Host $miPerro.Ladrar()
Write-Host ([Animal]::Reino())


# =============================================================================
# 20. EXPRESIONES REGULARES
# =============================================================================

$texto2 = "Mi teléfono es 612-345-678 y el fijo 91 234 56 78"

# Comprobar coincidencia
$texto2 -match "\d{3}-\d{3}-\d{3}"    # $true

# Capturar grupos
if ($texto2 -match "(\d{3})-(\d{3})-(\d{3})") {
    Write-Host "Móvil completo: $($Matches[0])"
    Write-Host "Prefijo: $($Matches[1])"
}

# Obtener todas las coincidencias
$coincidencias = [regex]::Matches($texto2, "\d+")
foreach ($m in $coincidencias) {
    Write-Host "Número encontrado: $($m.Value)"
}


# =============================================================================
#                        ===  EJERCICIOS  ===
# =============================================================================


# ─────────────────────────────────────────────────────────────────────────────
# EJERCICIO 1 — Variables y operadores
# Enunciado: Pide al usuario su nombre y año de nacimiento.
#            Calcula su edad actual (año 2026) y muestra un saludo
#            indicando si es mayor o menor de edad.
# ─────────────────────────────────────────────────────────────────────────────

function Ejercicio1 {
    $nombre = Read-Host "¿Cómo te llamas?"
    [int]$anio = Read-Host "¿En qué año naciste?"
    $edad = 2026 - $anio

    Write-Host "`nHola, $nombre. Tienes $edad años."

    if ($edad -ge 18) {
        Write-Host "Eres MAYOR de edad."
    } else {
        Write-Host "Eres MENOR de edad. Te faltan $($18 - $edad) años."
    }
}
# Ejercicio1   # Descomenta para ejecutar


# ─────────────────────────────────────────────────────────────────────────────
# EJERCICIO 2 — Bucle FOR: tabla de multiplicar
# Enunciado: Pide un número al usuario y muestra su tabla de multiplicar
#            del 1 al 10 con formato alineado.
# ─────────────────────────────────────────────────────────────────────────────

function Ejercicio2 {
    [int]$n = Read-Host "Introduce un número"
    Write-Host "`n--- Tabla del $n ---"
    for ($i = 1; $i -le 10; $i++) {
        $producto = $n * $i
        Write-Host ("{0} x {1,2} = {2,3}" -f $n, $i, $producto)
    }
}
# Ejercicio2


# ─────────────────────────────────────────────────────────────────────────────
# EJERCICIO 3 — WHILE: adivinar número
# Enunciado: El script genera un número aleatorio entre 1 y 100.
#            El usuario intenta adivinarlo. Tras cada intento se indica
#            si el número buscado es mayor o menor. Al acertar, muestra
#            cuántos intentos necesitó.
# ─────────────────────────────────────────────────────────────────────────────

function Ejercicio3 {
    $secreto   = Get-Random -Minimum 1 -Maximum 101
    $intentos  = 0
    $adivinado = $false

    Write-Host "`nHe pensado un número entre 1 y 100. ¡Adivínalo!"

    while (-not $adivinado) {
        [int]$intento = Read-Host "Tu intento"
        $intentos++

        if ($intento -lt $secreto) {
            Write-Host "El número es MAYOR."
        } elseif ($intento -gt $secreto) {
            Write-Host "El número es MENOR."
        } else {
            $adivinado = $true
            Write-Host "¡Correcto! Era $secreto. Lo adivinaste en $intentos intento(s)."
        }
    }
}
# Ejercicio3


# ─────────────────────────────────────────────────────────────────────────────
# EJERCICIO 4 — FOREACH + ARRAY: estadísticas
# Enunciado: Dado el array de notas, calcula y muestra:
#            media, nota máxima, nota mínima y cuántos aprobaron (>= 50).
# ─────────────────────────────────────────────────────────────────────────────

function Ejercicio4 {
    $notas = @(45, 78, 92, 33, 65, 88, 51, 20, 73, 60)

    $suma      = 0
    $max       = $notas[0]
    $min       = $notas[0]
    $aprobados = 0

    foreach ($nota2 in $notas) {
        $suma += $nota2
        if ($nota2 -gt $max) { $max = $nota2 }
        if ($nota2 -lt $min) { $min = $nota2 }
        if ($nota2 -ge 50)   { $aprobados++ }
    }

    $media = $suma / $notas.Count

    Write-Host "`n--- Estadísticas de notas ---"
    Write-Host ("Notas     : {0}" -f ($notas -join ", "))
    Write-Host ("Media     : {0:F2}" -f $media)
    Write-Host "Máxima    : $max"
    Write-Host "Mínima    : $min"
    Write-Host "Aprobados : $aprobados de $($notas.Count)"
}
# Ejercicio4


# ─────────────────────────────────────────────────────────────────────────────
# EJERCICIO 5 — SWITCH: calculadora
# Enunciado: Crea una calculadora simple. Pide dos números y la operación
#            (+, -, *, /) y muestra el resultado usando switch.
# ─────────────────────────────────────────────────────────────────────────────

function Ejercicio5 {
    [double]$n1 = Read-Host "Primer número"
    [double]$n2 = Read-Host "Segundo número"
    $op = Read-Host "Operación (+, -, *, /)"

    $res = switch ($op) {
        "+"     { $n1 + $n2 }
        "-"     { $n1 - $n2 }
        "*"     { $n1 * $n2 }
        "/"     {
                    if ($n2 -eq 0) { "Error: división por cero" }
                    else           { $n1 / $n2 }
                }
        default { "Operación no reconocida" }
    }

    Write-Host "`nResultado: $n1 $op $n2 = $res"
}
# Ejercicio5


# ─────────────────────────────────────────────────────────────────────────────
# EJERCICIO 6 — FUNCIONES RECURSIVAS: factorial y Fibonacci
# Enunciado: Implementa una función recursiva para calcular el factorial
#            de n y otra para el n-ésimo número de Fibonacci.
# ─────────────────────────────────────────────────────────────────────────────

function Factorial {
    param([int]$n)
    if ($n -le 1) { return 1 }
    return $n * (Factorial -n ($n - 1))
}

function Fibonacci {
    param([int]$n)
    if ($n -le 0) { return 0 }
    if ($n -eq 1) { return 1 }
    return (Fibonacci -n ($n - 1)) + (Fibonacci -n ($n - 2))
}

function Ejercicio6 {
    [int]$num = Read-Host "Introduce un número"
    Write-Host "Factorial($num) = $(Factorial -n $num)"
    Write-Host "Fibonacci($num) = $(Fibonacci -n $num)"

    Write-Host "`nSecuencia Fibonacci hasta posición $num :"
    0..$num | ForEach-Object { Write-Host "F($_) = $(Fibonacci -n $_)" }
}
# Ejercicio6


# ─────────────────────────────────────────────────────────────────────────────
# EJERCICIO 7 — HASHTABLE: agenda de contactos
# Enunciado: Implementa un menú con opciones para:
#            1) Añadir contacto  2) Buscar contacto
#            3) Eliminar contacto  4) Listar todos  5) Salir
# ─────────────────────────────────────────────────────────────────────────────

function Ejercicio7 {
    $agenda = @{}

    do {
        Write-Host "`n=== AGENDA ==="
        Write-Host "1. Añadir contacto"
        Write-Host "2. Buscar contacto"
        Write-Host "3. Eliminar contacto"
        Write-Host "4. Listar todos"
        Write-Host "5. Salir"

        $opcion2 = Read-Host "Elige una opción"

        switch ($opcion2) {
            "1" {
                $clave  = Read-Host "Nombre"
                $tlf    = Read-Host "Teléfono"
                $agenda[$clave] = $tlf
                Write-Host "Contacto '$clave' añadido."
            }
            "2" {
                $buscar = Read-Host "Nombre a buscar"
                if ($agenda.ContainsKey($buscar)) {
                    Write-Host "$buscar → $($agenda[$buscar])"
                } else {
                    Write-Host "Contacto no encontrado."
                }
            }
            "3" {
                $borrar = Read-Host "Nombre a eliminar"
                if ($agenda.ContainsKey($borrar)) {
                    $agenda.Remove($borrar)
                    Write-Host "Contacto '$borrar' eliminado."
                } else {
                    Write-Host "No existe ese contacto."
                }
            }
            "4" {
                if ($agenda.Count -eq 0) {
                    Write-Host "La agenda está vacía."
                } else {
                    Write-Host "`n--- Contactos ---"
                    foreach ($c in $agenda.Keys | Sort-Object) {
                        Write-Host "$c : $($agenda[$c])"
                    }
                }
            }
            "5" { Write-Host "¡Hasta luego!" }
            default { Write-Host "Opción inválida." }
        }
    } while ($opcion2 -ne "5")
}
# Ejercicio7


# ─────────────────────────────────────────────────────────────────────────────
# EJERCICIO 8 — CLASES: banco
# Enunciado: Crea una clase CuentaBancaria con:
#            - saldo inicial al crear la cuenta
#            - métodos Depositar, Retirar (con validación) y MostrarSaldo
#            Crea dos cuentas, realiza operaciones y muestra los saldos.
# ─────────────────────────────────────────────────────────────────────────────

class CuentaBancaria {
    [string] $Titular
    hidden [double] $Saldo    # 'hidden' → no aparece por defecto en la salida

    CuentaBancaria([string]$titular, [double]$saldoInicial) {
        $this.Titular = $titular
        $this.Saldo   = $saldoInicial
    }

    [void] Depositar([double]$cantidad) {
        if ($cantidad -le 0) {
            Write-Warning "La cantidad debe ser positiva."
            return
        }
        $this.Saldo += $cantidad
        Write-Host "Depósito de $cantidad€. Nuevo saldo: $($this.Saldo)€"
    }

    [void] Retirar([double]$cantidad) {
        if ($cantidad -le 0) {
            Write-Warning "La cantidad debe ser positiva."
            return
        }
        if ($cantidad -gt $this.Saldo) {
            Write-Warning "Saldo insuficiente."
            return
        }
        $this.Saldo -= $cantidad
        Write-Host "Retirada de $cantidad€. Nuevo saldo: $($this.Saldo)€"
    }

    [void] MostrarSaldo() {
        Write-Host "[$($this.Titular)] Saldo: $($this.Saldo)€"
    }
}

function Ejercicio8 {
    $cuenta1 = [CuentaBancaria]::new("Ana López", 1000)
    $cuenta2 = [CuentaBancaria]::new("Carlos Ruiz", 500)

    $cuenta1.Depositar(250)
    $cuenta1.Retirar(100)
    $cuenta1.Retirar(2000)     # Saldo insuficiente

    $cuenta2.Depositar(300)
    $cuenta2.Retirar(200)

    Write-Host ""
    $cuenta1.MostrarSaldo()
    $cuenta2.MostrarSaldo()
}
# Ejercicio8


# ─────────────────────────────────────────────────────────────────────────────
# EJERCICIO 9 — ARCHIVOS: registro de log
# Enunciado: Escribe una función que añada entradas con fecha/hora a un
#            archivo de log, luego lee y muestra las últimas 5 entradas.
# ─────────────────────────────────────────────────────────────────────────────

function Registrar {
    param(
        [string]$Mensaje,
        [string]$Archivo = ".\registro.log"
    )
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $linea     = "[$timestamp] $Mensaje"
    Add-Content -Path $Archivo -Value $linea
    Write-Host "LOG: $linea"
}

function Ejercicio9 {
    $logFile = ".\registro.log"
    if (Test-Path $logFile) { Remove-Item $logFile }

    Registrar "Script iniciado"          -Archivo $logFile
    Registrar "Conectando a la base de datos" -Archivo $logFile
    Registrar "Consulta ejecutada OK"    -Archivo $logFile
    Registrar "Procesando 100 registros" -Archivo $logFile
    Registrar "Script finalizado"        -Archivo $logFile

    Write-Host "`n--- Últimas entradas del log ---"
    Get-Content $logFile | Select-Object -Last 5 | ForEach-Object {
        Write-Host $_
    }

    # Limpiar
    Remove-Item $logFile
}
# Ejercicio9


# ─────────────────────────────────────────────────────────────────────────────
# EJERCICIO 10 — PIPELINE y TRY/CATCH: procesamiento de datos
# Enunciado: Dado un array con valores mixtos (números y texto), filtra
#            solo los que se pueden convertir a número, eleva al cuadrado
#            cada uno y muestra los resultados. Usa try/catch para los
#            valores que no sean convertibles.
# ─────────────────────────────────────────────────────────────────────────────

function Ejercicio10 {
    $datos = @("4", "error", "7", "abc", "3", "x", "10", "5")

    Write-Host "`n--- Procesamiento de datos ---"

    $resultados = foreach ($dato in $datos) {
        try {
            $num = [double]$dato
            [PSCustomObject]@{
                Original  = $dato
                Cuadrado  = $num * $num
                Estado    = "OK"
            }
        }
        catch {
            [PSCustomObject]@{
                Original  = $dato
                Cuadrado  = $null
                Estado    = "Error de conversión"
            }
        }
    }

    $resultados | Format-Table -AutoSize

    $validos = $resultados | Where-Object { $_.Estado -eq "OK" }
    Write-Host "Procesados correctamente: $($validos.Count) de $($datos.Count)"
}
# Ejercicio10


# =============================================================================
# PARA EJECUTAR TODOS LOS EJERCICIOS:
# Descomenta las llamadas a funciones de arriba, o llama directamente:
# =============================================================================

# Ejercicio1
# Ejercicio2
# Ejercicio3
# Ejercicio4
# Ejercicio5
# Ejercicio6
# Ejercicio7
# Ejercicio8
# Ejercicio9
# Ejercicio10
