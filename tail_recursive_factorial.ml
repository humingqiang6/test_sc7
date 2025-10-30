(* Função recursiva de cauda para calcular o fatorial *)
let factorial n =
  let rec factorial_acc n acc =
    if n <= 1 then
      acc
    else
      factorial_acc (n - 1) (n * acc)
  in
  factorial_acc n 1

(* Exemplo de uso *)
let () =
  print_int (factorial 5);  (* Imprime 120 *)
  print_newline ()