/* 1 */
habla(ale,ruso).
habla(juan,ingles).
habla(maria,ruso).
habla(maria,ingles).

seComunicaCon(X,Y):-habla(X,L),habla(Y,L),X\=Y.

/* Hechos */
female(shelley).
female(mary).
father(bill, jake).
father(bill, shelley).
father(b, c).
male(bill).
male(jake).
mother(mary, jake).
mother(mary, shelley).
mother(shelley, claire).
mother(a, c).

/* Reglas */
man(X) :- male(X).
woman(X) :- female(Y).

parent(X, Y) :- mother(X, Y).
parent(X, Y) :- father(X, Y).

grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

/* Aritmetica */

velocidad(mati, 10).
velocidad(fede, 5).
velocidad(nacho, 5).

tiempo(mati, 30).
tiempo(fede, 40).
tiempo(nacho, 50).

distancia(X, Y) :- velocidad(X, V), tiempo(X, T), Y is V*T.

/* Listas */
contiene(X,[X|_]).
contiene(X,[_|T]) :- contiene(X,T).
