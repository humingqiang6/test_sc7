package Math_Operations is
   -- Базовые арифметические операции
   function Add (A, B : Integer) return Integer;
   function Subtract (A, B : Integer) return Integer;
   function Multiply (A, B : Integer) return Integer;
   function Divide (A, B : Integer) return Float;

   -- Операции с плавающей точкой
   function Power (Base, Exponent : Float) return Float;
   function Square Root (X : Float) return Float;
   function Absolute (X : Float) return Float;

   -- Теория чисел
   function GCD (A, B : Integer) return Integer;
   function LCM (A, B : Integer) return Integer;
   function Factorial (N : Integer) return Integer;

   -- Логарифмы и экспоненты
   function Log (X : Float) return Float;
   function Exp (X : Float) return Float;

   -- Тригонометрия
   function Sin (X : Float) return Float;
   function Cos (X : Float) return Float;
   function Tan (X : Float) return Float;
   function ArcTan (X : Float) return Float;

   -- Константы
   Pi : constant Float := 3.14159265358979323846;
   E  : constant Float := 2.71828182845904523536;

end Math_Operations;
