namespace java com.example.calculator
namespace py calculator

// Definição de exceção
exception InvalidOperation {
  1: i32 what,
  2: string why
}

// Definição do serviço
service Calculator {
  // Método para somar dois números
  i32 add(1: i32 num1, 2: i32 num2),
  
  // Método para subtrair dois números
  i32 subtract(1: i32 num1, 2: i32 num2),
  
  // Método para multiplicar dois números
  i32 multiply(1: i32 num1, 2: i32 num2),
  
  // Método para dividir dois números
  i32 divide(1: i32 num1, 2: i32 num2) throws (1: InvalidOperation ouch),
  
  // Método para obter um valor booleano baseado em uma condição
  bool isEven(1: i32 number),
  
  // Método para obter uma string de saudação
  string greet(1: string name)
}