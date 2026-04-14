% Probando diferencias entre =, =:=, is

evaluar(X) :-
    X = 5 + 7,
    X =:= 12.

a(X) :-
    X =:= 5 + 7,
    X = 12.

e(Y) :-
    Y = 3.

b(Z) :-
    Z = 4 + 3,
    Z =:= 4.

c(S) :-
    S = 2,
    12 =:= 10 + 2.

d(_,_) :-
    13 + 2 =:= 15.

% Permutaciones

/*
?- permutation([1,2,3], [A, B, C]).
*/