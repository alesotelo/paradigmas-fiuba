% 1- Definir la relacion potencia(Base, Exp, Resultado) que se verifique si el Resultado es igual a Base elevado al Exp.

potencia(Base, Exp, Resultado):- Resultado =:= Base^Exp.

% 2- Dado el siguiente problema, escribir una base de conocimientos y al menos una regla en Prolog que permita resolver el problema planteado:
% En el mundo existen multiples formas de viajar de un punto a otro. A partir de conocer los viajes posibles entre diferentes puntos y su costo se quiere poder responder si se puede viajar de un punto V1 an otro punto V2 disponiendo de X dinero. El viaje entre los nodos pedidos puede ser directo o indirecto, recorriendo varios puntos entre V1 y V2. Los viajes conocidos tienen la siguiente pinta: Se conoce que el viaje para ir de Buenos Aires a Rosario tiene un costo de 100.

viaje(buenos_aires, rosario, 100).
viaje(rosario, tucuman, 120).
viaje(tucuman, buenos_aires, 120).
viaje(salta, santa_fe, 200).

viajar(Desde, Hasta, Presupuesto):-
    viaje(Desde, Hasta, Costo),
    Presupuesto >= Costo.

viajar(Desde, Hasta, Presupuesto):-
    viaje(Desde, Escala, CostoIntermedio),
    Presupuesto >= CostoIntermedio,
    Resto is Presupuesto - CostoIntermedio,
    viajar(Escala, Hasta, Resto).


/*
3-
Un hincha puede comprar entradas para un partido de una determinada fecha de campeonato, si cumple alguna​ ​de las siguientes 2 condiciones:​
  ​-​ ​Es socio de alguno de los 2 clubes que disputan el partido​
 ​ -​ ​Fue a ver al menos 1 partido en alguna de las 2 fechas anteriores (sin importar a qué equipos fue a ver,​ ​pueden ser 2 entre equipos cualesquiera).​

​Dada la siguiente base de conocimientos:​
    s​ocio(hernan, atlanta). // socio(hincha, club)​
    socio(juan, ferro).​
​
    asistio(hernan, atlanta, almagro, 6). // asistio(hincha, club1, club2, nrofecha)​
    asistio(juan, ferro, brown, 5).​
    ​asistio(juan, chacarita, chicago, 8).​

Se pide escribir​​ una regla​​ PuedeComprar(X, C1, C2,​​F) ​​que responda si un hincha​​X​​está en condiciones​ ​de comprar una entrada para el partido entre C1 y C2 por la fecha F.​

*/

socio(a, z).
socio(b, x).

asistio(a, z, x, 4).
asistio(b, y, x, 3).

esSocioDeAlguno(X, C1, _):-
    socio(X, C1).
esSocioDeAlguno(X, _, C2):-
    socio(X, C2).

fueAnteriores(_, F):-
    F =< 1.
fueAnteriores(_, F):-
    F =< 2.

fueAnteriores(X, F):-
    Anterior is F - 1,
    asistio(X, _, _, Anterior).
fueAnteriores(X, F):-
    Anterior is F - 2,
    asistio(X, _, _, Anterior).

puedeComprar(X, C1, C2, _):-
    esSocioDeAlguno(X, C1, C2).
puedeComprar(X, _, _, F):-
    fueAnteriores(X, F).

/*
4- Se dispone del siguiente dominio:
    - los musicos tocan instrumentos.
    - Los musicos graban canciones.
    - Las canciones forman parte de un disco.

    Considerando que no hay relacion directa entre los instrumentos y las canciones, ni entre los musicos y un disco:
    - Escribir una base de conocimiento y una regla `hayInstrumento(instrumento, disco)` que responde si un instrumento se utilizo en la grabacion de alguna de las canciones de un cierto disco.

*/

toca(mollo, guitarra).
toca(miles, trompeta).

graba(miles, so_what).
graba(mollo, mantecoso).

esta_en(so_what, kind_of_blue).
esta_en(mantecoso, amapola).


hayInstrumento(Instrumento, Disco):-
    esta_en(Cancion, Disco),
    graba(Musico, Cancion),
    toca(Musico, Instrumento).


% 5- Definir en prolog la relación longitud(L,N) que se verifica si N es la longitud de la lista L.

longitud([], 0).
longitud([_|T], N):-
    longitud(T, N1),
    N is N1 + 1.

% pertenece(Elem, Lista)
pertenece(X, [X|_]).
pertenece(X, [_|T]):-
    pertenece(X, T).

% concatenar(L1, L2, L3)
concatenar([], L, L).
concatenar([H|T], L2, [H|R]):-
    concatenar(T, L2, R).


/*
6- Se dispone de una base de conocimientos con el siguiente formato:
padre(juan, ana).
padre(ana, pedro).
padre(pedro, lucia).
padre(lucia, carla).

Donde padre(X, Y) indica que “Y es progenitor (padre o madre) de X”. La base de conocimiento presentada es únicamente a modo de ejemplo; se requiere proponer una base de conocimientos más completa.

Definir en Prolog el predicado ancestroConLimite(Y, X, N) que se cumple si Y es ancestro de X (padre, abuelo, etc.) y hay a lo sumo N personas en el medio entre Y y X. Por ejemplo:

    Con N = 0, solo sería verdadero si Y es padre de X.
    Con N = 1, sería verdadero si Y es padre o abuelo de X.

*/

padre(juan, ana).
padre(ana, pedro).
padre(pedro, lucia).
padre(lucia, carla).
padre(pepe, luis).

ancestroConLimite(Y, X, N):-
    padre(Y, X).

ancestroConLimite(Y, X, N):-
    N > 0,
    N1 is N - 1,
    padre(Y, Z),
    ancestroConLimite(Z, X, N1).