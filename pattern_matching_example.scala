object ScalaPatternMatching {

  // Función que usa pattern matching para clasificar números
  def classifyNumber(n: Int): String = n match {
    case 0 => "Cero"
    case x if x > 0 && x <= 10 => "Pequeño positivo"
    case x if x > 10 => "Grande"
    case x if x < 0 => s"Negativo: $x"
  }

  // Función que usa pattern matching con tipos
  def processValue(value: Any): String = value match {
    case i: Int => s"Es un entero: $i"
    case d: Double => s"Es un decimal: $d"
    case s: String => s"Es una cadena: $s"
    case b: Boolean => s"Es un booleano: $b"
    case _ => "Tipo desconocido"
  }

  // Función principal
  def main(args: Array[String]): Unit = {
    println("=== Clasificación de números ===")
    println(classifyNumber(0))
    println(classifyNumber(5))
    println(classifyNumber(15))
    println(classifyNumber(-3))

    println("\n=== Procesamiento de valores diversos ===")
    println(processValue(42))
    println(processValue(3.14))
    println(processValue("Hola"))
    println(processValue(true))
  }
}

ScalaPatternMatching.main(Array())