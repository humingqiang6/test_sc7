% Prolog rules for grandparent relationship

% parent(X, Y) means X is a parent of Y
% Example facts (uncomment to test):
% parent(john, mary).
% parent(mary, alice).
% parent(john, tom).
% parent(tom, bob).

% grandparent(X, Z) means X is a grandparent of Z
% Rule: X is a grandparent of Z if X is a parent of Y, and Y is a parent of Z
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Optional: Additional relationships for testing
% grandchild(Z, X) :- grandparent(X, Z).
% grandfather(X, Z) :- grandparent(X, Z), male(X).
% grandmother(X, Z) :- grandparent(X, Z), female(X).
