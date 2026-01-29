package body Math_Operations is

   -- Базовые арифметические операции
   function Add (A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;

   function Subtract (A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;

   function Multiply (A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;

   function Divide (A, B : Integer) return Float is
   begin
      return Float(A) / Float(B);
   end Divide;

   -- Операции с плавающей точкой
   function Power (Base, Exponent : Float) return Float is
   begin
      return Base ** Exponent;
   end Power;

   function Square Root (X : Float) return Float is
   begin
      return Sqrt (X);
   end Square Root;

   function Absolute (X : Float) return Float is
   begin
      return abs X;
   end Absolute;

   -- Теория чисел
   function GCD (A, B : Integer) return Integer is
      function GCD_Impl (X, Y : Integer) return Integer is
      begin
         if Y = 0 then
            return X;
         else
            return GCD_Impl (Y, X mod Y);
         end if;
      end GCD_Impl;
   begin
      return GCD_Impl (abs A, abs B);
   end GCD;

   function LCM (A, B : Integer) return Integer is
   begin
      return (A * B) / GCD (A, B);
   end LCM;

   function Factorial (N : Integer) return Integer is
   begin
      if N <= 1 then
         return 1;
      else
         return N * Factorial (N - 1);
      end if;
   end Factorial;

   -- Логарифмы и экспоненты
   function Log (X : Float) return Float is
   begin
      return Log (X);
   end Log;

   function Exp (X : Float) return Float is
   begin
      return Exp (X);
   end Exp;

   -- Тригонометрия
   function Sin (X : Float) return Float is
   begin
      return Sin (X);
   end Sin;

   function Cos (X : Float) return Float is
   begin
      return Cos (X);
   end Cos;

   function Tan (X : Float) return Float is
   begin
      return Tan (X);
   end Tan;

   function ArcTan (X : Float) return Float is
   begin
      return Arctan (X);
   end ArcTan;

end Math_Operations;
