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

% Reglas de unificacion y comparacion

% 1. Detectar personakes del mismo nivel exacto (vs unificacion)

mismo_nivel(P1,P2):-
    personaje(P1, N, _),
    personaje(P2, N, _),
    P1 \== P2.

% 2. Validar balance aritmetico estrico
es_balanceado(Personaje):-
    personaje(Personaje, _, Vida),
    Vida =:= 100.

% Procesamiento de listas y nlp

% 1. Fusionar inventarios de dos personajes usando append/3 (2,3)

fusionar_equipos(P1,P2, EquipoFusionado):-
    inventario(P1, L1),
    inventario(P2, L2),
    append(L1,L2, EquipoFusionado).

% Base de conjugacion (Adaptacion directa de conjugar_verbo/5 en 2.3)

tiempo(presente).
tiempo(pasado).
tiempo(futuro).
persona(primera). 
persona(segunda).
persona(tercera).
numero(singular).
numero(plural).

ser(presente, tercera, singular, "es").
ser(pasado, tercera, singular, "fue").
ser(futuro, tercera, singular, "será").
ser(presente, primera, singular, "soy").
ser(presente, primera, plural, "somos").
ser(presente, tercera, plural, "son").

%3. Regla de inferencia con estructura condicional (2.3)

conjugar_accion(Verbo, Tiempo, Persona, Numero, Conjugacion):-
    tiempo(Tiempo), persona(Persona), numero(Numero),
    (Verbo = "ser" ->
        ser(Tiempo, Persona, Numero, R),
        Conjugacion = R
        ; Conjugacion = Verbo). % Si no es "ser", devuelve el infinito

% Caso base: Si la lista está vacía, termina exitosamente.
todos_pueden_aceptar([], _).

% Paso recursivo: Valida el primer elemento (Cabeza) y llama a la regla con el Resto.
todos_pueden_aceptar([Personaje | Resto], MisionID) :-
    puede_aceptar(Personaje, MisionID),
    todos_pueden_aceptar(Resto, MisionID).

% 4. Generacion de reporte narrativo
% Caso a: Un solo personaje (Singular)
generar_reporte(Personaje, MisionID, Mensaje) :-
    personaje(Personaje, _, _), % 
    puede_aceptar(Personaje, MisionID),
    mision(MisionID, Nombre, Dificultad, XP_Base),
    xp_acumulada(Dificultad, XP_Total), % Obtiene la XP acumulada
    conjugar_accion("ser", presente, tercera, singular, FormaVerbal),
    atomic_list_concat([Personaje, FormaVerbal, "capaz de completar", Nombre, "por", XP_Base, "XP (", XP_Total, "XP acumulada)"], ' ', Mensaje).

% Caso B: Varios personajes (Plural) 

generar_reporte([P1, P2 | Resto], MisionID, Mensaje) :-
    Lista = [P1, P2 | Resto],
    todos_pueden_aceptar(Lista, MisionID), % Llamamos a la regla recursiva
    mision(MisionID, Nombre, Dificultad, XP_Base),
    xp_acumulada(Dificultad, XP_Total), % Obtenemos la XP acumulada
    conjugar_accion("ser", presente, tercera, plural, FormaVerbal), % Usamos el plural
    atomic_list_concat(Lista, ' y ', NombresUnidos), % Une los nombres
    atomic_list_concat([NombresUnidos, FormaVerbal, "capaces de completar", Nombre, "por", XP_Base, "XP (", XP_Total, "XP acumulada)"], ' ', Mensaje).



