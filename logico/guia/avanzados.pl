/*1- (★★★) Dada la siguiente base de conocimientos:

    supervisa(ana,bruno).
    supervisa(bruno,carla).
    supervisa(bruno,dario).
    supervisa(dario,elena).
    supervisa(carla,franco).

Definir una regla esJefe(X,Y) que devuelva verdadero si X supervisa directa o indirectamente a Y.
Mostrar el árbol DFS de ejecución de la pregunta esJefe(ana,franco).

*/
supervisa(ana,bruno).
supervisa(bruno,carla).
supervisa(bruno,dario).
supervisa(dario,elena).
supervisa(carla,franco).

esJefe(X, Y):-
    supervisa(X, Y).
esJefe(X, Y):-
    supervisa(X, Z),
    esJefe(Z, Y).

/*
2 (★★★) Se tiene el siguiente mapa compuesto por 5 regiones (A, B, C, D y E). Se desea identificar si es posible colorear el mapa usando solo 4 colores, de forma tal que ninguna región sea adyacente a otra región con el mismo color.
*/

% adyacentes(A, B).
% adyacentes(A, D).
% adyacentes(A, E).
% adyacentes(B, A).
% adyacentes(B, C).
% adyacentes(B, D).
% adyacentes(B, E).
% adyacentes(C, B).
% adyacentes(C, D).
% adyacentes(C, E).
% adyacentes(D, A).
% adyacentes(D, B).
% adyacentes(D, C).
% adyacentes(D, E).
% adyacentes(E, A).
% adyacentes(E, B).
% adyacentes(E, C).
% adyacentes(E, D).

% color(rojo).
% color(verde).
% color(azul).
% color(amarillo).

% posibleColorear(Colores):-
%     Colores = [a-CA, b-CB, c-CC, d-CD, e-CE],
%     color(CA),
%     color(CB),
%     color(CC),
%     color(CD),
%     color(CE),

/* 3- (★★★★) Hay 4 estudiantes: Carrie, Erna, Ora y Tracy. Todos ellos estudian una carrera de grado y están becados (todos tienen becas distintas y estudian distintas carreras). El objetivo es identificar cual es la beca que recibe cada estudiante y cual es la carrera de grado que estudia a partir de las siguientes pistas:

Las becas disponibles son: 25000, 30000, 35000 and 40000 USD.
Las carreras disponibles son: Astronomía, Inglés, Filosofía y Física.
El estudiante que estudia Astronomía tiene una beca menor que la de Ora.
Ora estudia Ingles o Filosofía
El estudiante que estudia Física, tiene una beca 5000 USD mayor que la beca de Carrie.
Erna tiene una beca 10000 USD mayor que la beca de Carrie.
Tracy tiene una beca mayor que la que tiene el que estudia Ingles.

*/

alumnos(Carrie, Erna, Ora, Tracy):-
    Carrie = alumno(carrie, BecaC, CarreC),
    Erna = alumno(erna, BecaE, CarreE),
    Ora = alumno(ora, BecaO, CarreO),
    Tracy = alumno(tracy, BecaT, CarreT),

    AlumFisica = alumno(_, BecaFisica, fisica),
    AlumAstro = alumno(_, BecaAstro, astronomia),
    AlumIngles = alumno(_, BecaIngles, ingles),
    AlumFilosofia = alumno(_, _, filosofia),

    permutation(
        [BecaC, BecaE, BecaO, BecaT],
        [25000, 30000, 35000, 40000]
    ),
    permutation(
        [CarreC, CarreE, CarreO, CarreT],
        [astronomia, ingles, filosofia, fisica]
    ),
    permutation(
        [Carrie, Erna, Ora, Tracy],
        [AlumFilosofia, AlumIngles, AlumFisica, AlumAstro]
    ),
    permutation([CarreO, _], [ingles, filosofia]),

    BecaE is BecaC + 10000,
    BecaAstro < BecaO,
    BecaFisica is BecaC + 5000,
    BecaT > BecaIngles
.

% Consulta
% ?- alumnos(Carrie, Erna, Ora, Tracy)

/*
4- Se dispone de los siguientes conocimientos:

    X viaja en subte (hay solo uno).
    X viaja en el colectivo de la línea N.

Se pide proponer una base de conocimientos y una regla viaja_acompañado(X, Y) que sea verdadera si y solo si X e Y comparten medio de transporte (ambos viajan en subte o toman un mismo colectivo).
*/

subte(juan).
subte(ana).
colectivo(betty, 2).
colectivo(ana, 2).
colectivo(juan, 3).

viaja_acompanado(X, Y):-
    X \= Y,
    subte(X),
    subte(Y).
viaja_acompanado(X, Y):-
    X \= Y,
    colectivo(X, N),
    colectivo(Y, N).


/*
5- Se dispone de una base de conocimientos con el siguiente formato:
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