byCar(auckland,hamilton).
byCar(hamilton,raglan).
byCar(valmont,saarbruecken).
byCar(valmont,metz).

byTrain(metz,frankfurt).
byTrain(saarbruecken,frankfurt).
byTrain(metz,paris).
byTrain(saarbruecken,paris).

byPlane(frankfurt,bangkok).
byPlane(frankfurt,singapore).
byPlane(paris,losAngeles).
byPlane(bangkok,auckland).
byPlane(singapore,auckland).
byPlane(losAngeles,auckland).

% Escribir un predicado travel que permita averiguar si es posible o no viajar de una ciudad a otra, ya sea en uno o más tramos.

% Main predicate: start with empty visited list
travel(X,Y) :- travel(X,Y,[]).

% Direct connections
travel(X,Y,Visited) :- byCar(X,Y), \+ member(X,Visited), \+ member(Y,Visited).
travel(X,Y,Visited) :- byTrain(X,Y), \+ member(X,Visited), \+ member(Y,Visited).
travel(X,Y,Visited) :- byPlane(X,Y), \+ member(X,Visited), \+ member(Y,Visited).

% Recursive step: travel via Z, adding X to visited
travel(X,Y,Visited) :- byCar(X,Z), \+ member(X,Visited), travel(Z,Y,[X|Visited]).
travel(X,Y,Visited) :- byTrain(X,Z), \+ member(X,Visited), travel(Z,Y,[X|Visited]).
travel(X,Y,Visited) :- byPlane(X,Z), \+ member(X,Visited), travel(Z,Y,[X|Visited]).

% Helper: member check (simple implementation without disjunction)
member(H,[H|_]).
member(H,[_|T]) :- member(H,T).