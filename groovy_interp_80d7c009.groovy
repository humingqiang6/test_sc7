// Ejemplo de cadenas interpoladas en Groovy

def nombre = "Mundo"
def saludo = "Hola, ${nombre}!"
println(saludo)

def num1 = 10
def num2 = 20
def resultado = "La suma de ${num1} y ${num2} es ${num1 + num2}"
println(resultado)

def persona = [nombre: "Ana", edad: 25]
def info = "Nombre: ${persona.nombre}, Edad: ${persona.edad}"
println(info)
