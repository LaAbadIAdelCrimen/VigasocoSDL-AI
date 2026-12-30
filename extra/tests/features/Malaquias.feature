#language: en
# Dia IV, nona: Guillermo pasa a Malaquias y entra en la biblioteca.
# La partida es sesion12-dia4-frente-malaquias-25: Guillermo esta en la sala
# anterior y Malaquias en su mesa (55,56), sin haber salido a cerrar el paso.
# Contiene destripes. Vale para lib y para http:
#   behave Malaquias.feature
#   behave -D interfaz=http Malaquias.feature
# Un paso del juego son unos 120 ms; avanzar una casilla cuesta dos.

Feature: Malaquias guarda la subida a la biblioteca

Scenario: Malaquias esta en su mesa antes de entrar en su sala
	Given una conexion a la interfaz
	When cargo una partida:
"""
4// dia
4// momentoDia
0// duracionMomentoDia
4// oldMomentoDia
0// avanzarMomentoDia
25// obsequium
0// haFracasado
0// investigacionCompleta
4096// bonus
239// mascaraPuertas
1// espejoCerrado
0// numeroRomano
103444// despDatosAlturaEspejo
123468// despBloqueEspejo
0// seAcabaLaNoche
0// haAmanecido
0// usandoLampara
0// lamparaDesaparecida
0// tiempoUsoLampara
0// cambioEstadoLampara
0// cntTiempoAOscuras
0// cntLeeLibroSinGuantes
0// pergaminoGuardado
241// numeroAleatorio
1// hayMovimiento
1// cntMovimiento
0// numPersonajeCamara
0// opcionPersonajeCamara
// SPRITE 0
1// esVisible
// SPRITE 1
1// esVisible
// SPRITE 2
1// esVisible
// SPRITE 3
0// esVisible
// SPRITE 4
0// esVisible
// SPRITE 5
0// esVisible
// SPRITE 6
0// esVisible
// SPRITE 7
0// esVisible
// SPRITE 8
0// esVisible
// SPRITE 9
0// esVisible
// SPRITE 10
0// esVisible
// SPRITE 11
0// esVisible
// SPRITE 12
0// esVisible
// SPRITE 13
0// esVisible
// SPRITE 14
0// esVisible
// SPRITE 15
0// esVisible
// SPRITE 16
0// esVisible
// SPRITE 17
0// esVisible
// SPRITE 18
0// esVisible
// SPRITE 19
0// esVisible
// SPRITE 20
0// esVisible
// SPRITE 21
1// esVisible
// SPRITE 22
0// esVisible
// SPRITE 23
0// esVisible
// SPRITE 24
0// esVisible
// SPRITE 25
0// esVisible
// GUILLERMO
3// posOrientacion
44// posX
48// posY
15// altura
0// estado
0// contadorAnimacion
0// bajando
3// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
0// puedeQuitarObjetos
0// objetos
252// mascaraObjetos
0// contadorObjetos
8// permisosPuertas
8// numFotogramas
2// incrPosY
// ADSO
3// posOrientacion
44// posX
45// posY
15// altura
7// estado
1// contadorAnimacion
0// bajando
3// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-32// despY
32// valorPosicion
0// puedeQuitarObjetos
1// objetos
3// mascaraObjetos
0// contadorObjetos
8// permisosPuertas
8// numFotogramas
60// mascarasPuertasBusqueda
-1// aDondeVa
1// aDondeHaLlegado
7// oldEstado
2// movimientosFrustados
21// cntParaDormir
// MALAQUIAS
1// posOrientacion
55// posX
56// posY
15// altura
0// estado
0// contadorAnimacion
0// bajando
1// orientacion
0// enDesnivel
0// giradoEnDesnivel
0// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
0// puedeQuitarObjetos
0// objetos
0// mascaraObjetos
0// contadorObjetos
31// permisosPuertas
8// numFotogramas
63// mascarasPuertasBusqueda
2// aDondeVa
2// aDondeHaLlegado
0// estaMuerto
192// estado2
0// contadorEnScriptorium
// ABAD
2// posOrientacion
142// posX
57// posY
4// altura
16// estado
0// contadorAnimacion
0// bajando
2// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
1// puedeQuitarObjetos
0// objetos
16// mascaraObjetos
0// contadorObjetos
25// permisosPuertas
8// numFotogramas
63// mascarasPuertasBusqueda
2// aDondeVa
4// aDondeHaLlegado
0// contador
17// numFrase
1// guillermoBienColocado
0// lleganLosMonjes
0// guillermoHaCogidoElPergamino
// BERENGARIO
2// posOrientacion
0// posX
0// posY
0// altura
6// estado
2// contadorAnimacion
0// bajando
2// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
0// puedeQuitarObjetos
0// objetos
128// mascaraObjetos
0// contadorObjetos
31// permisosPuertas
8// numFotogramas
63// mascarasPuertasBusqueda
4// aDondeVa
3// aDondeHaLlegado
1// encapuchado
24// estado2
0// estaVivo
12// contadorPergamino
// SEVERINO
1// posOrientacion
132// posX
66// posY
4// altura
6// estado
0// contadorAnimacion
0// bajando
1// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
0// puedeQuitarObjetos
0// objetos
0// mascaraObjetos
0// contadorObjetos
12// permisosPuertas
8// numFotogramas
47// mascarasPuertasBusqueda
3// aDondeVa
2// aDondeHaLlegado
1// estaVivo
// JORGE
0// posOrientacion
0// posX
0// posY
0// altura
0// estado
0// contadorAnimacion
0// bajando
0// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
0// puedeQuitarObjetos
128// objetos
0// mascaraObjetos
0// contadorObjetos
31// permisosPuertas
8// numFotogramas
63// mascarasPuertasBusqueda
0// aDondeVa
0// aDondeHaLlegado
0// estaActivo
0// contadorHuida
// BERNARDO
3// posOrientacion
75// posX
96// posY
-1// altura
0// estado
2// contadorAnimacion
1// bajando
3// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
1// puedeQuitarObjetos
0// objetos
16// mascaraObjetos
0// contadorObjetos
31// permisosPuertas
8// numFotogramas
63// mascarasPuertasBusqueda
-4// aDondeVa
1// aDondeHaLlegado
1// estaEnLaAbadia
// PUERTA 0
1// posOrientacion
97// posX
55// posY
2// altura
1// identificador
0// estaAbierta
1// haciaDentro
0// estaFija
0// hayQueRedibujar
// PUERTA 1
2// posOrientacion
183// posX
30// posY
2// altura
2// identificador
0// estaAbierta
1// haciaDentro
0// estaFija
0// hayQueRedibujar
// PUERTA 2
0// posOrientacion
102// posX
95// posY
2// altura
4// identificador
0// estaAbierta
0// haciaDentro
0// estaFija
0// hayQueRedibujar
// PUERTA 3
3// posOrientacion
158// posX
40// posY
2// altura
8// identificador
0// estaAbierta
1// haciaDentro
0// estaFija
0// hayQueRedibujar
// PUERTA 4
3// posOrientacion
126// posX
38// posY
2// altura
16// identificador
0// estaAbierta
0// haciaDentro
0// estaFija
0// hayQueRedibujar
// PUERTA 5
2// posOrientacion
96// posX
118// posY
0// altura
0// identificador
1// estaAbierta
1// haciaDentro
1// estaFija
0// hayQueRedibujar
// PUERTA 6
2// posOrientacion
96// posX
123// posY
0// altura
0// identificador
1// estaAbierta
0// haciaDentro
1// estaFija
0// hayQueRedibujar
// OBJETO 0
0// posOrientacion
15// posX
46// posY
0// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 1
0// posOrientacion
107// posX
85// posY
6// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 2
0// posOrientacion
0// posX
0// posY
0// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 3
2// posOrientacion
81// posX
113// posY
0// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 4
0// posOrientacion
0// posX
0// posY
0// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 5
0// posOrientacion
0// posX
0// posY
0// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 6
0// posOrientacion
53// posX
53// posY
19// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 7
0// posOrientacion
90// posX
42// posY
4// altura
0// seEstaCogiendo
1// seHaCogido
1// numPersonaje
"""
	When avanzo "2" pasos
	And giro a la izquierda
	Then los valores iniciales son correctos:
	  | dia | haFracasado | momentoDia | numPantalla | obsequium | planta |
	  |  4  |   False     |     4      |     67      |    25     |   1    |
	And la lista de "Personajes" tiene "3" elementos
	And los valores de los "Personajes" son correctos:
	  | altura | id | nombre | objetos | orientacion | posX | posY |
	  | 15 | 0 | Guillermo | 0 | 0 | 44 | 50 |
	  | 15 | 1 | Adso | 1 | __DO_NOT_CHECK__ | 44 | 48 |
	  | 15 | 2 | Malaquias | __DO_NOT_CHECK__ | __DO_NOT_CHECK__ | 55 | 56 |

