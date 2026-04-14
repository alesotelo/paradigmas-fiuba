% Ejercicios sobre operadores aritmeticos


% Ejercicios aritmetica

% 1- Definir la relación máximo(X,Y,Z) que verifique si Z es el máximo de X e Y.

maximo(X, Y, Z):- Z >= X, Z >= Y.


% 3- (★★★) La sucesión de Fibonacci es 0,1,1,2,3,5,8,13,21,. . . en la que cada término, salvo los dos primeros, es la suma de los dos anteriores. Definir la relación fibonacci(N,X) que se verifique si X es el N–ésimo término de la sucesión de Fibonacci.

fibonacci(1,1).
fibonacci(0,0).

fibonacci(X, N):-
    N > 1,

    N1 is N - 1,
    N2 is N - 2,
    fibonacci(X1, N1),
    fibonacci(X2, N2),
    X is X1 + X2.