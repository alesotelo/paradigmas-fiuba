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