Scenario: Carrera sin parar, Guillermo pasa delante de Malaquias
	Given una conexion a la interfaz
	When cargo una partida:
"""
4// dia
4// momentoDia
0// duracionMomentoDia
4// oldMomentoDia
0// avanzarMomentoDia
25// obsequium
0// haFracasado
0// investigacionCompleta
4096// bonus
239// mascaraPuertas
1// espejoCerrado
0// numeroRomano
103444// despDatosAlturaEspejo
123468// despBloqueEspejo
0// seAcabaLaNoche
0// haAmanecido
0// usandoLampara
0// lamparaDesaparecida
0// tiempoUsoLampara
0// cambioEstadoLampara
0// cntTiempoAOscuras
0// cntLeeLibroSinGuantes
0// pergaminoGuardado
241// numeroAleatorio
1// hayMovimiento
1// cntMovimiento
0// numPersonajeCamara
0// opcionPersonajeCamara
// SPRITE 0
1// esVisible
// SPRITE 1
1// esVisible
// SPRITE 2
1// esVisible
// SPRITE 3
0// esVisible
// SPRITE 4
0// esVisible
// SPRITE 5
0// esVisible
// SPRITE 6
0// esVisible
// SPRITE 7
0// esVisible
// SPRITE 8
0// esVisible
// SPRITE 9
0// esVisible
// SPRITE 10
0// esVisible
// SPRITE 11
0// esVisible
// SPRITE 12
0// esVisible
// SPRITE 13
0// esVisible
// SPRITE 14
0// esVisible
// SPRITE 15
0// esVisible
// SPRITE 16
0// esVisible
// SPRITE 17
0// esVisible
// SPRITE 18
0// esVisible
// SPRITE 19
0// esVisible
// SPRITE 20
0// esVisible
// SPRITE 21
1// esVisible
// SPRITE 22
0// esVisible
// SPRITE 23
0// esVisible
// SPRITE 24
0// esVisible
// SPRITE 25
0// esVisible
// GUILLERMO
3// posOrientacion
44// posX
48// posY
15// altura
0// estado
0// contadorAnimacion
0// bajando
3// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
0// puedeQuitarObjetos
0// objetos
252// mascaraObjetos
0// contadorObjetos
8// permisosPuertas
8// numFotogramas
2// incrPosY
// ADSO
3// posOrientacion
44// posX
45// posY
15// altura
7// estado
1// contadorAnimacion
0// bajando
3// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-32// despY
32// valorPosicion
0// puedeQuitarObjetos
1// objetos
3// mascaraObjetos
0// contadorObjetos
8// permisosPuertas
8// numFotogramas
60// mascarasPuertasBusqueda
-1// aDondeVa
1// aDondeHaLlegado
7// oldEstado
2// movimientosFrustados
21// cntParaDormir
// MALAQUIAS
1// posOrientacion
55// posX
56// posY
15// altura
0// estado
0// contadorAnimacion
0// bajando
1// orientacion
0// enDesnivel
0// giradoEnDesnivel
0// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
0// puedeQuitarObjetos
0// objetos
0// mascaraObjetos
0// contadorObjetos
31// permisosPuertas
8// numFotogramas
63// mascarasPuertasBusqueda
2// aDondeVa
2// aDondeHaLlegado
0// estaMuerto
192// estado2
0// contadorEnScriptorium
// ABAD
2// posOrientacion
142// posX
57// posY
4// altura
16// estado
0// contadorAnimacion
0// bajando
2// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
1// puedeQuitarObjetos
0// objetos
16// mascaraObjetos
0// contadorObjetos
25// permisosPuertas
8// numFotogramas
63// mascarasPuertasBusqueda
2// aDondeVa
4// aDondeHaLlegado
0// contador
17// numFrase
1// guillermoBienColocado
0// lleganLosMonjes
0// guillermoHaCogidoElPergamino
// BERENGARIO
2// posOrientacion
0// posX
0// posY
0// altura
6// estado
2// contadorAnimacion
0// bajando
2// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
0// puedeQuitarObjetos
0// objetos
128// mascaraObjetos
0// contadorObjetos
31// permisosPuertas
8// numFotogramas
63// mascarasPuertasBusqueda
4// aDondeVa
3// aDondeHaLlegado
1// encapuchado
24// estado2
0// estaVivo
12// contadorPergamino
// SEVERINO
1// posOrientacion
132// posX
66// posY
4// altura
6// estado
0// contadorAnimacion
0// bajando
1// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
0// puedeQuitarObjetos
0// objetos
0// mascaraObjetos
0// contadorObjetos
12// permisosPuertas
8// numFotogramas
47// mascarasPuertasBusqueda
3// aDondeVa
2// aDondeHaLlegado
1// estaVivo
// JORGE
0// posOrientacion
0// posX
0// posY
0// altura
0// estado
0// contadorAnimacion
0// bajando
0// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
0// puedeQuitarObjetos
128// objetos
0// mascaraObjetos
0// contadorObjetos
31// permisosPuertas
8// numFotogramas
63// mascarasPuertasBusqueda
0// aDondeVa
0// aDondeHaLlegado
0// estaActivo
0// contadorHuida
// BERNARDO
3// posOrientacion
75// posX
96// posY
-1// altura
0// estado
2// contadorAnimacion
1// bajando
3// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
1// puedeQuitarObjetos
0// objetos
16// mascaraObjetos
0// contadorObjetos
31// permisosPuertas
8// numFotogramas
63// mascarasPuertasBusqueda
-4// aDondeVa
1// aDondeHaLlegado
1// estaEnLaAbadia
// PUERTA 0
1// posOrientacion
97// posX
55// posY
2// altura
1// identificador
0// estaAbierta
1// haciaDentro
0// estaFija
0// hayQueRedibujar
// PUERTA 1
2// posOrientacion
183// posX
30// posY
2// altura
2// identificador
0// estaAbierta
1// haciaDentro
0// estaFija
0// hayQueRedibujar
// PUERTA 2
0// posOrientacion
102// posX
95// posY
2// altura
4// identificador
0// estaAbierta
0// haciaDentro
0// estaFija
0// hayQueRedibujar
// PUERTA 3
3// posOrientacion
158// posX
40// posY
2// altura
8// identificador
0// estaAbierta
1// haciaDentro
0// estaFija
0// hayQueRedibujar
// PUERTA 4
3// posOrientacion
126// posX
38// posY
2// altura
16// identificador
0// estaAbierta
0// haciaDentro
0// estaFija
0// hayQueRedibujar
// PUERTA 5
2// posOrientacion
96// posX
118// posY
0// altura
0// identificador
1// estaAbierta
1// haciaDentro
1// estaFija
0// hayQueRedibujar
// PUERTA 6
2// posOrientacion
96// posX
123// posY
0// altura
0// identificador
1// estaAbierta
0// haciaDentro
1// estaFija
0// hayQueRedibujar
// OBJETO 0
0// posOrientacion
15// posX
46// posY
0// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 1
0// posOrientacion
107// posX
85// posY
6// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 2
0// posOrientacion
0// posX
0// posY
0// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 3
2// posOrientacion
81// posX
113// posY
0// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 4
0// posOrientacion
0// posX
0// posY
0// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 5
0// posOrientacion
0// posX
0// posY
0// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 6
0// posOrientacion
53// posX
53// posY
19// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 7
0// posOrientacion
90// posX
42// posY
4// altura
0// seEstaCogiendo
1// seHaCogido
1// numPersonaje
"""
	When avanzo "2" pasos
	And giro a la izquierda
	And avanzo "13" pasos
	And giro a la derecha
	And avanzo "1" pasos
	And no hago nada
	And giro a la izquierda
	And avanzo "6" pasos
	And espero "3" iteraciones
	Then los valores iniciales son correctos:
	  | dia | haFracasado | momentoDia | numPantalla | obsequium | planta |
	  |  4  |   False     |     4      |     71      |    25     |   1    |
	And la lista de "Personajes" tiene "3" elementos
	And los valores de los "Personajes" son correctos:
	  | altura | id | nombre | objetos | orientacion | posX | posY |
	  | 15 | 0 | Guillermo | 0 | 0 | 63 | 51 |
	  | 15 | 1 | Adso | 1 | __DO_NOT_CHECK__ | 61 | 51 |
	  | 15 | 2 | Malaquias | __DO_NOT_CHECK__ | __DO_NOT_CHECK__ | 58 | 53 |

