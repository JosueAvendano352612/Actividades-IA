% Género de las personas
hombre(arthur).
mujer(molly_prewett).
hombre(bill).
mujer(fleur_delacour).
mujer(victoire).
mujer(dominique).
hombre(louis).
hombre(george).
hombre(fred).
mujer(roxanne).
hombre(ron).
mujer(hermione).
hombre(hugo).
mujer(rose).
hombre(percy).
mujer(audrey).
mujer(lucy).
mujer(molly).
mujer(ginny).
hombre(harry_potter).
hombre(james_sirius).
mujer(lily_luna).
hombre(albus_severus).
hombre(teddy_lupin).
hombre(fred_sr).  % Fred Sr falleció
hombre(charlie).  % Charlie está en la familia, pero no aparece en la imagen

% Relaciones de pareja
pareja(arthur, molly_prewett).
pareja(bill, fleur_delacour).
pareja(george, angelina_johnson).
pareja(ron, hermione).
pareja(percy, audrey).
pareja(ginny, harry_potter).

% Relaciones de progenitor
progenitor(arthur, bill).
progenitor(molly_prewett, bill).
progenitor(arthur, george).
progenitor(molly_prewett, george).
progenitor(arthur, fred_sr).
progenitor(molly_prewett, fred_sr).
progenitor(arthur, ron).
progenitor(molly_prewett, ron).
progenitor(arthur, percy).
progenitor(molly_prewett, percy).
progenitor(arthur, ginny).
progenitor(molly_prewett, ginny).

progenitor(bill, victoire).
progenitor(fleur_delacour, victoire).
progenitor(bill, dominique).
progenitor(fleur_delacour, dominique).
progenitor(bill, louis).
progenitor(fleur_delacour, louis).

progenitor(george, fred).
progenitor(angelina_johnson, fred).
progenitor(george, roxanne).
progenitor(angelina_johnson, roxanne).

progenitor(ron, hugo).
progenitor(hermione, hugo).
progenitor(ron, rose).
progenitor(hermione, rose).

progenitor(percy, lucy).
progenitor(audrey, lucy).
progenitor(percy, molly).
progenitor(audrey, molly).

progenitor(ginny, james_sirius).
progenitor(harry_potter, james_sirius).
progenitor(ginny, lily_luna).
progenitor(harry_potter, lily_luna).
progenitor(ginny, albus_severus).
progenitor(harry_potter, albus_severus).

% Reglas para relaciones familiares

% Padre y madre
padre(X, Y) :- progenitor(X, Y), hombre(X).
madre(X, Y) :- progenitor(X, Y), mujer(X).

% Hermano y hermana
hermano(X, Y) :- progenitor(Z, X), progenitor(Z, Y), hombre(X), X \= Y.
hermana(X, Y) :- progenitor(Z, X), progenitor(Z, Y), mujer(X), X \= Y.

% Esposo y esposa
esposo(X, Y) :- pareja(X, Y), hombre(X).
esposa(X, Y) :- pareja(X, Y), mujer(X).

% Suegro y suegra
suegro(X, Y) :- progenitor(X, Z), pareja(Z, Y), hombre(X).
suegra(X, Y) :- progenitor(X, Z), pareja(Z, Y), mujer(X).

% Yerno y nuera
yerno(X, Y) :- progenitor(Y, Z), pareja(Z, X), hombre(X).
nuera(X, Y) :- progenitor(Y, Z), pareja(Z, X), mujer(X).

% Cuñado y cuñada
cunado(X, Y) :- pareja(X, Z), hermano(Z, Y); pareja(Z, Y), hermano(X, Z).
cunada(X, Y) :- pareja(X, Z), hermana(Z, Y); pareja(Z, Y), hermana(X, Z).

% Abuelo y abuela
abuelo(X, Y) :- progenitor(X, Z), progenitor(Z, Y), hombre(X).
abuela(X, Y) :- progenitor(X, Z), progenitor(Z, Y), mujer(X).

% Nieto y nieta
nieto(X, Y) :- progenitor(Z, X), progenitor(Y, Z), hombre(X).
nieta(X, Y) :- progenitor(Z, X), progenitor(Y, Z), mujer(X).

% Tío y tía
tio(X, Y) :- progenitor(Z, Y), hermano(X, Z).
tia(X, Y) :- progenitor(Z, Y), hermana(X, Z).

% Primo y prima
primo(X, Y) :- progenitor(Z, X), progenitor(W, Y), hermano(Z, W), hombre(X).
prima(X, Y) :- progenitor(Z, X), progenitor(W, Y), hermano(Z, W), mujer(X).