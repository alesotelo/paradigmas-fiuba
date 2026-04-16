% 1- (★) Definir la relación cons(X,L1,L2) que verifique si L2 es la lista obtenida añadiéndole X a L1 como primer elemento.
cons(X, L, [X|L]).

% 2- Un palíndromo es una palabra que se lee igual en los dos sentidos, por ejemplo “oso”. Definir la relación palíndromo(L) que se verifique si la lista L es un palíndromo.

ultimo(X, [X]).
ultimo(X, [_|T]) :- ultimo(X, T).

sacar_ultimo([_], []).
sacar_ultimo([H|T], [H|R]):-
    sacar_ultimo(T, R).

palindromo([]).
palindromo([_]).
palindromo([H|T]):-
    ultimo(H, T),
    sacar_ultimo(T, M),
    palindromo(M).


% 3- (★) Definir la relación todos_iguales(L) que se verifique si todos los elementos de la lista L son iguales entre sí.

todos_iguales([]).
todos_iguales([_]).
todos_iguales([H,Y|T]):- H = Y, todos_iguales([Y|T]).

% 4- (★★) Definir la relación max_lista(L,X) que se verifique si X es el máximo de la lista de números L.

pertenece(X, [X|_]).
pertenece(X, [_|T]):-
    pertenece(X, T).

no_menor_a_lista([], _).
no_menor_a_lista([H|T], X):-
    X >=H,
    no_menor_a_lista(T, X).

max_lista([X], X).
max_lista(L, X):-
    pertenece(X, L),
    no_menor_a_lista(L, X).

% 5- (★★★) Definir la relación elemento_en(K,L,X) que se verifique si X es el K–ésimo elemento de la lista L (se empieza a numerar en 1).
% (3, [1, 2, 3, 4, 5], 3)

elemento_en(1, [X|_], X).
elemento_en(K, [_|T], X):-
    K1 is K - 1,
    elemento_en(K1, T, X).

