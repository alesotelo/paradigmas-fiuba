/* (★★★★) Hay 4 estudiantes: Carrie, Erna, Ora y Tracy. Todos ellos estudian una carrera de grado y están becados (todos tienen becas distintas y estudian distintas carreras). El objetivo es identificar cual es la beca que recibe cada estudiante y cual es la carrera de grado que estudia a partir de las siguientes pistas:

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