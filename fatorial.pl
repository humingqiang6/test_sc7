% Regra recursiva para cálculo de fatorial em Prolog

% Caso base: 0! = 1
fat(0, 1).

% Caso recursivo: n! = n * (n-1)!
fat(N, Resultado) :-
    N > 0,
    N1 is N - 1,
    fat(N1, Resultado1),
    Resultado is N * Resultado1.
