# analisis.ps1
# Analiza el archivo tiradas.csv generado por dados.ps1 y muestra
# la frecuencia (en %) de cada posible suma de dos dados (2..12).
#
# Prerequisito: ejecutar primero dados.ps1 para generar tiradas.csv

# Import-Csv lee el CSV y devuelve un array de objetos con propiedades
# igual a los nombres de columna: dado1, dado2, suma.
$A     = Import-Csv -Path tiradas.csv
$total = $A.Count   # Número total de filas (tiradas)

Write-Output "Leemos $total tiradas del archivo tiradas.csv"

# Inicializamos un contador por cada posible valor de suma (2 a 12).
# Con dos dados de 6 caras el mínimo es 1+1=2 y el máximo 6+6=12.
$s2=0; $s3=0; $s4=0; $s5=0; $s6=0; $s7=0
$s8=0; $s9=0; $s10=0; $s11=0; $s12=0

# Recorremos la columna "Suma" de cada fila del CSV e incrementamos
# el contador correspondiente al valor de esa suma.
foreach ($i in $A.Suma) {
    if ($i -eq 2)  { $s2++  }
    if ($i -eq 3)  { $s3++  }
    if ($i -eq 4)  { $s4++  }
    if ($i -eq 5)  { $s5++  }
    if ($i -eq 6)  { $s6++  }
    if ($i -eq 7)  { $s7++  }
    if ($i -eq 8)  { $s8++  }
    if ($i -eq 9)  { $s9++  }
    if ($i -eq 10) { $s10++ }
    if ($i -eq 11) { $s11++ }
    if ($i -eq 12) { $s12++ }
}

# Construimos la cadena de salida.
# [math]::Round(valor, decimales) redondea a los decimales indicados.
# La fórmula (contador / total) * 100 da el porcentaje.
# += concatena la cadena con la siguiente línea.
$salida  = "2 ($([math]::Round(($s2  / $total) * 100, 0))%), "
$salida += "3 ($([math]::Round(($s3  / $total) * 100, 0))%), "
$salida += "4 ($([math]::Round(($s4  / $total) * 100, 0))%), "
$salida += "5 ($([math]::Round(($s5  / $total) * 100, 0))%), "
$salida += "6 ($([math]::Round(($s6  / $total) * 100, 0))%), "
$salida += "7 ($([math]::Round(($s7  / $total) * 100, 0))%), "
$salida += "8 ($([math]::Round(($s8  / $total) * 100, 0))%), "
$salida += "9 ($([math]::Round(($s9  / $total) * 100, 0))%), "
$salida += "10 ($([math]::Round(($s10 / $total) * 100, 0))%), "
$salida += "11 ($([math]::Round(($s11 / $total) * 100, 0))%), "
$salida += "12 ($([math]::Round(($s12 / $total) * 100, 0))%)"

Write-Output $salida
