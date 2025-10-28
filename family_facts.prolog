% Family facts in Prolog
% Parents and their children
parent(alex, bob).
parent(alex, carol).
parent(betty, bob).
parent(betty, carol).
parent(bob, dave).
parent(bob, eve).
parent(carol, frank).
parent(carol, grace).
parent(dave, henry).
parent(dave, irene).

% Gender facts
male(alex).
male(bob).
male(dave).
male(frank).
male(henry).
female(betty).
female(carol).
female(eve).
female(grace).
female(irene).

% Define relationships
father(Father, Child) :- parent(Father, Child), male(Father).
mother(Mother, Child) :- parent(Mother, Child), female(Mother).
child(Child, Parent) :- parent(Parent, Child).
son(Child, Parent) :- child(Child, Parent), male(Child).
daughter(Child, Parent) :- child(Child, Parent), female(Child).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(Person, Sibling) :- sibling(Person, Sibling), male(Person).
sister(Person, Sibling) :- sibling(Person, Sibling), female(Person).
grandparent(GP, GC) :- parent(GP, X), parent(X, GC).
grandfather(GF, GC) :- grandparent(GF, GC), male(GF).
grandmother(GM, GC) :- grandparent(GM, GC), female(GM).