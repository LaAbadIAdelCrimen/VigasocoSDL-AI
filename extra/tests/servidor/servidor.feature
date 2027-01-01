Feature: El servidor MCP da a la IA lo mismo que ve un jugador

  Scenario: step devuelve siempre los mismos campos, sin bonus ni numeroRomano
	Given una partida recien iniciada
	When doy 1 pasos con "nada"
	Then los campos son exactamente:
		| campo                 |
		| dia                   |
		| momentoDia            |
		| obsequium             |
		| numPantalla           |
		| planta                |
		| Personajes            |
		| Objetos               |
		| Rejilla               |
		| sonidos               |
		| frases                |
		| estado_scroll         |
		| haFracasado           |
		| investigacionCompleta |
		| porcentaje            |
	And "porcentaje" es 0

  Scenario: El porcentaje no se sabe jugando, aunque se haya avanzado
	When cargo la partida "antes-de-morir"
	And doy 1 pasos con "nada"
	Then "dia" es 3
	And "haFracasado" es false
	And "porcentaje" es 0
	When pulso "nada" 1 veces
	Then "porcentaje" es 0

  Scenario: Al morir, pulsar da el porcentaje resuelto
	Given que Guillermo acaba de morir
	Then "porcentaje" es 14
	When pulso "arriba" 5 veces
	Then el error dice "la partida ha terminado"
	And "porcentaje" es 14

  Scenario: Al morir, step da el porcentaje resuelto y los mismos campos
	Given que Guillermo acaba de morir
	When doy 1 pasos con "nada"
	Then "haFracasado" es true
	And "investigacionCompleta" es false
	And "porcentaje" es 14
	And los campos son exactamente:
		| campo                 |
		| dia                   |
		| momentoDia            |
		| obsequium             |
		| numPantalla           |
		| planta                |
		| Personajes            |
		| Objetos               |
		| Rejilla               |
		| sonidos               |
		| frases                |
		| estado_scroll         |
		| haFracasado           |
		| investigacionCompleta |
		| porcentaje            |

  Scenario: Tras la ultima frase, el juego se queda quieto
	Given que Guillermo acaba de morir
	When doy 200 pasos con "nada"
	And recuerdo el resultado
	And doy 50 pasos con "avanzar"
	Then el resultado es el mismo

  Scenario: Despues de morir, espacio empieza otra partida
	Given que Guillermo acaba de morir
	When pulso "espacio" 1 veces
	Then "motivo" es "partida_nueva"
	And "dia" es 1
	And "porcentaje" es 0

  Scenario: Despues de morir se puede cargar otra partida y seguir
	Given que Guillermo acaba de morir
	When cargo la partida "antes-de-morir"
	And pulso "nada" 1 veces
	Then "motivo" es "completado"
	And "porcentaje" es 0

  Scenario: Una partida terminada no se guarda
	Given que Guillermo acaba de morir
	When guardo la partida "muerto"
	Then el error dice "ya no se puede guardar"
	And no existe la partida "muerto"

  Scenario: Una partida terminada no se carga, y sigue la que habia
	Given una partida guardada "terminada" ya terminada
	And una partida recien iniciada
	When cargo la partida "terminada"
	Then el error dice "ya estaba terminada"
	When pulso "nada" 1 veces
	Then "pasos" es 1
	And "dia" es 1

  Scenario: Las herramientas explican lo que devuelven
	Given una partida recien iniciada
	When doy 1 pasos con "nada"
	Then la descripcion de "step" explica cada campo devuelto
	And la descripcion de "pulsar" explica:
		| texto                                  |
		| porcentaje                             |
		| No leas las partidas guardadas         |
	And ninguna herramienta nombra "bonus"
	And ninguna herramienta nombra "numeroRomano"

  Scenario Outline: Se puede pulsar cualquier combinacion de teclas del CPC
	Given una partida recien iniciada
	Then la tecla "<tecla>" pulsa los controles "<controles>"

	Examples:
		| tecla       | controles |
		| arriba      | 0         |
		| A           | 0         |
		| izquierda   | 1         |
		| l           | 1         |
		| abajo       | 2         |
		| z           | 2         |
		| derecha     | 3         |
		| k           | 3         |
		| espacio     | 4         |
		| s           | 36        |
		| n           | 31        |
		| q+r         | 34, 35    |
		| R + Q       | 34, 35    |
		| arriba+z    | 0, 2      |
		| nada        | -         |
		| ctrl+f1     | -         |
		| e           | -         |
		| c           | -         |
		| g           | -         |
		| 1           | -         |

  Scenario: Una tecla que no existe da error
	Given una partida recien iniciada
	When pulso "arriba+turbo" 1 veces
	Then el error dice "tecla desconocida"

  Scenario: Los atajos de desarrollo de la libreria no llegan por step
	Given una partida recien iniciada
	When doy un paso con cada uno de los 70 controles
	Then "haFracasado" es false
	And "numPantalla" es 23

  Scenario: Las instrucciones son las originales y no dan la combinacion hecha
	Then las instrucciones del servidor explican:
		| texto                 |
		| llamado Guillermo de Occam |
		| fray Guillermo        |
		| MANEJO DEL TECLADO    |
		| el novicio se dirigirá |
		| Para coger objetos    |
		| guardar_partida       |
		| puede cerrarse o quedarse colgado |
	And ninguna herramienta nombra "qr"
	And ninguna herramienta nombra "q+r"

  Scenario: A oscuras y con lampara solo se ve lo que alumbra
	Given una sala a oscuras con lampara
	Then solo se ven las casillas cercanas a Adso
	And el circulo calculado coincide con la luz de la pantalla
	And los personajes son "Guillermo, Adso"

  Scenario: A oscuras y sin lampara no se ve nada, salvo donde esta Guillermo
	Given una sala a oscuras sin lampara
	Then no se ve ninguna casilla
	And los personajes son "Guillermo"
	And "Objetos" es []

  Scenario: Con luz se ve todo
	Given una partida recien iniciada
	When doy 1 pasos con "nada"
	Then se ven todas las casillas

  Scenario: De noche, fuera de las salas a oscuras, se ve todo
	When cargo la partida "antes-de-morir"
	And doy 1 pasos con "nada"
	Then "momentoDia" es 0
	And se ven todas las casillas

  Scenario: La luz va con Adso, no con Guillermo
	Given la sala a oscuras "a-oscuras-pasillo"
	Then los personajes son "Guillermo, Adso"
	When Guillermo se da la vuelta y manda a Adso por delante
	Then Adso esta a mas de 6 casillas de Guillermo
	And se ve la casilla de Adso y no la de Guillermo
	And se ven casillas que antes no se veian
	And los personajes son "Guillermo, Adso"
	And el circulo calculado coincide con la luz de la pantalla

  Scenario: Si llaman a misa, Adso se va con la lampara y deja a Guillermo a oscuras
	Given la sala a oscuras "a-oscuras-antes-de-misa"
	Then los personajes son "Guillermo, Adso"
	When pasan 1400 pasos sin que Guillermo se vaya
	Then "momentoDia" es 5
	And la libreria sigue diciendo donde esta Adso
	And los personajes son "Guillermo"
	And no se ve ninguna casilla

  Scenario: Ninguna descripcion dice que Q, R, S o N hagan algo en el juego
	Then ninguna descripcion nombra sueltas las teclas "QRSN"

  Scenario: Si Guillermo se queda quieto, la camara se va con otro y se ve esa sala, no la oscura
	Given la sala a oscuras "a-oscuras-antes-de-misa"
	Then "numPantalla" es 100
	When doy 60 pasos con "nada"
	Then "numPantalla" es 36
	And los personajes son "Abad"
	And se ven todas las casillas

  # comprobado en el juego original de CPC, en esta misma puerta y a las mismas distancias
  Scenario: El Abad no puede abrir su puerta si Guillermo esta cerca sin la llave
	Given el Abad llega a su puerta y Guillermo esta al otro lado sin la llave
	When pasan 60 pasos sin que Guillermo se vaya
	Then la puerta del Abad esta cerrada
	And el Abad sigue dentro

  Scenario: La puerta del Abad se abre en cuanto Guillermo se aparta
	Given el Abad llega a su puerta y Guillermo esta al otro lado sin la llave
	When Guillermo se aparta de la puerta hasta que se abre
	Then Guillermo esta a mas de 3 casillas de la puerta
	And el Abad termina saliendo

  Scenario: Con la llave, Guillermo no estorba
	Given el Abad llega a su puerta y Guillermo esta al otro lado con la llave
	When pasan 5 pasos sin que Guillermo se vaya
	Then la puerta del Abad esta abierta

  Scenario: El libro que esconde Jorge no se ve en las escaleras
	Given Guillermo esta junto a las escaleras y amanece el dia 3
	When entra en la pantalla de las escaleras
	Then no se ve ningun objeto
	And el libro esta apartado en esas escaleras y lo lleva Jorge
