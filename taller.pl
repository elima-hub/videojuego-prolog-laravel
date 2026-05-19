personaje('Elara', 5, 100).
personaje('Kael', 3, 80).
personaje('Rin', 7, 120).
%-----------3 nuevos jugadores------------
personaje('Urbin', 6, 120).
personaje('Doley', 4, 90).
personaje('Telemaco', 8, 60).

mision(m1, 'Bosque de Sombras', 2, 50).
mision(m2, 'Cueva del Dragón', 5, 120).
mision(m3, 'Torre Arcana', 7, 200).


%-----------3 nuevos enemigos------------
enemigo('Pax', 150).
enemigo('Vitaly', 90).
enemigo('Ferfelus', 30).


inventario('Elara', [espada, escudo, pocion]).
inventario('Kael', [arco, flechas]).
inventario('Rin', [varita, grimorio, pocion, amuleto]).
%-----------Inventario de los 3 nuevos personajes------------
inventario('Urbin', [espada]).
inventario('Doley', [baston, amuleto]).
inventario('Telemaco', [varita, pocion]).

%-----------Definición de fuerza de ataque de las armas------
fuerza_ataque(espada, 100).
fuerza_ataque(escudo, 20).
fuerza_ataque(pocion, 35).
fuerza_ataque(arco, 10).
fuerza_ataque(flechas, 45).
fuerza_ataque(varita, 70).
fuerza_ataque(grimorio, 5).
fuerza_ataque(amuleto, 60).
fuerza_ataque(baston, 90).



requiere(m2, escudo).
requiere(m2, pocion).
requiere(m3, grimorio).
requiere(m3, pocion).


%---------REGLAS ARITMÉTICAS Y RECURSIVAS-----------

puede_aceptar(Personaje, ID_Mision):-
    personaje(Personaje, Nivel,_),
    mision(ID_Mision,_, Dificultad,_),
    Nivel >= Dificultad.

xp_acumulada(0,0).
xp_acumulada(N, Total):-
    N>0,
    N1 is N-1,
    xp_acumulada(N1, Prev),
    Total is Prev + (30*N).

tiene_requerido(Personaje, Objeto):-
    inventario(Personaje, Lista),
    member(Objeto, Lista).

puede_aceptar_equipo([], _).
puede_aceptar_equipo([Cabeza | Cola], MisionID):-
    puede_aceptar(Cabeza, MisionID),
    puede_aceptar_equipo(Cola, MisionID).

%---------REGLAS DE UNIFICACIÓN Y COMPARACIÓN-----------

mismo_nivel(P1,P2):-
    personaje(P1, N,_),
    personaje(P2, N,_),
    P1 \== P2.
    
es_balanceado(Personaje):-
    personaje(Personaje,_,Vida),
    Vida =:= 100.


%---------REGLAS DE UNIFICACIÓN Y COMPARACIÓN-----------

fusionar_equipo(P1, P2, EquipoFusionado):-
    inventario(P1, L1),
    inventario(P2, L2),
    append(L1, L2, EquipoFusionado).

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

conjugar_accion(Verbo, Tiempo, Persona, Numero, Conjugacion):-
    tiempo(Tiempo), persona(Persona), numero(Numero),
    (Verbo = "to be" ->
        ser(Tiempo, Persona, Numero, R),
        Conjugacion = R;
        Conjugacion = Verbo
    ).

generar_reporte([P1, P2 | Resto], MisionID, Mensaje):-
    puede_aceptar_equipo([P1, P2 | Resto], MisionID),
    mision(MisionID, Nombre,_, XP),
    conjugar_accion("to be", presente, tercera, plural, FormaVerbal),
    atomic_list_concat([P1, P2 | Resto], ' y ',EquipoUnido),
    atomic_list_concat([EquipoUnido, FormaVerbal, "capaz de completar", Nombre, "por", XP, "XP"],' ', Mensaje).


%---------Regla nueva: Sumar el daño de los jugadores
sumar_ataques([], 0).

sumar_ataques([Personaje | Resto], Ataque_Total):-
    inventario(Personaje, [Arma | _]),
    fuerza_ataque(Arma, Ataque),
    sumar_ataques(Resto, Ataque_Parcial),
    Ataque_Total is Ataque + Ataque_Parcial.


%--------Regla nueva: atacar enemigo--------
atacar_enemigo(Personaje, Enemigo, Mensaje):-
    personaje(Personaje,_,_),
    enemigo(Enemigo, Vida_Enemigo),
    inventario(Personaje, [Arma | _]),
    fuerza_ataque(Arma, Ataque),
    (Ataque >= Vida_Enemigo ->
        Confrontacion = 0;
        Confrontacion is Vida_Enemigo - Ataque),
    generar_mensaje(Personaje, Arma, Enemigo, Confrontacion, Mensaje).

atacar_enemigo_grupo(ListaJugadores, Enemigo, Mensaje):-
    enemigo(Enemigo, Vida_Enemigo),
    sumar_ataques(ListaJugadores, Ataque_Total),
    (Ataque_Total >= Vida_Enemigo ->
        Confrontacion = 0;
        Confrontacion is Vida_Enemigo - Ataque_Total),
    generar_mensaje_grupo(ListaJugadores, Ataque_Total, Enemigo, Confrontacion, Mensaje).


%--------Regla nueva: generar mensaje--------
    generar_mensaje(Personaje, Arma, Enemigo, Confrontacion, Mensaje):-
    (Confrontacion == 0 ->
        (atomic_list_concat([Personaje, "ataca con", Arma, "a", Enemigo, "La vida restante es de", Confrontacion, ".", "Esta muerto"],' ', Mensaje));
        (atomic_list_concat([Personaje, "ataca con", Arma, "a", Enemigo, "La vida restante es de", Confrontacion, ".", "Sigue vivo"],' ', Mensaje))).


        generar_mensaje_grupo(ListaJugadores, Ataque_Total, Enemigo, Confrontacion, Mensaje):-
            atomic_list_concat(ListaJugadores, ', ', NombresUnidos),
        (Confrontacion == 0 -> 
            atomic_list_concat([NombresUnidos, "ataca con un ataque total de", Ataque_Total, "a", Enemigo, "La vida restante es de", Confrontacion, ".", "Esta muerto"],' ', Mensaje);
        (atomic_list_concat([NombresUnidos, "ataca con un ataque total de", Ataque_Total, "a", Enemigo, "La vida restante es de", Confrontacion, ".", "Sigue vivo"],' ', Mensaje))).












