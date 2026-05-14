personaje('Elara', 5, 100).
personaje('Kael', 3, 80).
personaje('Rin', 7, 120).

mision(m1, 'Bosque de Sombras', 2, 50).
mision(m2, 'Cueva del Dragon', 5, 120).
mision(m3, 'Torre Arcana', 7, 200).

inventario('Elara', [espada, escudo, pocion]).
inventario('Kael', [arco, flechas]).
inventario('Rin', [varita, grimorio, pocion, amuleto]).

requiere(m2, escudo).
requiere(m2, pocion).
requiere(m3, grimorio).
requiere(m3, pocion).

% Paso 2 logica aritmetica y recursion
% Verificacion de nivel (Operador relacional >=)

puede_aceptar(Personaje, ID_Mision):-
    personaje(Personaje, Nivel, _),
    mision(ID_Mision, _, Dificultad, _),
    Nivel >= Dificultad.

% 2. Calculo recursivo de XP acumulada (Patron factorial de 2.1)
% Caso base: 0 misiones = 0 XP
xp_acumulada(0,0).

% Paso recursivo: XP(N) = XP(N-1) + (30*N)
xp_acumulada(N, Total):-
    N > 0,
    N1 is N-1, % Intancacion obligatoria antes de recursion
    xp_acumulada(N1, Prev),
    Total is Prev + (30 *N). % Precedencia: * antes de +

% 3. Verificacion de inventario con member/2
tiene_requerido(Personaje, Objeto):-
    inventario(Personaje, Lista),
    member(Objeto, Lista). % funcion built in (2,3)