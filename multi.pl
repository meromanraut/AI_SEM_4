% Multiplication table up to 10
table(_, 11) :- !.   % stop when counter reaches 11

table(N, I) :-
    R is N * I,
    write(N), write(' x '), write(I), write(' = '), write(R), nl,
    I1 is I + 1,
    table(N, I1).

% Main rule
multiplication_table(N) :-
    table(N, 1).

