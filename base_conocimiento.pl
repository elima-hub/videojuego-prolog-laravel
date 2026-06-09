%-----------JUGADORES------------
personaje('Elara', 5, 100).
personaje('Kael', 3, 80).
personaje('Rin', 7, 120).
personaje('Urbin', 6, 120).
personaje('Doley', 4, 90).
personaje('Telemaco', 8, 60).


%-----------ENEMIGOS------------
enemigo('Pax', 150).
enemigo('Vitaly', 90).
enemigo('Ferfelus', 30).


%-----------MISIONES------------
mision(m1, 'Bosque de Sombras', 2, 50).
mision(m2, 'Cueva del Dragón', 5, 120).
mision(m3, 'Torre Arcana', 7, 200).
mision(m4, 'Ruinas del Norte', 4, 80).
mision(m5, 'Cima del Coloso', 8, 300).


%-----------RELACIÓN ENTRE LAS MISIONES Y LOS ENEMIGOS---------
mision_enemigo(m2,'Pax').
mision_enemigo(m3,'Vitaly').
mision_enemigo(m4,'Ferfelus').
mision_enemigo(m5,'Pax').


%-----------INVENTARIO DE PERSONAJES------------
inventario('Elara', [espada, escudo, pocion]).
inventario('Kael', [arco, flechas]).
inventario('Rin', [varita, grimorio, pocion, amuleto]).
inventario('Urbin', [espada]).
inventario('Doley', [baston, amuleto]).
inventario('Telemaco', [varita, pocion]).


%-----------FUERZA DE ATAQUE DE CADA ARMA--------
fuerza_ataque(espada, 100).
fuerza_ataque(escudo, 20).
fuerza_ataque(pocion, 35).
fuerza_ataque(arco, 10).
fuerza_ataque(flechas, 45).
fuerza_ataque(varita, 70).
fuerza_ataque(grimorio, 5).
fuerza_ataque(amuleto, 60).
fuerza_ataque(baston, 90).

%-----------FUERZA DE ATAQUE DE CADA ARMA--------
requiere(m2, escudo).
requiere(m2, pocion).
requiere(m3, grimorio).
requiere(m3, pocion).
requiere(m4, espada).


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

cubre_requisitos(_,[]).
cubre_requisitos(Personaje, [Objeto | Resto]):-
    tiene_requerido(Personaje, Objeto),
    cubre_requisitos(Personaje, Resto).

equipo_cubre_requisitos(_,[]).
equipo_cubre_requisitos(Equipo, [Objeto | Resto]):-
    member(Personaje, Equipo),
    tiene_requerido(Personaje, Objeto),
    equipo_cubre_requisitos(Equipo, Resto).

puede_completar(Personaje, MisionID):-
    puede_aceptar(Personaje, MisionID),
    findall(Objeto, requiere(MisionID, Objeto), ListaRequeridos),
    cubre_requisitos(Personaje, ListaRequeridos).

puede_completar_equipo(Equipo, MisionID):-
    puede_aceptar_equipo(Equipo, MisionID),
    findall(Objeto, requiere(MisionID, Objeto), ListaRequeridos),
    equipo_cubre_requisitos(Equipo, ListaRequeridos).

recompensa_mision(Personaje, MisionID, XP):-
    puede_completar(Personaje, MisionID),
    mision(MisionID,_,_,XP).

recompensa_mision_equipo(Equipo, MisionID, XP):-
    puede_completar_equipo(Equipo, MisionID),
    mision(MisionID,_,_,XP).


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


mensaje_mision(Personaje, MisionID, Mensaje):-
    mision(MisionID, NombreMision,_,XP),
        (puede_completar(Personaje, MisionID)->
            atomic_list_concat([Personaje, 'puede completar', NombreMision, 'y obtendra', XP, 'XP'], ' ' , Mensaje);
            atomic_list_concat([Personaje, 'no cumple los requisitos para', NombreMision], ' ' , Mensaje)            
    ).

mensaje_mision_equipo(Equipo, MisionID, Mensaje):-
    mision(MisionID, NombreMision,_,XP),
    atomic_list_concat(Equipo, ', ', NombresUnidos),
        (puede_completar_equipo(Equipo, MisionID)->
            atomic_list_concat(['El equipo conformado por', NombresUnidos, 'puede completar', NombreMision, 'y obtendran', XP, 'XP cada uno'], ' ' , Mensaje);
            atomic_list_concat(['El equipo conformado por', NombresUnidos, 'no cumple los requisitos para', NombreMision], ' ' , Mensaje)            
    ).

%------------REGLAS NUEVAS PARA CONSULTAS--------------

lista_personajes(Mensaje):-
    findall(Linea, 
        (personaje(Nombre, Nivel, Vida), 
        atomic_list_concat(['-', Nombre, '| Nivel:', Nivel, '| Vida:', Vida], ' ', Linea)), Lista),
        atomic_list_concat(Lista, '\n', Mensaje).

lista_misiones(Mensaje):-
    findall(Linea, 
        (mision(ID, Nombre, Dificultad, XP), 
        atomic_list_concat(['-', Nombre, '| ID:', ID, '| Dificultad:', Dificultad, '| XP:', XP], ' ', Linea)), Lista),
        atomic_list_concat(Lista, '\n', Mensaje).

lista_enemigos(Mensaje):-
    findall(Linea, 
        (enemigo(Nombre, Vida), 
        atomic_list_concat(['-', Nombre, '| Vida:', Vida], ' ', Linea)), Lista),
        atomic_list_concat(Lista, '\n', Mensaje).

lista_armas(Mensaje):-
    findall(Linea, 
        (fuerza_ataque(Arma, Fuerza), 
        atomic_list_concat(['-', Arma, '| Fuerza de ataque:', Fuerza], ' ', Linea)), Lista),
        atomic_list_concat(Lista, '\n', Mensaje).

ver_inventario(Personaje, Mensaje):-
    inventario(Personaje, Lista),
    atomic_list_concat(Lista, ', ', Objetos),
    atomic_list_concat(['Inventario de', Personaje, '->', Objetos], ' ', Mensaje).
    
    














