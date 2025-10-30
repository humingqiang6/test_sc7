(* Tail-recursive factorial function *)
let factorial n =
  let rec factorial_aux acc i =
    if i <= 1 then acc
    else factorial_aux (acc * i) (i - 1)
  in
  factorial_aux 1 n

(* Example usage *)
let () =
  print_int (factorial 5);  (* This will print 120 *)
  print_newline ()