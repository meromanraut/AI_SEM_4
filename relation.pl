% ----- Facts -----
male(roman).
male(sumit).

female(sudha).
female(anita).
female(laxmi).

parent(roman, sumit).     % Roman is father of Sumit
parent(sudha, sumit).     % Sudha is mother of Sumit
parent(roman, anita).     % Roman is father of Anita
parent(sudha, anita).     % Sudha is mother of Anita
parent(sumit, laxmi).     % Sumit is father of Laxmi

% ----- Rules -----
father(X,Y) :- parent(X,Y), male(X).
mother(X,Y) :- parent(X,Y), female(X).

sibling(X,Y) :- parent(Z,X), parent(Z,Y), X \= Y.

grandparent(X,Y) :- parent(X,Z), parent(Z,Y).

