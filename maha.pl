% ----- Facts -----
male(shantanu).
male(bhishma).
male(pandu).
male(dhritarashtra).
male(yudhishthira).
male(bhima).
male(arjuna).
male(nakula).
male(sahadeva).
male(duryodhana).

female(ganga).
female(kunti).
female(gandhari).
female(draupadi).

parent(shantanu, bhishma).
parent(pandu, yudhishthira).
parent(pandu, bhima).
parent(pandu, arjuna).
parent(pandu, nakula).
parent(pandu, sahadeva).
parent(kunti, yudhishthira).
parent(kunti, bhima).
parent(kunti, arjuna).
parent(kunti, nakula).
parent(kunti, sahadeva).
parent(dhritarashtra, duryodhana).
parent(gandhari, duryodhana).

% ----- Rules -----
father(X,Y) :- parent(X,Y), male(X).
mother(X,Y) :- parent(X,Y), female(X).
sibling(X,Y) :- parent(Z,X), parent(Z,Y), X \= Y.

