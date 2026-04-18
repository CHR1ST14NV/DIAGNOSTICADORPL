:- op(200, fy, @).
:- multifile user:file_search_path/2.
:- dynamic user:file_search_path/2.

user:file_search_path(library, XPceLibDir) :-
    current_prolog_flag(home, Home),
    atomic_list_concat([Home, '/xpce/prolog/lib'], XPceLibDir),
    exists_directory(XPceLibDir).

:- use_module(library(pce)).

:- dynamic si/1, no/1, respuesta_historial/3, ficha_vehiculo/5.

% ---------------------------------------------------------
% PALETA VISUAL
% ---------------------------------------------------------

color_fondo(grey90).
color_panel(white).
color_panel_suave(grey95).
color_borde(grey70).
color_sombra(grey80).
color_tinta(black).
color_subtexto(grey40).
color_acento(orange).
color_verde(darkgreen).
color_ambar(brown).
color_azul(blue).
color_rojo(red).

% ---------------------------------------------------------
% DATOS DEL SISTEMA EXPERTO
% ---------------------------------------------------------

categoria_visual(motor, 'MOTOR', 'Motor y aceite', orange).
categoria_visual(suspension, 'SUSP', 'Suspension', darkgreen).
categoria_visual(electrico, 'ELEC', 'Sistema electrico', blue).
categoria_visual(frenos, 'FRENO', 'Frenos', brown).
categoria_visual(computadora, 'ECU', 'Check engine', red).
categoria_visual(sonido, 'AUDIO', 'Audio y bocinas', blue).
categoria_visual(llantas, 'LLANTA', 'Llantas', darkgreen).
categoria_visual(refrigeracion, 'TEMP', 'Refrigeracion', orange).

orden_categorias([
    motor,
    suspension,
    electrico,
    frenos,
    computadora,
    sonido,
    llantas,
    refrigeracion
]).

area_pregunta(motor, 'Tu vehiculo presenta problemas de motor?').
area_pregunta(motor, 'El motor esta fallando?').
area_pregunta(motor, 'Consume demasiado combustible?').
area_pregunta(motor, 'Escuchas ruidos extranos en el motor?').
area_pregunta(motor, 'Le cuesta arrancar en frio?').
area_pregunta(motor, 'Sientes perdida de fuerza o potencia?').

area_pregunta(suspension, 'Tu vehiculo presenta problemas de suspension o direccion?').
area_pregunta(suspension, 'El vehiculo se va hacia un lado al conducir?').
area_pregunta(suspension, 'Las llantas se desgastan de un solo lado?').
area_pregunta(suspension, 'Sientes vibracion excesiva en el timon?').

area_pregunta(electrico, 'Tu vehiculo presenta problemas electricos?').
area_pregunta(electrico, 'Las luces alumbran con poca intensidad?').
area_pregunta(electrico, 'El radio no enciende?').
area_pregunta(electrico, 'Al intentar arrancar solo se escucha un clic o ruido?').
area_pregunta(electrico, 'El vehiculo no enciende?').
area_pregunta(electrico, 'La bateria ya tiene bastante tiempo de uso?').

area_pregunta(frenos, 'Tu vehiculo presenta problemas en los frenos?').
area_pregunta(frenos, 'Escuchas rechinidos al frenar?').
area_pregunta(frenos, 'El vehiculo tarda mas de lo normal en detenerse?').

area_pregunta(computadora, 'La luz check engine se encendio en el tablero?').
area_pregunta(computadora, 'La luz permanece encendida constantemente?').

area_pregunta(sonido, 'Tu vehiculo presenta problemas con las bocinas o el audio?').
area_pregunta(sonido, 'Las bocinas no se escuchan?').
area_pregunta(sonido, 'La bateria tiene carga suficiente?').

area_pregunta(llantas, 'Notas desgaste irregular o llantas en mal estado?').
area_pregunta(llantas, 'Has tenido perdida frecuente de aire?').

area_pregunta(refrigeracion, 'El motor se calienta mas de lo normal?').
area_pregunta(refrigeracion, 'Has notado fuga o bajo nivel de refrigerante?').

