import std/strutils
import std/random
import std/os

# Función para generar un nombre de archivo aleatorio
proc generateRandomFileName(): string =
  result = ""
  for i in 0..7:
    result.add(chr(rand(25) + ord('a')))

# Función para formatear el nombre completo
proc formatFullName(firstName, lastName: string): string =
  result = firstName.capitalizeAscii() & " " & lastName.capitalizeAscii()

# Nombre completo de ejemplo
let firstName = "juan"
let lastName = "pérez"
let fullName = formatFullName(firstName, lastName)

# Generar nombre de archivo aleatorio
let randomFileName = generateRandomFileName() & ".txt"

# Guardar el nombre formateado en el archivo
writeFile(randomFileName, fullName)

echo "Nombre completo formateado: ", fullName
echo "Guardado en archivo: ", randomFileName