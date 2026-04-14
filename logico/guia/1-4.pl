% 1- (★) Identificar la base de conocimientos y sus partes (hechos y reglas de inferencia) y las consultas.

% Bases de Conocimiento:
% % Hechos
vehiculo(auto).
vehiculo(bicicleta).
vehiculo(moto).

tieneMotor(auto).
tieneMotor(moto).

% % Reglas de Inferencia
vehiculoConMotor(X) :- vehiculo(X), tieneMotor(X).

% Consultas
?- vehiculoConMotor(auto).

% 2- (★) Clasificar los siguientes términos en variables, números, átomos o términos compuestos. Explicar brevemente cada uno.
/*

    X.: Variable que todafia no fue ligada, despues de ligarse no puede ser modificada
    juan.: Atomo, constante
    Persona. Variable
    persona(juan). Termino Compuesto. Hecho que dice que afirma que juan es persona.
    20. Numero
    pedro. atomo, constante

*/

% 3- (★) Sea la siguiente base de conocimiento:

cursa(emiliano, paradigmas).
cursa(camila, algo2).
cursa(ramiro, tda).
cursa(micaela, paradigmas).

dicta(martin, algo2).
dicta(martin, tda).
dicta(mati, paradigmas).
dicta(fede, paradigmas).
dicta(nacho, paradigmas).

profesor(X,Y) :- dicta(X, Z), cursa(Y, Z).

% % ¿Cómo responde Prolog a las siguientes consultas?

/*
    ?- cursa(emiliano, algo2).       -> false.
    ?- cursa(emiliano, paradigmas).  -> true.
    ?- cursa(emiliano, algo3).       -> false.
    ?- dicta(mati, paradigmas).      -> true.
    ?- dicta(fede, X).               -> X = paradigmas.
    ?- dicta(X, paradigmas).         -> X = mati; X = fede; X = nacho.
    ?- profesor(martin, emiliano).   -> false.
    ?- profesor(nacho, X).           -> X = emiliano; X = micaela.
*/

% 4- (★★) Partiendo de la relación progenitor(a, b) que representa que a es padre o madre de b, y la siguiente base de conocimiento:

progenitor(a,b).
progenitor(a,c).
progenitor(b,d).
progenitor(b,e).
progenitor(c,f).

/*
Definir los siguientes predicados:

    hermano(X, Y) que se cumple si X e Y son hermanos
    primo(X, Y) que se cumple si X e Y son primos
    nieto(X, Y) que se cumple si X es nieto de Y
    descendiente(X, Y) que se cumple si X es descendiente de Y

Realizar las consultas correspondientes para determinar:

    Todos los hermanos
    Todos los primos de e
    Todos los nietos de a
    Todos los descendientes de b

*/

hermano(X, Y):- progenitor(P, X), progenitor(P, Y), X\=Y.
primo(X, Y):- progenitor(P1, X), progenitor(P2, Y), hermano(P1, P2).
nieto(X, Y):- progenitor(P, X), progenitor(Y, P).
descendiente(X, Y):- progenitor(Y, X).
descendiente(X, Y):- progenitor(Y, D), descendiente(X, D).

/*
    ?- hermano(X,Y).
    ?- primo(e, X).
    ?- nieto(X, a).
    ?- descendiente(X, a).
*/

% 5- (★★★) Sean las siguientes palabras en italiano:
% astante , astoria , baratto , cobalto , pistola , statale .
% Se desea aplicarlas en el siguiente crucigrama:
% Escribir una base de datos y una consulta que encuentre una solución al problema.

% hechos (functores)
palabra(astante, s, a, t).
palabra(astoria, s, o, i).
palabra(baratto, a, a, t).
palabra(cobalto, o, a, t).
palabra(pistola, i, t, l).
palabra(statale, t, t, l).

% regla
palabras(H1, H2, H3, V1, V2, V3):-
    palabra(V1, V12, V14, V16),
    palabra(V2, V22, V24, V26),
    palabra(V3, V32, V34, V36),

    palabra(H1, V12, V22, V32),
    palabra(H2, V14, V24, V34),
    palabra(H3, V16, V26, V36),

    permutation(
        [astante, astoria, baratto, cobalto, pistola, statale],
        [H1, H2, H3, V1, V2, V3]
    )
.

%% consulta:
%% ?- palabras(H1, H2, H3, V1, V2, V3)

% Hay dos perros: Blue y Mandioca
% Hay 2 casas y 2 juguetes diferentes
% Identificar la casa y jueguete de cada perro
% Usando los siguientes datos
% El perro que vive en Aranguren tiene como juguete un hueso.
% El juguete soga es de Mandioca.
% Mandioca vive en Aranguren o Mendez de Andes.

% % hechos (functores)

% % reglas
perros(Blue, Mandioca):-
    Blue = perro(blue, JugueteBlue, CasaBlue),
    Mandioca = perro(mandioca, JugueteMandioca, CasaMandioca),
    permutation(
        [soga, hueso],
        [JugueteBlue, JugueteMandioca]
    ),
    permutation(
        [aranguren, mendes],
        [CasaBlue, CasaMandioca]
    ),
    PerroHueso = perro(_, hueso, aranguren),
    PerroSoga = perro(mandioca, soga, _),
    permutation([Blue, Mandioca], [PerroHueso, PerroSoga])
.

% consulta
% ?- perros(Blue, Mandioca)



