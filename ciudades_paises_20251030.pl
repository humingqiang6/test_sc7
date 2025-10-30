% Hechos sobre ciudades y países
pais(espana).
pais(francia).
pais(italia).
pais(alemania).
pais(reino_unido).

ciudad(madrid).
ciudad(barcelona).
ciudad(valencia).
ciudad(londres).
ciudad(paris).
ciudad(roma).
ciudad(berlin).

% Relación de ciudades con sus países
esta_en(madrid, espana).
esta_en(barcelona, espana).
esta_en(valencia, espana).
esta_en(londres, reino_unido).
esta_en(paris, francia).
esta_en(roma, italia).
esta_en(berlin, alemania).

% Algunas ciudades son capitales
capital(madrid).
capital(londres).
capital(paris).
capital(roma).
capital(berlin).

% Relación de capital de un país
capital_de(madrid, espana).
capital_de(londres, reino_unido).
capital_de(paris, francia).
capital_de(roma, italia).
capital_de(berlin, alemania).