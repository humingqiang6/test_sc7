(* Definición de un tipo algebraico en OCaml para representar formas geométricas *)
type forma =
  | Circulo of float  (* radio *)
  | Rectangulo of float * float  (* ancho y alto *)
  | Triangulo of float * float * float  (* tres lados *)
  | Cuadrado of float  (* lado *)