area_solucion(motor,
'Posible solucion: cambio de aceite y revision basica del motor

1. Verifica nivel, color y viscosidad del aceite.
2. Cambia aceite y filtro si ya corresponde por kilometraje.
3. Revisa fugas visibles alrededor del motor.
4. Si la perdida de potencia o el ruido continua, realiza escaneo y revision mecanica.').

area_solucion(suspension,
'Posible solucion: alineacion, balanceo y revision de suspension

1. Revisa desgaste irregular en las llantas.
2. Lleva el vehiculo a alineacion y balanceo.
3. Verifica amortiguadores, rotulas y terminales.
4. No ignores vibraciones del timon porque suelen empeorar.').

area_solucion(electrico,
'Posible solucion: revision de bateria y sistema electrico

1. Revisa bornes, sulfatacion y conexiones flojas.
2. Mide la carga de la bateria.
3. Comprueba alternador y fusibles principales.
4. Sustituye la bateria si ya no mantiene carga.').

area_solucion(frenos,
'Posible solucion: revision inmediata del sistema de frenos

1. Inspecciona pastillas, discos y nivel de liquido.
2. Si hay rechinidos o frenado largo, evita seguir usando el vehiculo.
3. Cambia componentes desgastados.
4. Purga el sistema si hay sensacion esponjosa en el pedal.').

area_solucion(computadora,
'Posible solucion: diagnostico de computadora y check engine

1. Realiza un escaneo OBD para leer el codigo de falla.
2. Revisa sensores, bobinas o conectores asociados.
3. No borres el codigo sin revisar la causa.
4. Si la luz sigue activa, lleva el auto a un taller con scanner.').

area_solucion(sonido,
'Posible solucion: revision de bocinas o sistema de audio

1. Revisa fusibles del sistema de audio.
2. Verifica cableado y conectores de las bocinas.
3. Comprueba que la bateria entregue energia suficiente.
4. Reemplaza la bocina si ya no responde despues de la revision.').

area_solucion(llantas,
'Posible solucion: revision de llantas y desgaste

1. Ajusta presion segun la recomendacion del fabricante.
2. Verifica desgaste, cortes o deformaciones.
3. Rota las llantas si el patron de desgaste lo requiere.
4. Cambia la llanta si ya no es segura para circular.').

area_solucion(refrigeracion,
'Posible solucion: revision del sistema de refrigeracion

1. Verifica nivel de refrigerante y posibles fugas.
2. Revisa mangueras, termostato y ventilador.
3. No conduzcas si el motor se esta sobrecalentando.
4. Haz limpieza o mantenimiento del radiador si es necesario.').

prioridad_categoria(motor, 'Atencion media').
prioridad_categoria(suspension, 'Atencion media').
prioridad_categoria(electrico, 'Atencion alta').
prioridad_categoria(frenos, 'Atencion critica').
prioridad_categoria(computadora, 'Atencion media').
prioridad_categoria(sonido, 'Atencion baja').
prioridad_categoria(llantas, 'Atencion media').
prioridad_categoria(refrigeracion, 'Atencion alta').

credencial_admin('admin', '1234').

% ---------------------------------------------------------
% ENTRADA
% ---------------------------------------------------------

iniciar :-
    asegurar_ficha_vehiculo,
    reiniciar_sistema,
    mostrar_login.

% ---------------------------------------------------------
% UTILIDADES DE ARCHIVOS Y ESTADO
% ---------------------------------------------------------

directorio_base(Dir) :-
    source_file(directorio_base(_), Archivo),
    file_directory_name(Archivo, Dir).

asegurar_ficha_vehiculo :-
    ficha_vehiculo(_, _, _, _, _), !.
asegurar_ficha_vehiculo :-
    assertz(ficha_vehiculo('Pendiente', 'Vehiculo sin registrar', '---', '0 km', 'Revision general')).

obtener_ficha_vehiculo(Cliente, Vehiculo, Placa, Kilometraje, Observacion) :-
    asegurar_ficha_vehiculo,
    ficha_vehiculo(Cliente, Vehiculo, Placa, Kilometraje, Observacion).

guardar_ficha_vehiculo(Cliente, Vehiculo, Placa, Kilometraje, Observacion) :-
    retractall(ficha_vehiculo(_, _, _, _, _)),
    assertz(ficha_vehiculo(Cliente, Vehiculo, Placa, Kilometraje, Observacion)).

ruta_assets(Archivo, RutaCompleta) :-
    directorio_base(Dir),
    atomic_list_concat([Dir, '/assets/', Archivo], RutaCompleta).

mostrar_bitmap_si_existe(Ventana, Archivo, X, Y) :-
    ruta_assets(Archivo, Ruta),
    exists_file(Ruta), !,
    catch(
        (
            new(Imagen, image(Ruta)),
            new(Bitmap, bitmap(Imagen)),
            send(Ventana, display, Bitmap, point(X, Y))
        ),
        _,
        fail
    ).
mostrar_bitmap_si_existe(_, _, _, _).

mostrar_logo_si_existe(Ventana, X, Y) :-
    (   mostrar_bitmap_si_existe(Ventana, 'logo.jpg', X, Y)
    ;   mostrar_bitmap_si_existe(Ventana, 'logo.jpeg', X, Y)
    ;   mostrar_bitmap_si_existe(Ventana, 'logo.bmp', X, Y)
    ;   mostrar_bitmap_si_existe(Ventana, 'logo.png', X, Y)
    ;   true
    ).

cerrar_ventana_principal_si_existe :-
    catch(
        (
            nb_getval(ventana_principal, Ventana),
            send(Ventana, destroy)
        ),
        _,
        true
    ).

texto_no_vacio('', 'No especificado') :- !.
texto_no_vacio(Texto, Texto).

prioridad_valor('Atencion baja', 1).
prioridad_valor('Atencion media', 2).
prioridad_valor('Atencion alta', 3).
prioridad_valor('Atencion critica', 4).

prioridad_mayor(Categorias, Mayor) :-
    findall(Valor-Nivel,
        (
            member(Categoria, Categorias),
            prioridad_categoria(Categoria, Nivel),
            prioridad_valor(Nivel, Valor)
        ),
        Pares),
    mayor_prioridad(Pares, _-Mayor).

mayor_prioridad([Par], Par).
mayor_prioridad([V1-N1, V2-_|Resto], Mayor) :-
    V1 >= V2, !,
    mayor_prioridad([V1-N1|Resto], Mayor).
mayor_prioridad([_, Par2|Resto], Mayor) :-
    mayor_prioridad([Par2|Resto], Mayor).

texto_sistemas([], 'Sistemas comprometidos: revision general').
texto_sistemas(Categorias, Texto) :-
    findall(Titulo,
        (
            member(Categoria, Categorias),
            categoria_visual(Categoria, _, Titulo, _)
        ),
        Titulos),
    atomic_list_concat(Titulos, ', ', Lista),
    atom_concat('Sistemas comprometidos: ', Lista, Texto).

lineas_reporte_categoria(Categoria, Lineas) :-
    categoria_visual(Categoria, _, Titulo, _),
    prioridad_categoria(Categoria, Prioridad),
    area_solucion(Categoria, Solucion),
    Lineas = [
        '========================================',
        Titulo,
        Prioridad,
        Solucion
    ].

reporte_diagnostico([], 'No se encontro una coincidencia exacta. Se recomienda una revision general en un taller especializado.').
reporte_diagnostico(Categorias, Reporte) :-
    categorias_lineas(Categorias, Lineas),
    atomic_list_concat(Lineas, '\n\n', Reporte).

categorias_lineas([], []).
categorias_lineas([Categoria|Resto], Lineas) :-
    lineas_reporte_categoria(Categoria, LineasCategoria),
    categorias_lineas(Resto, LineasResto),
    append(LineasCategoria, LineasResto, Lineas).

total_preguntas(Total) :-
    setof(Pregunta, Categoria^area_pregunta(Categoria, Pregunta), Lista),
    length(Lista, Total).

cantidad_respuestas(Total) :-
    findall(1, respuesta_historial(_, _, _), Lista),
    length(Lista, Total).

cantidad_positivas(Total) :-
    findall(1, respuesta_historial(_, _, si), Lista),
    length(Lista, Total).

cantidad_negativas(Total) :-
    findall(1, respuesta_historial(_, _, no), Lista),
    length(Lista, Total).

respuesta_nombre(si, 'Si').
respuesta_nombre(no, 'No').

recortar_texto(Texto, Maximo, Corto) :-
    atom_length(Texto, Largo),
    (   Largo =< Maximo
    ->  Corto = Texto
    ;   Base is Maximo - 3,
        sub_atom(Texto, 0, Base, _, Inicio),
        atom_concat(Inicio, '...', Corto)
    ).

tomar_primeros(0, _, []) :- !.
tomar_primeros(_, [], []).
tomar_primeros(N, [X|Xs], [X|Ys]) :-
    N > 0,
    N1 is N - 1,
    tomar_primeros(N1, Xs, Ys).

% ---------------------------------------------------------
% HELPERS DE UI
% ---------------------------------------------------------

panel_sombra(V, X, Y, W, H, Fondo, Borde) :-
    color_sombra(Sombra),
    new(CapaSombra, box(W, H)),
    send(CapaSombra, fill_pattern, colour(Sombra)),
    send(CapaSombra, colour, colour(Sombra)),
    send(V, display, CapaSombra, point(X + 8, Y + 10)),
    new(Panel, box(W, H)),
    send(Panel, fill_pattern, colour(Fondo)),
    send(Panel, colour, colour(Borde)),
    send(V, display, Panel, point(X, Y)).

panel_simple(V, X, Y, W, H, Fondo, Borde) :-
    new(Panel, box(W, H)),
    send(Panel, fill_pattern, colour(Fondo)),
    send(Panel, colour, colour(Borde)),
    send(V, display, Panel, point(X, Y)).

barra_acento(V, X, Y, W, Color) :-
    new(Barra, box(W, 6)),
    send(Barra, fill_pattern, colour(Color)),
    send(Barra, colour, colour(Color)),
    send(V, display, Barra, point(X, Y)).

texto_ui(V, Texto, X, Y, Estilo, Tamano, Color) :-
    new(Label, label(tmp, Texto)),
    send(Label, font, font(helvetica, Estilo, Tamano)),
    send(Label, colour, colour(Color)),
    send(V, display, Label, point(X, Y)).

tag_ui(V, Texto, X, Y, Fondo, Borde, ColorTexto) :-
    atom_length(Texto, Largo),
    Ancho is max(94, Largo * 8 + 24),
    panel_simple(V, X, Y, Ancho, 30, Fondo, Borde),
    texto_ui(V, Texto, X + 12, Y + 7, bold, 10, ColorTexto).

boton_ui(V, Texto, X, Y, Mensaje) :-
    new(Boton, button(Texto, Mensaje)),
    send(Boton, font, font(helvetica, bold, 11)),
    send(V, display, Boton, point(X, Y)).

editor_ui(V, X, Y, Columnas, Filas, TextoInicial, Editor) :-
    new(Editor, editor),
    send(Editor, font, font(screen, roman, 12)),
    send(Editor, editable, @off),
    send(Editor, size, size(Columnas, Filas)),
    send(Editor, insert, TextoInicial),
    send(V, display, Editor, point(X, Y)).

mostrar_aviso(Titulo, Mensaje) :-
    new(D, dialog(Titulo, size(360, 140))),
    send(D, background, colour(grey90)),
    send(D, append, new(L, label(msg, Mensaje))),
    send(L, font, font(helvetica, bold, 11)),
    send(D, append, button('Aceptar', message(D, destroy))),
    send(D, open_centered).

% ---------------------------------------------------------
% PANTALLA DE BIENVENIDA
% ---------------------------------------------------------

mostrar_login :-
    cerrar_ventana_principal_si_existe,
    new(D, dialog('Acceso al sistema', size(420, 240))),
    send(D, background, colour(grey90)),

    panel_simple(D, 18, 18, 380, 170, white, grey70),
    panel_simple(D, 18, 18, 380, 46, black, black),
    texto_ui(D, 'ACCESO AL SISTEMA', 38, 32, bold, 16, white),
    texto_ui(D, 'Usuario autorizado para recepcion de taller', 38, 50, roman, 9, grey80),

    send(D, append, new(U, text_item(usuario, 'admin'))),
    send(D, append, new(C, text_item(clave, ''))),
    send(U, length, 20),
    send(C, length, 20),
    send(D, display, U, point(42, 88)),
    send(D, display, C, point(42, 126)),

    boton_ui(D, 'Ingresar', 42, 170, message(@prolog, validar_login, D, U, C)),
    boton_ui(D, 'Salir', 150, 170, message(D, destroy)),
    send(D, open_centered).

validar_login(Dialogo, UsuarioItem, ClaveItem) :-
    get(UsuarioItem, selection, UsuarioSel),
    get(ClaveItem, selection, ClaveSel),
    atom_string(Usuario, UsuarioSel),
    atom_string(Clave, ClaveSel),
    (   credencial_admin(Usuario, Clave)
    ->  send(Dialogo, destroy),
        crear_interfaz_principal
    ;   mostrar_aviso('Acceso denegado', 'Usuario o clave incorrectos')
    ).

mostrar_bienvenida :-
    cerrar_ventana_principal_si_existe,
    new(S, dialog('Sistema Experto Automotriz', size(780, 420))),
    send(S, background, colour(grey90)),

    panel_simple(S, 28, 24, 724, 340, white, grey70),
    panel_simple(S, 28, 24, 724, 58, black, black),
    barra_acento(S, 28, 82, 724, orange),

    texto_ui(S, 'SISTEMA EXPERTO AUTOMOTRIZ', 52, 42, bold, 20, white),
    texto_ui(S, 'Diagnostico inicial de fallas', 52, 63, roman, 10, grey80),

    texto_ui(S, 'Inicio', 52, 114, bold, 16, black),
    texto_ui(S, 'El sistema realiza una revision guiada mediante preguntas de si y no.', 52, 148, roman, 11, grey40),
    texto_ui(S, 'Al finalizar muestra una falla probable y una recomendacion inicial.', 52, 172, roman, 11, grey40),

    texto_ui(S, 'Funciones', 52, 220, bold, 16, black),
    texto_ui(S, 'Diagnostico, historial, categorias, progreso y mantenimiento.', 52, 252, roman, 11, grey40),

    panel_simple(S, 470, 112, 248, 188, grey95, grey70),
    texto_ui(S, 'Sistemas revisados', 494, 136, bold, 13, black),
    texto_ui(S, 'Motor y aceite', 494, 168, roman, 11, black),
    texto_ui(S, 'Suspension y direccion', 494, 192, roman, 11, black),
    texto_ui(S, 'Sistema electrico y bateria', 494, 216, roman, 11, black),
    texto_ui(S, 'Frenos, audio, llantas y temperatura', 494, 240, roman, 11, black),
    texto_ui(S, 'Check engine y computadora', 494, 264, roman, 11, black),

    boton_ui(S, 'Ingresar', 52, 316,
             and(message(S, destroy), message(@prolog, crear_interfaz_principal))),
    boton_ui(S, 'Salir', 164, 316, message(S, destroy)),

    send(S, open_centered).

% ---------------------------------------------------------
% INTERFAZ PRINCIPAL
% ---------------------------------------------------------

crear_interfaz_principal :-
    cerrar_ventana_principal_si_existe,
    new(V, dialog('Sistema Experto Automotriz', size(1260, 800))),
    color_fondo(Fondo),
    send(V, background, colour(Fondo)),
    nb_setval(ventana_principal, V),

    dibujar_header(V),
    dibujar_sidebar(V),
    dibujar_panel_ficha(V),
    dibujar_panel_cobertura(V),
    dibujar_panel_resultado(V),
    dibujar_panel_progreso(V),
    dibujar_panel_historial(V),
    dibujar_footer(V),

    limpiar_panel_resultado,
    actualizar_ficha_ui,
    actualizar_metricas,
    actualizar_progreso,
    actualizar_historial_lateral,

    send(V, open_centered).

dibujar_header(V) :-
    panel_simple(V, 20, 20, 1210, 74, black, black),
    barra_acento(V, 20, 94, 1210, orange),
    texto_ui(V, 'DIAGNOSTICO DE FALLAS AUTOMOTRICES', 42, 42, bold, 21, white),
    texto_ui(V, 'Recepcion y revision inicial del vehiculo', 42, 66, roman, 10, grey80),
    tag_ui(V, 'MULTISISTEMA', 1010, 38, grey20, grey40, white),
    tag_ui(V, 'MODO TALLER', 1122, 38, grey20, grey40, white).

dibujar_sidebar(V) :-
    color_panel(Fondo),
    color_borde(Borde),
    panel_simple(V, 20, 120, 240, 650, Fondo, Borde),
    panel_simple(V, 20, 120, 240, 52, black, black),
    texto_ui(V, 'MENU', 42, 138, bold, 16, white),
    texto_ui(V, 'Acciones principales del servicio', 42, 174, roman, 9, grey40),

    boton_ui(V, 'Iniciar diagnostico', 42, 198, message(@prolog, ejecutar_diagnostico)),
    boton_ui(V, 'Ficha del vehiculo', 42, 238, message(@prolog, registrar_vehiculo)),
    boton_ui(V, 'Historial completo', 42, 278, message(@prolog, mostrar_historial)),
    boton_ui(V, 'Sistemas evaluados', 42, 318, message(@prolog, mostrar_areas_evaluadas)),
    boton_ui(V, 'Mantenimiento', 42, 358, message(@prolog, mostrar_mantenimiento)),
    boton_ui(V, 'Consejos', 42, 398, message(@prolog, mostrar_consejos)),
    boton_ui(V, 'Reiniciar', 42, 438, message(@prolog, reiniciar_interfaz)),
    boton_ui(V, 'Salir', 42, 478, message(V, destroy)),

    panel_simple(V, 36, 552, 208, 170, grey95, grey70),
    texto_ui(V, 'Resumen', 52, 544, bold, 12, black),

    new(Metrica1, label(metric1, '0 respuestas registradas')),
    send(Metrica1, font, font(helvetica, bold, 11)),
    send(Metrica1, colour, colour(orange)),
    send(V, display, Metrica1, point(52, 588)),

    new(Metrica2, label(metric2, '0 respuestas afirmativas')),
    send(Metrica2, font, font(helvetica, bold, 11)),
    send(Metrica2, colour, colour(darkgreen)),
    send(V, display, Metrica2, point(52, 618)),

    new(Metrica3, label(metric3, '0 respuestas negativas')),
    send(Metrica3, font, font(helvetica, bold, 11)),
    send(Metrica3, colour, colour(red)),
    send(V, display, Metrica3, point(52, 648)),

    texto_ui(V, 'Estado actualizado al terminar', 52, 682, roman, 10, grey40),
    texto_ui(V, 'el cuestionario.', 52, 700, roman, 10, grey40),

    nb_setval(metricas_sidebar, [Metrica1, Metrica2, Metrica3]).

dibujar_panel_ficha(V) :-
    color_panel(Fondo),
    color_borde(Borde),
    panel_simple(V, 280, 120, 650, 128, Fondo, Borde),
    panel_simple(V, 280, 120, 650, 46, black, black),
    texto_ui(V, 'ORDEN DE SERVICIO', 304, 136, bold, 16, white),

    new(F1, label(f1, 'Cliente: Pendiente')),
    send(F1, font, font(helvetica, bold, 11)),
    send(F1, colour, colour(black)),
    send(V, display, F1, point(304, 182)),

    new(F2, label(f2, 'Vehiculo: Vehiculo sin registrar')),
    send(F2, font, font(helvetica, roman, 11)),
    send(F2, colour, colour(black)),
    send(V, display, F2, point(304, 206)),

    new(F3, label(f3, 'Placa: ---')),
    send(F3, font, font(helvetica, roman, 11)),
    send(F3, colour, colour(grey40)),
    send(V, display, F3, point(620, 182)),

    new(F4, label(f4, 'Kilometraje: 0 km')),
    send(F4, font, font(helvetica, roman, 11)),
    send(F4, colour, colour(grey40)),
    send(V, display, F4, point(620, 206)),

    new(F5, label(f5, 'Observacion: Revision general')),
    send(F5, font, font(helvetica, roman, 10)),
    send(F5, colour, colour(grey40)),
    send(V, display, F5, point(304, 228)),

    boton_ui(V, 'Editar ficha', 800, 186, message(@prolog, registrar_vehiculo)),

    nb_setval(lbl_ficha_cliente, F1),
    nb_setval(lbl_ficha_vehiculo, F2),
    nb_setval(lbl_ficha_placa, F3),
    nb_setval(lbl_ficha_km, F4),
    nb_setval(lbl_ficha_obs, F5).

dibujar_panel_cobertura(V) :-
    color_panel(Fondo),
    color_borde(Borde),
    panel_simple(V, 950, 120, 280, 270, Fondo, Borde),
    panel_simple(V, 950, 120, 280, 46, black, black),

    texto_ui(V, 'SISTEMAS EVALUADOS', 972, 136, bold, 15, white),
    texto_ui(V, 'Revision completa por categorias', 972, 170, roman, 9, grey40),

    tarjeta_area(V, motor, 972, 196),
    tarjeta_area(V, suspension, 972, 232),
    tarjeta_area(V, electrico, 972, 268),
    tarjeta_area(V, frenos, 972, 304),
    tarjeta_area(V, computadora, 972, 340),
    tarjeta_area(V, sonido, 1096, 196),
    tarjeta_area(V, llantas, 1096, 232),
    tarjeta_area(V, refrigeracion, 1096, 268).

tarjeta_area(V, Categoria, X, Y) :-
    categoria_visual(Categoria, Tag, Titulo, Color),
    panel_simple(V, X, Y, 112, 28, grey95, grey70),
    panel_simple(V, X, Y, 8, 28, Color, Color),
    texto_ui(V, Tag, X + 16, Y + 4, bold, 9, Color),
    texto_ui(V, Titulo, X + 16, Y + 15, roman, 8, black).

dibujar_panel_resultado(V) :-
    color_panel(Fondo),
    color_borde(Borde),
    panel_simple(V, 280, 260, 650, 510, Fondo, Borde),
    panel_simple(V, 280, 260, 650, 46, black, black),

    texto_ui(V, 'RESULTADO DEL DIAGNOSTICO', 304, 276, bold, 16, white),

    new(Estado, label(estado, 'Estado: listo para iniciar')),
    send(Estado, font, font(helvetica, bold, 11)),
    send(Estado, colour, colour(grey40)),
    send(V, display, Estado, point(304, 324)),

    new(Sistema, label(sistema, 'Sistemas comprometidos: sin diagnostico')),
    send(Sistema, font, font(helvetica, bold, 11)),
    send(Sistema, colour, colour(black)),
    send(V, display, Sistema, point(304, 344)),

    new(Prioridad, label(prioridad, 'Prioridad: sin determinar')),
    send(Prioridad, font, font(helvetica, roman, 11)),
    send(Prioridad, colour, colour(grey40)),
    send(V, display, Prioridad, point(540, 344)),

    panel_simple(V, 304, 374, 602, 364, grey95, grey70),
    texto_ui(V, 'Informe tecnico preliminar', 324, 384, bold, 10, grey40),
    editor_ui(V, 322, 404, 67, 17, 'Aqui se mostrara el diagnostico preliminar del taller.', Resultado),

    nb_setval(lbl_estado, Estado),
    nb_setval(lbl_sistema, Sistema),
    nb_setval(lbl_prioridad, Prioridad),
    nb_setval(lbl_resultado, Resultado).

dibujar_panel_progreso(V) :-
    color_panel(Fondo),
    color_borde(Borde),
    panel_simple(V, 950, 410, 280, 134, Fondo, Borde),
    panel_simple(V, 950, 410, 280, 40, black, black),

    texto_ui(V, 'PROGRESO', 972, 424, bold, 15, white),

    new(ProgTexto, label(progreso, 'Preguntas respondidas: 0 de 0')),
    send(ProgTexto, font, font(helvetica, roman, 11)),
    send(ProgTexto, colour, colour(grey40)),
    send(V, display, ProgTexto, point(972, 468)),

    new(ProgExtra, label(progreso_extra, 'Cobertura: 0% del cuestionario')),
    send(ProgExtra, font, font(helvetica, roman, 10)),
    send(ProgExtra, colour, colour(grey40)),
    send(V, display, ProgExtra, point(972, 486)),

    panel_simple(V, 972, 510, 206, 24, grey80, grey70),
    new(Barra, box(1, 24)),
    send(Barra, fill_pattern, colour(blue)),
    send(Barra, colour, colour(blue)),
    send(V, display, Barra, point(972, 510)),

    nb_setval(lbl_progreso, ProgTexto),
    nb_setval(lbl_progreso_extra, ProgExtra),
    nb_setval(barra_progreso, Barra).

dibujar_panel_historial(V) :-
    color_panel(Fondo),
    color_borde(Borde),
    panel_simple(V, 950, 560, 280, 210, Fondo, Borde),
    panel_simple(V, 950, 560, 280, 40, black, black),

    texto_ui(V, 'ULTIMAS RESPUESTAS', 972, 574, bold, 14, white),

    texto_ui(V, 'Registro reciente de respuestas', 972, 608, roman, 9, grey40),
    editor_ui(V, 970, 628, 28, 7, 'Sin respuestas registradas aun.', Historial),
    nb_setval(preview_historial, Historial).

dibujar_footer(V) :-
    texto_ui(V, 'Sistema experto en Prolog', 24, 778, roman, 10, grey40).

% ---------------------------------------------------------
% ACTUALIZACION DE UI
% ---------------------------------------------------------

actualizar_ficha_ui :-
    catch(actualizar_ficha_ui_silencioso, _, true).

actualizar_ficha_ui_silencioso :-
    obtener_ficha_vehiculo(Cliente, Vehiculo, Placa, Kilometraje, Observacion),
    nb_getval(lbl_ficha_cliente, L1),
    nb_getval(lbl_ficha_vehiculo, L2),
    nb_getval(lbl_ficha_placa, L3),
    nb_getval(lbl_ficha_km, L4),
    nb_getval(lbl_ficha_obs, L5),
    format(atom(T1), 'Cliente: ~w', [Cliente]),
    format(atom(T2), 'Vehiculo: ~w', [Vehiculo]),
    format(atom(T3), 'Placa: ~w', [Placa]),
    format(atom(T4), 'Kilometraje: ~w', [Kilometraje]),
    format(atom(T5), 'Observacion: ~w', [Observacion]),
    send(L1, selection, T1),
    send(L2, selection, T2),
    send(L3, selection, T3),
    send(L4, selection, T4),
    send(L5, selection, T5).

establecer_estado_ui(Texto, Color) :-
    catch(
        (
            nb_getval(lbl_estado, Estado),
            send(Estado, selection, Texto),
            send(Estado, colour, colour(Color))
        ),
        _,
        true
    ).

limpiar_panel_resultado :-
    catch(
        (
            nb_getval(lbl_resultado, Resultado),
            send(Resultado, clear),
            send(Resultado, insert,
'Aqui se mostrara el diagnostico preliminar del taller.'),
            nb_getval(lbl_sistema, Sistema),
            nb_getval(lbl_prioridad, Prioridad),
            send(Sistema, selection, 'Sistemas comprometidos: sin diagnostico'),
            send(Prioridad, selection, 'Prioridad: sin determinar'),
            establecer_estado_ui('Estado: listo para iniciar', grey40)
        ),
        _,
        true
    ).

actualizar_resultado(Categorias, Texto) :-
    catch(
        (
            nb_getval(lbl_resultado, Resultado),
            nb_getval(lbl_sistema, Sistema),
            nb_getval(lbl_prioridad, Prioridad),
            send(Resultado, clear),
            send(Resultado, insert, Texto),
            texto_sistemas(Categorias, TSistema),
            prioridad_mayor(Categorias, Nivel),
            format(atom(TPrioridad), 'Prioridad: ~w', [Nivel]),
            send(Sistema, selection, TSistema),
            send(Prioridad, selection, TPrioridad),
            establecer_estado_ui('Estado: diagnostico completado', darkgreen)
        ),
        _,
        true
    ).
actualizar_resultado(_, Texto) :-
    catch(
        (
            nb_getval(lbl_resultado, Resultado),
            nb_getval(lbl_sistema, Sistema),
            nb_getval(lbl_prioridad, Prioridad),
            send(Resultado, clear),
            send(Resultado, insert, Texto),
            send(Sistema, selection, 'Sistemas comprometidos: revision general'),
            send(Prioridad, selection, 'Prioridad: sin determinar'),
            establecer_estado_ui('Estado: diagnostico completado', darkgreen)
        ),
        _,
        true
    ).

actualizar_metricas :-
    catch(actualizar_metricas_silencioso, _, true).

actualizar_metricas_silencioso :-
    nb_getval(metricas_sidebar, [M1, M2, M3]),
    cantidad_respuestas(Total),
    cantidad_positivas(Positivas),
    cantidad_negativas(Negativas),
    format(atom(T1), '~d respuestas registradas', [Total]),
    format(atom(T2), '~d respuestas afirmativas', [Positivas]),
    format(atom(T3), '~d respuestas negativas', [Negativas]),
    send(M1, selection, T1),
    send(M2, selection, T2),
    send(M3, selection, T3).

actualizar_progreso :-
    catch(actualizar_progreso_silencioso, _, true).

actualizar_progreso_silencioso :-
    nb_getval(lbl_progreso, Texto),
    nb_getval(lbl_progreso_extra, TextoExtra),
    nb_getval(barra_progreso, Barra),
    cantidad_respuestas(Respondidas),
    total_preguntas(Total),
    format(atom(Mensaje), 'Preguntas respondidas: ~d de ~d', [Respondidas, Total]),
    send(Texto, selection, Mensaje),
    (   Total =:= 0
    ->  Ancho is 1,
        PorcentajeEntero is 0
    ;   Porcentaje is Respondidas / Total,
        PorcentajeEntero is round(Porcentaje * 100),
        Ancho is max(1, round(Porcentaje * 206))
    ),
    format(atom(MensajeExtra), 'Cobertura: ~d%% del cuestionario', [PorcentajeEntero]),
    send(TextoExtra, selection, MensajeExtra),
    send(Barra, size, size(Ancho, 24)).

actualizar_historial_lateral :-
    catch(actualizar_historial_lateral_silencioso, _, true).

actualizar_historial_lateral_silencioso :-
    nb_getval(preview_historial, Historial),
    findall((Categoria, Pregunta, Respuesta), respuesta_historial(Categoria, Pregunta, Respuesta), Registros),
    reverse(Registros, Invertido),
    tomar_primeros(8, Invertido, Ultimos),
    construir_lineas_preview(Ultimos, Lineas),
    completar_lineas_preview(Lineas, Completas),
    atomic_list_concat(Completas, '\n', TextoHistorial),
    send(Historial, clear),
    send(Historial, insert, TextoHistorial).

construir_lineas_preview([], []).
construir_lineas_preview([(Categoria, Pregunta, Respuesta)|Resto], [Linea|Lineas]) :-
    categoria_visual(Categoria, Tag, _, _),
    respuesta_nombre(Respuesta, Nombre),
    recortar_texto(Pregunta, 42, Corto),
    format(atom(Linea), '[~w] ~w - ~w', [Tag, Nombre, Corto]),
    construir_lineas_preview(Resto, Lineas).

completar_lineas_preview([], [
    'Sin respuestas registradas aun.'
]) :- !.
completar_lineas_preview(Lineas, Lineas).

actualizar_todo_ui :-
    actualizar_metricas,
    actualizar_progreso,
    actualizar_historial_lateral.

% ---------------------------------------------------------
% ACCIONES PRINCIPALES
% ---------------------------------------------------------

reiniciar_sistema :-
    limpiar_respuestas,
    limpiar_historial,
    actualizar_ficha_ui,
    actualizar_todo_ui.

reiniciar_interfaz :-
    reiniciar_sistema,
    limpiar_panel_resultado.

ejecutar_diagnostico :-
    reiniciar_sistema,
    establecer_estado_ui('Estado: cuestionario en curso', orange),
    diagnostico(Categorias, Resultado),
    actualizar_resultado(Categorias, Resultado),
    actualizar_todo_ui.

% ---------------------------------------------------------
% DIAGNOSTICO
% ---------------------------------------------------------

diagnostico(CategoriasDetectadas, Resultado) :-
    orden_categorias(Categorias),
    diagnostico_por_lista(Categorias, CategoriasDetectadas),
    reporte_diagnostico(CategoriasDetectadas, Resultado).

diagnostico_por_lista([], []).
diagnostico_por_lista([Categoria|Resto], Detectadas) :-
    diagnostico_por_lista(Resto, DetectadasResto),
    (   categoria_cumple(Categoria)
    ->  Detectadas = [Categoria|DetectadasResto]
    ;   Detectadas = DetectadasResto
    ).

categoria_cumple(Categoria) :-
    findall(Pregunta, area_pregunta(Categoria, Pregunta), Preguntas),
    responder_preguntas(Categoria, Preguntas).

responder_preguntas(_, []).
responder_preguntas(Categoria, [Pregunta|Resto]) :-
    pregunta(Categoria, Pregunta),
    responder_preguntas(Categoria, Resto).

pregunta(_, Texto) :-
    si(Texto), !.
pregunta(_, Texto) :-
    no(Texto), !,
    fail.
pregunta(Categoria, Texto) :-
    preguntar(Categoria, Texto).

preguntar(Categoria, Texto) :-
    cantidad_respuestas(Respondidas),
    total_preguntas(Total),
    Numero is Respondidas + 1,
    categoria_visual(Categoria, Tag, Titulo, Color),
    new(D, dialog('Cuestionario experto', size(780, 390))),
    send(D, background, colour(grey90)),

    panel_sombra(D, 24, 24, 732, 318, white, grey70),
    barra_acento(D, 24, 24, 732, Color),

    texto_ui(D, 'Cuestionario en curso', 52, 54, bold, 18, black),
    texto_ui(D, 'Responde segun los sintomas reales del vehiculo.', 52, 84, roman, 11, grey40),
    tag_ui(D, Tag, 52, 122, grey95, grey70, Color),
    tag_ui(D, Titulo, 152, 122, grey95, grey70, black),

    format(atom(Paso), 'Pregunta ~d de ~d', [Numero, Total]),
    texto_ui(D, Paso, 600, 126, bold, 10, grey40),

    panel_simple(D, 52, 162, 640, 22, grey80, grey70),
    (   Total =:= 0
    ->  Ancho is 1
    ;   Progreso is Respondidas / Total,
        Ancho is max(1, round(Progreso * 640))
    ),
    panel_simple(D, 52, 162, Ancho, 22, Color, Color),

    panel_simple(D, 52, 208, 676, 72, grey95, grey70),
    new(PreguntaLabel, label(pregunta, Texto)),
    send(PreguntaLabel, font, font(screen, roman, 14)),
    send(PreguntaLabel, colour, colour(black)),
    send(PreguntaLabel, width, 72),
    send(D, display, PreguntaLabel, point(72, 228)),

    boton_ui(D, 'Si', 52, 306, message(D, return, si)),
    boton_ui(D, 'No', 140, 306, message(D, return, no)),

    send(D, open_centered),
    get(D, confirm, Respuesta),
    send(D, destroy),

    procesar_respuesta(Categoria, Texto, Respuesta).

procesar_respuesta(Categoria, Texto, si) :-
    assertz(si(Texto)),
    agregar_historial(Categoria, Texto, si),
    actualizar_todo_ui.
procesar_respuesta(Categoria, Texto, _) :-
    assertz(no(Texto)),
    agregar_historial(Categoria, Texto, no),
    actualizar_todo_ui,
    fail.

% ---------------------------------------------------------
% HISTORIAL Y VENTANAS AUXILIARES
% ---------------------------------------------------------

registrar_vehiculo :-
    obtener_ficha_vehiculo(Cliente0, Vehiculo0, Placa0, Kilometraje0, Observacion0),
    new(D, dialog('Ficha del vehiculo', size(520, 320))),
    send(D, background, colour(grey90)),
    send(D, append, new(T1, label(t1, 'Registro del vehiculo'))),
    send(T1, font, font(helvetica, bold, 15)),

    send(D, append, new(ICliente, text_item(cliente, Cliente0))),
    send(D, append, new(IVehiculo, text_item(vehiculo, Vehiculo0))),
    send(D, append, new(IPlaca, text_item(placa, Placa0))),
    send(D, append, new(IKilometraje, text_item(kilometraje, Kilometraje0))),
    send(D, append, new(IObs, text_item(observacion, Observacion0))),

    send(D, append, new(BGuardar, button('Guardar', message(D, return, guardar)))),
    send(D, append, button('Cancelar', message(D, return, cancelar))),
    send(D, default_button, BGuardar),
    send(D, open_centered),
    get(D, confirm, Respuesta),
    (   Respuesta == guardar
    ->  get(ICliente, selection, ClienteSel),
        get(IVehiculo, selection, VehiculoSel),
        get(IPlaca, selection, PlacaSel),
        get(IKilometraje, selection, KilometrajeSel),
        get(IObs, selection, ObsSel),
        atom_string(ClienteTmp, ClienteSel),
        atom_string(VehiculoTmp, VehiculoSel),
        atom_string(PlacaTmp, PlacaSel),
        atom_string(KmTmp, KilometrajeSel),
        atom_string(ObsTmp, ObsSel),
        texto_no_vacio(ClienteTmp, Cliente),
        texto_no_vacio(VehiculoTmp, Vehiculo),
        texto_no_vacio(PlacaTmp, Placa),
        texto_no_vacio(KmTmp, Kilometraje),
        texto_no_vacio(ObsTmp, Observacion),
        guardar_ficha_vehiculo(Cliente, Vehiculo, Placa, Kilometraje, Observacion),
        actualizar_ficha_ui
    ;   true
    ),
    send(D, destroy).

agregar_historial(Categoria, Pregunta, Respuesta) :-
    assertz(respuesta_historial(Categoria, Pregunta, Respuesta)).

limpiar_historial :-
    retractall(respuesta_historial(_, _, _)).

mostrar_historial :-
    findall(Linea, linea_historial(Linea), Lineas0),
    (   Lineas0 = []
    ->  Lineas = ['Aun no hay respuestas registradas.']
    ;   Lineas = Lineas0
    ),
    mostrar_popup_informativo(
        'Historial completo',
        'Registro de preguntas contestadas durante el ultimo diagnostico.',
        Lineas
    ).

linea_historial(Linea) :-
    respuesta_historial(Categoria, Pregunta, Respuesta),
    categoria_visual(Categoria, Tag, _, _),
    respuesta_nombre(Respuesta, Nombre),
    format(atom(Linea), '[~w] ~w -> ~w', [Tag, Nombre, Pregunta]).

mostrar_areas_evaluadas :-
    findall(Linea, linea_area(Linea), Lineas),
    mostrar_popup_informativo(
        'Areas evaluadas',
        'Cobertura mecanica incluida en esta version del sistema experto.',
        Lineas
    ).

linea_area(Linea) :-
    categoria_visual(_, Tag, Titulo, _),
    format(atom(Linea), '[~w] ~w', [Tag, Titulo]).

mostrar_mantenimiento :-
    mostrar_popup_informativo(
        'Mantenimiento preventivo',
        'Recomendaciones basicas para prevenir fallas frecuentes.',
        [
            '- Revisa aceite y filtro segun kilometraje.',
            '- Controla presion y desgaste de llantas.',
            '- Verifica liquido de frenos y respuesta del pedal.',
            '- Limpia bornes y revisa la salud de la bateria.',
            '- Vigila temperatura del motor y nivel de refrigerante.',
            '- Escanea el vehiculo si aparece check engine.',
            '- Atiende vibraciones de direccion o suspension a tiempo.',
            '- Lleva un registro basico de servicios realizados.'
        ]
    ).

mostrar_consejos :-
    mostrar_popup_informativo(
        'Consejos de uso',
        'Buenas practicas para que el cuestionario entregue una orientacion mas util.',
        [
            '- Responde con base en sintomas reales y recientes.',
            '- Si no estas seguro de una condicion, responde no.',
            '- El sistema orienta, pero no sustituye una revision profesional.',
            '- Si el vehiculo presenta fallas criticas, evita seguir conduciendo.',
            '- Puedes ampliar reglas o categorias para hacer el sistema mas completo.'
        ]
    ).

mostrar_popup_informativo(Titulo, Subtitulo, Lineas) :-
    length(Lineas, Cantidad),
    Alto is min(860, max(360, 200 + Cantidad * 24)),
    new(D, dialog(Titulo, size(920, Alto))),
    send(D, background, colour(grey90)),

    TarjetaAlto is Alto - 52,
    panel_sombra(D, 24, 20, 872, TarjetaAlto, white, grey70),
    barra_acento(D, 24, 20, 872, darkgreen),

    texto_ui(D, Titulo, 52, 48, bold, 22, black),
    texto_ui(D, Subtitulo, 52, 82, roman, 11, grey40),
    mostrar_lineas_popup(D, Lineas, 52, 126),

    BotonY is Alto - 64,
    boton_ui(D, 'Cerrar', 52, BotonY, message(D, destroy)),

    send(D, open_centered).

mostrar_lineas_popup(_, [], _, _).
mostrar_lineas_popup(D, [Linea|Resto], X, Y) :-
    new(L, label(info, Linea)),
    send(L, font, font(helvetica, roman, 11)),
    send(L, colour, colour(black)),
    send(D, display, L, point(X, Y)),
    Y1 is Y + 24,
    mostrar_lineas_popup(D, Resto, X, Y1).

% ---------------------------------------------------------
% LIMPIEZA DEL MOTOR DE RESPUESTAS
% ---------------------------------------------------------

limpiar_respuestas :-
    retractall(si(_)),
    retractall(no(_)).