Scenario: La misma carrera llega hasta la biblioteca
	Given una conexion a la interfaz
	When cargo una partida:
"""
4// dia
4// momentoDia
0// duracionMomentoDia
4// oldMomentoDia
0// avanzarMomentoDia
25// obsequium
0// haFracasado
0// investigacionCompleta
4096// bonus
239// mascaraPuertas
1// espejoCerrado
0// numeroRomano
103444// despDatosAlturaEspejo
123468// despBloqueEspejo
0// seAcabaLaNoche
0// haAmanecido
0// usandoLampara
0// lamparaDesaparecida
0// tiempoUsoLampara
0// cambioEstadoLampara
0// cntTiempoAOscuras
0// cntLeeLibroSinGuantes
0// pergaminoGuardado
241// numeroAleatorio
1// hayMovimiento
1// cntMovimiento
0// numPersonajeCamara
0// opcionPersonajeCamara
// SPRITE 0
1// esVisible
// SPRITE 1
1// esVisible
// SPRITE 2
1// esVisible
// SPRITE 3
0// esVisible
// SPRITE 4
0// esVisible
// SPRITE 5
0// esVisible
// SPRITE 6
0// esVisible
// SPRITE 7
0// esVisible
// SPRITE 8
0// esVisible
// SPRITE 9
0// esVisible
// SPRITE 10
0// esVisible
// SPRITE 11
0// esVisible
// SPRITE 12
0// esVisible
// SPRITE 13
0// esVisible
// SPRITE 14
0// esVisible
// SPRITE 15
0// esVisible
// SPRITE 16
0// esVisible
// SPRITE 17
0// esVisible
// SPRITE 18
0// esVisible
// SPRITE 19
0// esVisible
// SPRITE 20
0// esVisible
// SPRITE 21
1// esVisible
// SPRITE 22
0// esVisible
// SPRITE 23
0// esVisible
// SPRITE 24
0// esVisible
// SPRITE 25
0// esVisible
// GUILLERMO
3// posOrientacion
44// posX
48// posY
15// altura
0// estado
0// contadorAnimacion
0// bajando
3// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
0// puedeQuitarObjetos
0// objetos
252// mascaraObjetos
0// contadorObjetos
8// permisosPuertas
8// numFotogramas
2// incrPosY
// ADSO
3// posOrientacion
44// posX
45// posY
15// altura
7// estado
1// contadorAnimacion
0// bajando
3// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-32// despY
32// valorPosicion
0// puedeQuitarObjetos
1// objetos
3// mascaraObjetos
0// contadorObjetos
8// permisosPuertas
8// numFotogramas
60// mascarasPuertasBusqueda
-1// aDondeVa
1// aDondeHaLlegado
7// oldEstado
2// movimientosFrustados
21// cntParaDormir
// MALAQUIAS
1// posOrientacion
55// posX
56// posY
15// altura
0// estado
0// contadorAnimacion
0// bajando
1// orientacion
0// enDesnivel
0// giradoEnDesnivel
0// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
0// puedeQuitarObjetos
0// objetos
0// mascaraObjetos
0// contadorObjetos
31// permisosPuertas
8// numFotogramas
63// mascarasPuertasBusqueda
2// aDondeVa
2// aDondeHaLlegado
0// estaMuerto
192// estado2
0// contadorEnScriptorium
// ABAD
2// posOrientacion
142// posX
57// posY
4// altura
16// estado
0// contadorAnimacion
0// bajando
2// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
1// puedeQuitarObjetos
0// objetos
16// mascaraObjetos
0// contadorObjetos
25// permisosPuertas
8// numFotogramas
63// mascarasPuertasBusqueda
2// aDondeVa
4// aDondeHaLlegado
0// contador
17// numFrase
1// guillermoBienColocado
0// lleganLosMonjes
0// guillermoHaCogidoElPergamino
// BERENGARIO
2// posOrientacion
0// posX
0// posY
0// altura
6// estado
2// contadorAnimacion
0// bajando
2// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
0// puedeQuitarObjetos
0// objetos
128// mascaraObjetos
0// contadorObjetos
31// permisosPuertas
8// numFotogramas
63// mascarasPuertasBusqueda
4// aDondeVa
3// aDondeHaLlegado
1// encapuchado
24// estado2
0// estaVivo
12// contadorPergamino
// SEVERINO
1// posOrientacion
132// posX
66// posY
4// altura
6// estado
0// contadorAnimacion
0// bajando
1// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
0// puedeQuitarObjetos
0// objetos
0// mascaraObjetos
0// contadorObjetos
12// permisosPuertas
8// numFotogramas
47// mascarasPuertasBusqueda
3// aDondeVa
2// aDondeHaLlegado
1// estaVivo
// JORGE
0// posOrientacion
0// posX
0// posY
0// altura
0// estado
0// contadorAnimacion
0// bajando
0// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
0// puedeQuitarObjetos
128// objetos
0// mascaraObjetos
0// contadorObjetos
31// permisosPuertas
8// numFotogramas
63// mascarasPuertasBusqueda
0// aDondeVa
0// aDondeHaLlegado
0// estaActivo
0// contadorHuida
// BERNARDO
3// posOrientacion
75// posX
96// posY
-1// altura
0// estado
2// contadorAnimacion
1// bajando
3// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
1// puedeQuitarObjetos
0// objetos
16// mascaraObjetos
0// contadorObjetos
31// permisosPuertas
8// numFotogramas
63// mascarasPuertasBusqueda
-4// aDondeVa
1// aDondeHaLlegado
1// estaEnLaAbadia
// PUERTA 0
1// posOrientacion
97// posX
55// posY
2// altura
1// identificador
0// estaAbierta
1// haciaDentro
0// estaFija
0// hayQueRedibujar
// PUERTA 1
2// posOrientacion
183// posX
30// posY
2// altura
2// identificador
0// estaAbierta
1// haciaDentro
0// estaFija
0// hayQueRedibujar
// PUERTA 2
0// posOrientacion
102// posX
95// posY
2// altura
4// identificador
0// estaAbierta
0// haciaDentro
0// estaFija
0// hayQueRedibujar
// PUERTA 3
3// posOrientacion
158// posX
40// posY
2// altura
8// identificador
0// estaAbierta
1// haciaDentro
0// estaFija
0// hayQueRedibujar
// PUERTA 4
3// posOrientacion
126// posX
38// posY
2// altura
16// identificador
0// estaAbierta
0// haciaDentro
0// estaFija
0// hayQueRedibujar
// PUERTA 5
2// posOrientacion
96// posX
118// posY
0// altura
0// identificador
1// estaAbierta
1// haciaDentro
1// estaFija
0// hayQueRedibujar
// PUERTA 6
2// posOrientacion
96// posX
123// posY
0// altura
0// identificador
1// estaAbierta
0// haciaDentro
1// estaFija
0// hayQueRedibujar
// OBJETO 0
0// posOrientacion
15// posX
46// posY
0// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 1
0// posOrientacion
107// posX
85// posY
6// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 2
0// posOrientacion
0// posX
0// posY
0// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 3
2// posOrientacion
81// posX
113// posY
0// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 4
0// posOrientacion
0// posX
0// posY
0// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 5
0// posOrientacion
0// posX
0// posY
0// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 6
0// posOrientacion
53// posX
53// posY
19// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 7
0// posOrientacion
90// posX
42// posY
4// altura
0// seEstaCogiendo
1// seHaCogido
1// numPersonaje
"""
	When avanzo "2" pasos
	And giro a la izquierda
	And avanzo "13" pasos
	And giro a la derecha
	And avanzo "1" pasos
	And no hago nada
	And giro a la izquierda
	And avanzo "6" pasos
	And espero "3" iteraciones
	And avanzo "2" pasos
	And giro a la izquierda
	And avanzo "17" pasos
	And no hago nada
	And giro a la derecha
	And avanzo "10" pasos
	And no hago nada
	And giro a la derecha
	And avanzo "5" pasos
	And no hago nada
	And giro a la izquierda
	And avanzo "9" pasos
	And no hago nada
	And giro a la derecha
	And avanzo "7" pasos
	And no hago nada
	And giro a la izquierda
	And avanzo "11" pasos
	And no hago nada
	And giro a la izquierda
	And avanzo "7" pasos
	Then los valores iniciales son correctos:
	  | dia | haFracasado | momentoDia | numPantalla | obsequium | planta |
	  |  4  |   False     |     4      |     100      |    25     |   2    |

