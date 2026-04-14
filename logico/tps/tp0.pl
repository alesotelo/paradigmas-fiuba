/*
Hay 4 amigos fanáticos de los juegos de mesa: Ana, Bruno, Carla y Diego.
Cada uno tiene un juego favorito distinto y obtuvo un puntaje distinto en un torneo.
El objetivo es determinar qué juego prefiere cada uno y qué puntaje obtuvo, a partir de las siguientes pistas:

    Los juegos son: ajedrez, go, catan y carcassonne.
    Los puntajes posibles son: 10, 20, 30 y 40.
    El juego favorito de Bruno es el catan o el ajedrez.
    La persona que juega a ajedrez obtuvo menos puntos que Carla.
    Diego obtuvo exactamente 10 puntos más que quien juega a carcassonne.
    La persona que juega a catan obtuvo exactamente 20 puntos menos que Carla.
    Ana obtuvo más puntos que Bruno.

El sistema debe responder la pregunta ?-jugadores(A, B, C, D).
Cada elemento devuelto tiene que tener la estructura jugador(Nombre, Juego, Puntaje).
*/

jugadores(A, B, C, D):-
    A = jugador(ana, JuegoA, PuntajeA),
    B = jugador(bruno, JuegoB, PuntajeB),
    C = jugador(carla, JuegoC, PuntajeC),
    D = jugador(diego, JuegoD, PuntajeD),

    JugadorAjedrez = jugador(_, ajedrez, PuntajeAjedrez),
    JugadorGo = jugador(_, go, _),
    JugadorCatan = jugador(_, catan, PuntajeCatan),
    JugadorCarcassonne = jugador(_, carcassonne, PuntajeCarcassonne),

    permutation(
        [JuegoA, JuegoB, JuegoC, JuegoD],
        [ajedrez, go, catan, carcassonne]
    ),
    permutation(
        [PuntajeA, PuntajeB, PuntajeC, PuntajeD],
        [10, 20, 30, 40]
    ),
    permutation(
        [JuegoB, _],
        [catan, ajedrez]
    ),
    permutation(
        [A, B, C, D],
        [JugadorAjedrez, JugadorCarcassonne, JugadorCatan, JugadorGo]
    ),

    PuntajeAjedrez < PuntajeC,
    PuntajeD is PuntajeCarcassonne + 10,
    PuntajeC is PuntajeCatan + 20,
    PuntajeA > PuntajeB
.

% consulta
% ?- jugadores(A, B, C, D)