% ----- Facts: direct connections -----
link(0,1).
link(0,3).
link(1,2).
link(1,4).
link(2,5).
link(4,5).
link(3,4).

% ----- Rules: path definition -----
% Base case: a node has a path to itself
path(X,X).

% Direct path
path(X,Y) :- link(X,Y).

% Recursive path
path(X,Y) :-
    link(X,Z),
    path(Z,Y).

