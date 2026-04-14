% 1- (★) Definir la relación cons(X,L1,L2) que verifique si L2 es la lista obtenida añadiéndole X a L1 como primer elemento.

cons(X, L, [X|L]).

% 2- Un palíndromo es una palabra que se lee igual en los dos sentidos, por ejemplo “oso”. Definir la relación palíndromo(L) que se verifique si la lista L es un palíndromo.


% 3- (★) Definir la relación todos_iguales(L) que se verifique si todos los elementos de la lista L son iguales entre sí.
todos_iguales([]).
todos_iguales([_]).
todos_iguales([H,Y|T]):- H is Y, todos_iguales([Y|T]).