Scenario: Un solo paso de retraso antes de girar y Malaquias cierra el paso
	Given una conexion a la interfaz
	When cargo una partida:
"""
4// dia
4// momentoDia
0// duracionMomentoDia
4// oldMomentoDia
0// avanzarMomentoDia
25// obsequium
0// haFracasado
0// investigacionCompleta
4096// bonus
239// mascaraPuertas
1// espejoCerrado
0// numeroRomano
103444// despDatosAlturaEspejo
123468// despBloqueEspejo
0// seAcabaLaNoche
0// haAmanecido
0// usandoLampara
0// lamparaDesaparecida
0// tiempoUsoLampara
0// cambioEstadoLampara
0// cntTiempoAOscuras
0// cntLeeLibroSinGuantes
0// pergaminoGuardado
241// numeroAleatorio
1// hayMovimiento
1// cntMovimiento
0// numPersonajeCamara
0// opcionPersonajeCamara
// SPRITE 0
1// esVisible
// SPRITE 1
1// esVisible
// SPRITE 2
1// esVisible
// SPRITE 3
0// esVisible
// SPRITE 4
0// esVisible
// SPRITE 5
0// esVisible
// SPRITE 6
0// esVisible
// SPRITE 7
0// esVisible
// SPRITE 8
0// esVisible
// SPRITE 9
0// esVisible
// SPRITE 10
0// esVisible
// SPRITE 11
0// esVisible
// SPRITE 12
0// esVisible
// SPRITE 13
0// esVisible
// SPRITE 14
0// esVisible
// SPRITE 15
0// esVisible
// SPRITE 16
0// esVisible
// SPRITE 17
0// esVisible
// SPRITE 18
0// esVisible
// SPRITE 19
0// esVisible
// SPRITE 20
0// esVisible
// SPRITE 21
1// esVisible
// SPRITE 22
0// esVisible
// SPRITE 23
0// esVisible
// SPRITE 24
0// esVisible
// SPRITE 25
0// esVisible
// GUILLERMO
3// posOrientacion
44// posX
48// posY
15// altura
0// estado
0// contadorAnimacion
0// bajando
3// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
0// puedeQuitarObjetos
0// objetos
252// mascaraObjetos
0// contadorObjetos
8// permisosPuertas
8// numFotogramas
2// incrPosY
// ADSO
3// posOrientacion
44// posX
45// posY
15// altura
7// estado
1// contadorAnimacion
0// bajando
3// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-32// despY
32// valorPosicion
0// puedeQuitarObjetos
1// objetos
3// mascaraObjetos
0// contadorObjetos
8// permisosPuertas
8// numFotogramas
60// mascarasPuertasBusqueda
-1// aDondeVa
1// aDondeHaLlegado
7// oldEstado
2// movimientosFrustados
21// cntParaDormir
// MALAQUIAS
1// posOrientacion
55// posX
56// posY
15// altura
0// estado
0// contadorAnimacion
0// bajando
1// orientacion
0// enDesnivel
0// giradoEnDesnivel
0// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
0// puedeQuitarObjetos
0// objetos
0// mascaraObjetos
0// contadorObjetos
31// permisosPuertas
8// numFotogramas
63// mascarasPuertasBusqueda
2// aDondeVa
2// aDondeHaLlegado
0// estaMuerto
192// estado2
0// contadorEnScriptorium
// ABAD
2// posOrientacion
142// posX
57// posY
4// altura
16// estado
0// contadorAnimacion
0// bajando
2// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
1// puedeQuitarObjetos
0// objetos
16// mascaraObjetos
0// contadorObjetos
25// permisosPuertas
8// numFotogramas
63// mascarasPuertasBusqueda
2// aDondeVa
4// aDondeHaLlegado
0// contador
17// numFrase
1// guillermoBienColocado
0// lleganLosMonjes
0// guillermoHaCogidoElPergamino
// BERENGARIO
2// posOrientacion
0// posX
0// posY
0// altura
6// estado
2// contadorAnimacion
0// bajando
2// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
0// puedeQuitarObjetos
0// objetos
128// mascaraObjetos
0// contadorObjetos
31// permisosPuertas
8// numFotogramas
63// mascarasPuertasBusqueda
4// aDondeVa
3// aDondeHaLlegado
1// encapuchado
24// estado2
0// estaVivo
12// contadorPergamino
// SEVERINO
1// posOrientacion
132// posX
66// posY
4// altura
6// estado
0// contadorAnimacion
0// bajando
1// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
0// puedeQuitarObjetos
0// objetos
0// mascaraObjetos
0// contadorObjetos
12// permisosPuertas
8// numFotogramas
47// mascarasPuertasBusqueda
3// aDondeVa
2// aDondeHaLlegado
1// estaVivo
// JORGE
0// posOrientacion
0// posX
0// posY
0// altura
0// estado
0// contadorAnimacion
0// bajando
0// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
0// puedeQuitarObjetos
128// objetos
0// mascaraObjetos
0// contadorObjetos
31// permisosPuertas
8// numFotogramas
63// mascarasPuertasBusqueda
0// aDondeVa
0// aDondeHaLlegado
0// estaActivo
0// contadorHuida
// BERNARDO
3// posOrientacion
75// posX
96// posY
-1// altura
0// estado
2// contadorAnimacion
1// bajando
3// orientacion
0// enDesnivel
0// giradoEnDesnivel
1// flipX
49152// despFlipX
-2// despX
-34// despY
16// valorPosicion
1// puedeQuitarObjetos
0// objetos
16// mascaraObjetos
0// contadorObjetos
31// permisosPuertas
8// numFotogramas
63// mascarasPuertasBusqueda
-4// aDondeVa
1// aDondeHaLlegado
1// estaEnLaAbadia
// PUERTA 0
1// posOrientacion
97// posX
55// posY
2// altura
1// identificador
0// estaAbierta
1// haciaDentro
0// estaFija
0// hayQueRedibujar
// PUERTA 1
2// posOrientacion
183// posX
30// posY
2// altura
2// identificador
0// estaAbierta
1// haciaDentro
0// estaFija
0// hayQueRedibujar
// PUERTA 2
0// posOrientacion
102// posX
95// posY
2// altura
4// identificador
0// estaAbierta
0// haciaDentro
0// estaFija
0// hayQueRedibujar
// PUERTA 3
3// posOrientacion
158// posX
40// posY
2// altura
8// identificador
0// estaAbierta
1// haciaDentro
0// estaFija
0// hayQueRedibujar
// PUERTA 4
3// posOrientacion
126// posX
38// posY
2// altura
16// identificador
0// estaAbierta
0// haciaDentro
0// estaFija
0// hayQueRedibujar
// PUERTA 5
2// posOrientacion
96// posX
118// posY
0// altura
0// identificador
1// estaAbierta
1// haciaDentro
1// estaFija
0// hayQueRedibujar
// PUERTA 6
2// posOrientacion
96// posX
123// posY
0// altura
0// identificador
1// estaAbierta
0// haciaDentro
1// estaFija
0// hayQueRedibujar
// OBJETO 0
0// posOrientacion
15// posX
46// posY
0// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 1
0// posOrientacion
107// posX
85// posY
6// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 2
0// posOrientacion
0// posX
0// posY
0// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 3
2// posOrientacion
81// posX
113// posY
0// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 4
0// posOrientacion
0// posX
0// posY
0// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 5
0// posOrientacion
0// posX
0// posY
0// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 6
0// posOrientacion
53// posX
53// posY
19// altura
0// seEstaCogiendo
0// seHaCogido
0// numPersonaje
// OBJETO 7
0// posOrientacion
90// posX
42// posY
4// altura
0// seEstaCogiendo
1// seHaCogido
1// numPersonaje
"""
	When avanzo "2" pasos
	And giro a la izquierda
	And avanzo "13" pasos
	And no hago nada
	And giro a la derecha
	And avanzo "1" pasos
	And no hago nada
	And giro a la izquierda
	And avanzo "6" pasos
	And espero "3" iteraciones
	Then los valores iniciales son correctos:
	  | dia | haFracasado | momentoDia | numPantalla | obsequium | planta |
	  |  4  |   False     |     4      |     71      |    25     |   1    |
	And la lista de "Personajes" tiene "3" elementos
	And los valores de los "Personajes" son correctos:
	  | altura | id | nombre | objetos | orientacion | posX | posY |
	  | 15 | 0 | Guillermo | 0 | 0 | 59 | 50 |
	  | 15 | 1 | Adso | 1 | __DO_NOT_CHECK__ | 57 | 49 |
	  | 15 | 2 | Malaquias | __DO_NOT_CHECK__ | __DO_NOT_CHECK__ | 58 | 52 |
