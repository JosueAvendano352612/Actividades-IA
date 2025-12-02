% Comidas rápidas
comida(hamburguesa, [categoria:comida, tipo:carne, calorias:500, gluten:si, vegano:no]).
comida(hotdog, [categoria:comida, tipo:carne, calorias:450, gluten:si, vegano:no]).
comida(pizza, [categoria:comida, tipo:mixto, calorias:700, gluten:si, vegano:no]).
comida(tacos, [categoria:comida, tipo:carne, calorias:300, gluten:no, vegano:no]).
comida(ensalada, [categoria:comida, tipo:verduras, calorias:150, gluten:no, vegano:si]).
comida(sushi, [categoria:comida, tipo:pescado, calorias:350, gluten:no, vegano:no]).
comida(sandwich_pollo, [categoria:comida, tipo:pollo, calorias:400, gluten:si, vegano:no]).
comida(quesadilla, [categoria:comida, tipo:queso, calorias:350, gluten:si, vegano:no]).
comida(nuggets_pollo, [categoria:comida, tipo:pollo, calorias:300, gluten:si, vegano:no]).
comida(falafel, [categoria:comida, tipo:legumbres, calorias:200, gluten:no, vegano:si]).
comida(burrito, [categoria:comida, tipo:carne, calorias:600, gluten:no, vegano:no]).
comida(hummus, [categoria:comida, tipo:legumbres, calorias:100, gluten:no, vegano:si]).
comida(alitas_pollo, [categoria:comida, tipo:pollo, calorias:450, gluten:no, vegano:no]).
comida(patatas_fritas, [categoria:comida, tipo:acompanamiento, calorias:300, gluten:no, vegano:si]).
comida(anillos_cebolla, [categoria:comida, tipo:acompanamiento, calorias:250, gluten:si, vegano:no]).
comida(bagel, [categoria:comida, tipo:pan, calorias:250, gluten:si, vegano:si]).
comida(empanada, [categoria:comida, tipo:carne, calorias:400, gluten:si, vegano:no]).
comida(panini, [categoria:comida, tipo:mixto, calorias:350, gluten:si, vegano:no]).
comida(sopa_miso, [categoria:comida, tipo:sopa, calorias:100, gluten:no, vegano:si]).
comida(bol_rice, [categoria:comida, tipo:mixto, calorias:250, gluten:no, vegano:si]).

% Bebidas
bebida(refresco, [categoria:bebida, tipo:gaseosa, calorias:150, azucar:si, alcohol:no]).
bebida(agua, [categoria:bebida, tipo:natural, calorias:0, azucar:no, alcohol:no]).
bebida(cerveza, [categoria:bebida, tipo:alcoholica, calorias:200, azucar:no, alcohol:si]).
bebida(cafe, [categoria:bebida, tipo:caliente, calorias:50, azucar:no, alcohol:no]).
bebida(te, [categoria:bebida, tipo:caliente, calorias:0, azucar:no, alcohol:no]).
bebida(batido_chocolate, [categoria:bebida, tipo:batido, calorias:300, azucar:si, alcohol:no]).
bebida(zumo_naranja, [categoria:bebida, tipo:natural, calorias:120, azucar:no, alcohol:no]).
bebida(malteada_fresa, [categoria:bebida, tipo:batido, calorias:350, azucar:si, alcohol:no]).
bebida(smoothie, [categoria:bebida, tipo:natural, calorias:200, azucar:no, alcohol:no]).
bebida(energizante, [categoria:bebida, tipo:gaseosa, calorias:200, azucar:si, alcohol:no]).

% Reglas para relaciones

% Comida Vegana
comida_vegana(X) :- comida(X, Atributos), member(vegano:si, Atributos).

% Comida Sin Gluten
comida_sin_gluten(X) :- comida(X, Atributos), member(gluten:no, Atributos).

% Comida Alta en Calorías (más de 400)
comida_alta_calorias(X) :- comida(X, Atributos), member(calorias:Cal, Atributos), Cal > 400.

% Bebida con Alcohol
bebida_con_alcohol(X) :- bebida(X, Atributos), member(alcohol:si, Atributos).

% Bebida Sin Azúcar
bebida_sin_azucar(X) :- bebida(X, Atributos), member(azucar:no, Atributos).

% Consultas de ejemplo:

% Para encontrar comidas veganas:
% ?- comida_vegana(X).

% Para encontrar bebidas sin azúcar:
% ?- bebida_sin_azucar(X).

% Para encontrar comidas sin gluten y con calorías bajas:
% ?- comida_sin_gluten(X), comida(X, Atributos), member(calorias:Cal, Atributos), Cal < 300.