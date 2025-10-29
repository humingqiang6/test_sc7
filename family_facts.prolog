% База фактов о семье (Family facts database in Prolog)

% Мужчины (Males)
male(иван).
male(пётр).
male(андрей).
male(олег).
male(виктор).
male(дмитрий).

% Женщины (Females)
female(мария).
female(анна).
female(ольга).
female(екатерина).
female(татьяна).
female(светлана).

% Родители (Parents)
% Иван и Мария - родители Петра и Андрея
parent(иван, пётр).
parent(иван, андрей).
parent(мария, пётр).
parent(мария, андрей).

% Олег и Екатерина - родители Татьяны
parent(олег, татьяна).
parent(екатерина, татьяна).

% Андрей и Анна - родители Виктора
parent(андрей, виктор).
parent(анна, виктор).

% Дмитрий и Светлана - родители Ольги
parent(дмитрий, ольга).
parent(светлана, ольга).

% Браки (Marriages)
married(иван, мария).
married(олег, екатерина).
married(андрей, анна).
married(дмитрий, светлана).

% Правила (Rules)
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).
son(Child, Parent) :- male(Child), parent(Parent, Child).
daughter(Child, Parent) :- female(Child), parent(Parent, Child).
grandfather(Grandfather, Grandchild) :- male(Grandfather), parent(Grandfather, X), parent(X, Grandchild).
grandmother(Grandmother, Grandchild) :- female(Grandmother), parent(Grandmother, X), parent(X, Grandchild).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).