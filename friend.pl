% ----- Facts -----
friend(roman, sumit).
friend(sumit, anita).
friend(anita, laxmi).
friend(laxmi, sudha).

% ----- Rules -----
% Friendship is symmetric
are_friends(X,Y) :- friend(X,Y).
are_friends(X,Y) :- friend(Y,X).

% Friends of friends (not direct friends, avoid X=Y)
friend_of_friend(X,Y) :-
    are_friends(X,Z),
    are_friends(Z,Y),
    X \= Y,
    \+ are_friends(X,Y).

