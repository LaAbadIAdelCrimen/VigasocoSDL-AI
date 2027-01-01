# La Abadía del Crimen para agentes: servidor MCP

Este contenedor permite que un agente (Claude u otro cliente MCP) juegue a
**La Abadía del Crimen**. El juego es VigasocoSDL compilado como librería sin
ventana (`libAbadIA.so`), y un servidor en Python (FastMCP) lo ofrece como
herramientas: pulsar teclas, ver la pantalla, y guardar y cargar partidas.

No hay que aportar ningún fichero del juego: los datos que necesita la librería
están en `VigasocoSDL/abadiaROM.bin`, dentro del repositorio.

## Requisitos

- **Linux:** `git` y `podman` (o `docker`, con las mismas órdenes).
- **Windows:** WSL 2 con una distribución Linux que tenga `git` y `podman`. Todas
  las órdenes de esta página se escriben dentro de esa distribución.
- **Para la prueba y los tests:** además `python3-venv` (en Ubuntu,
  `sudo apt-get install -y python3-venv`).

## Construir

```bash
git clone -b libabadiaCLAUDE --recurse-submodules https://github.com/LaAbadIAdelCrimen/VigasocoSDL-AI.git
cd VigasocoSDL-AI
podman build --format docker -f extra/Docker/mcp/Dockerfile -t abadia-mcp .
```

## Ejecutar

```bash
podman run -i --rm -v abadia-partidas:/partidas abadia-mcp
```

El servidor habla el protocolo MCP por la entrada y salida estándar, así que
parece que no hace nada: espera a un cliente. Normalmente lo lanza el cliente, no
tú. Cada ejecución es una partida nueva e independiente.

## Comprobar que funciona

```bash
python3 -m venv ~/venv-abadia
~/venv-abadia/bin/pip install -r extra/Docker/mcp/requirements.txt
~/venv-abadia/bin/python extra/Docker/mcp/prueba_mcp.py -- podman run -i --rm -v abadia-partidas:/partidas abadia-mcp
```

Debe acabar en `Todo correcto`. La prueba guarda una partida llamada `prueba-mcp` y
deja dos imágenes en la carpeta actual, que deben verse así:

| `inicio.png`: partida recién empezada | `pantalla22.png`: tras `izquierda` 1 y `arriba` 18 |
|---|---|
| ![Guillermo y Adso en la terraza inicial](imagenes/inicio.png) | ![Guillermo y Adso en el patio siguiente](imagenes/pantalla22.png) |

En la primera, el hueco del momento del día está vacío porque el juego lo escribe
letra a letra al empezar.

## Conectar con Claude Desktop

En la configuración de Claude Desktop (`claude_desktop_config.json`), dentro de
`mcpServers`. En Linux:

```json
"abadia": {
  "command": "podman",
  "args": ["run", "-i", "--rm", "-v", "abadia-partidas:/partidas", "abadia-mcp"]
}
```

En Windows, con WSL (cambia `Ubuntu` por el nombre que muestre `wsl -l`):

```json
"abadia": {
  "command": "wsl",
  "args": ["-d", "Ubuntu", "--", "env", "-u", "XDG_RUNTIME_DIR",
           "podman", "run", "-i", "--rm", "-v", "abadia-partidas:/partidas", "abadia-mcp"]
}
```

Después reinicia Claude Desktop.

## Conectar con otro cliente MCP

Cualquier cliente que lance servidores por stdio sirve; dale la orden
`podman run -i --rm -v abadia-partidas:/partidas abadia-mcp`. En Python:

```python
import asyncio
from mcp import ClientSession, StdioServerParameters
from mcp.client.stdio import stdio_client

async def main():
    orden = StdioServerParameters(command="podman", args=[
        "run", "-i", "--rm", "-v", "abadia-partidas:/partidas", "abadia-mcp"])
    async with stdio_client(orden) as (lee, escribe), ClientSession(lee, escribe) as c:
        await c.initialize()
        r = await c.call_tool("pulsar", {"tecla": "arriba", "veces": 10})
        print(r.content[0].text)

asyncio.run(main())
```

## Herramientas

Un *paso* es una iteración del juego. Avanzar una casilla cuesta 2 pasos.

| Herramienta | Qué hace | Ejemplo |
|---|---|---|
| `ver_pantalla` | Devuelve la pantalla como PNG de 1280x800, sin avanzar el juego | `{}` |
| `pulsar` | Mantiene una tecla de 1 a 200 pasos y cuenta lo que se oye y lo que se ve en el marcador | `{"tecla": "arriba", "veces": 18, "porque": "Busco una salida"}` |
| `guardar_partida` | Guarda la partida. Si el nombre ya existía, conserva la anterior en `<nombre>.save.anterior` | `{"nombre": "dia1"}` |
| `cargar_partida` | Carga una partida; la que esté en curso se pierde | `{"nombre": "dia1"}` |
| `step` | Un paso con los 70 controles. Devuelve en JSON lo que hay en la pantalla y en el marcador: personajes, objetos, rejilla de alturas, frases y sonidos | `{"controles": [1, 0, ...]}` |

`step` ahorra analizar cada imagen y da lo mismo que se ve. En las salas a oscuras solo trae lo que está
iluminado, y el resto de la rejilla vale -1. La excepción es Guillermo, que sale aunque no se vea: sin su
posición no se sabe a qué sitio corresponde la rejilla.

**El porcentaje resuelto** solo se sabe al terminar la partida, como en el juego. Está siempre en `porcentaje`,
tanto en `step` como en `pulsar`, y vale 0 hasta entonces. Una partida terminada no se puede guardar ni cargar.

**Teclas de `pulsar`:** las del Amstrad CPC, una o varias unidas con `+`, y `nada` para esperar. El servidor le
da a la IA las instrucciones originales del juego, con las teclas que explican: `arriba` o `a` (avanzar),
`izquierda` o `l` y `derecha` o `k` (girar), `abajo` o `z` (mueve a Adso) y `espacio` (deja un objeto).

**Motivo de la jugada:** `porque` es opcional y no afecta al juego. Queda en el registro y el
visor lo escribe debajo de la pantalla.

**Sonidos:** `sonidos` es la lista de lo que se ha oído durante la jugada, sin decir quién lo
hace ni dónde, como lo sabría un jugador.

**Motivos de parada de `pulsar`:**

| `motivo` | Significado |
|---|---|
| `completado` | Se han dado todos los pasos pedidos |
| `cambio_pantalla` | La cámara ha pasado a otra pantalla |
| `frase` | Ha empezado una frase en el marcador; llega entera en `frase` |
| `cambio_obsequium` | Ha cambiado el obsequium |
| `sonido` | Ha empezado a sonar algo llamativo: campanas, golpes en una puerta, un tintineo o un sonido extraño |
| `bloqueado` | Tres pasos seguidos sin moverse al avanzar |
| `fin_partida` | Han expulsado o matado a Guillermo |
| `partida_nueva` | Ha empezado otra partida |

Respuesta de ejemplo:

```json
{"pasos": 18, "motivo": "cambio_pantalla", "sonidos": ["pasos"], "frase": null, "dia": 1,
 "momento": "NONA", "obsequium": 31, "objetos": ["gafas"], "porcentaje": 0}
```

## Seguir la partida en vivo

El servidor deja un registro para ver desde fuera lo que hace el agente:

- **Página:** <http://localhost:4477/> muestra la pantalla del juego y las últimas
  llamadas, y se refresca sola dos veces por segundo.
- **Texto:** `registro-mcp.log`, una línea por llamada con hora, proceso, herramienta,
  argumentos, resultado y duración. Al llegar a 1 MB pasa a `registro-mcp.log.1`.
- **Capturas:** en `capturas/`, solo de momentos clave (cambio de pantalla, frase, cambio
  de obsequium y fin de partida). Se conservan las 50 últimas.

La imagen en vivo nunca se escribe en disco: está en `/dev/shm` (memoria) y se convierte
a PNG solo cuando alguien mira la página. Una partida de 5 minutos (113 llamadas) escribió
0,67 MB: 29 KB de texto y 25 capturas.

Con esta imagen hay que publicar el puerto y montar una carpeta para el registro:

```bash
mkdir -p ~/abadia-registro && chmod 777 ~/abadia-registro
podman run -i --rm -v abadia-partidas:/partidas \
  -p 127.0.0.1:4477:4477 -v ~/abadia-registro:/registro -e ABADIA_REGISTRO=/registro abadia-mcp
tail -F ~/abadia-registro/registro-mcp.log   # en otra terminal
```

| Variable | Qué hace | Por defecto |
|---|---|---|
| `ABADIA_ORDENES` | Carpeta de las órdenes para repetir partidas; vacía lo desactiva | `ordenes/` dentro de `ABADIA_PARTIDAS` |
| `ABADIA_REGISTRO` | Carpeta del registro y las capturas; vacía los desactiva | `/tmp/abadiaFB` si existe |
| `ABADIA_VIVO` | `dirección:puerto` de la página; vacía la desactiva | Puerto 4477; fuera de un contenedor, solo en `127.0.0.1` |

Si hay varios servidores en el mismo contenedor, comparten registro y página, y la página
enseña la última partida que se ha movido. Si el registro falla, el juego sigue. La página
no pide contraseña: publica el puerto solo en `127.0.0.1`, como en el ejemplo.

### Con ventana, sonido y a velocidad de juego

`extra/mcp-server/mcp/visor.py` lee el registro, pulsa las mismas teclas en su propia copia
de la librería y lo enseña a 8,3 pasos por segundo, como el juego original. Sigue la partida
en vivo (con algo de retraso) o repite un registro guardado. En WSL usa las ventanas y el
sonido de WSLg.

```bash
make -C VigasocoSDL -f Makefile.libtest libAbadIA.so
python3 -m venv ~/visor && ~/visor/bin/pip install pygame==2.6.1
V="$HOME/visor/bin/python extra/mcp-server/mcp/visor.py --lib VigasocoSDL/libAbadIA.so"
$V --vivo ~/abadia-registro/registro-mcp.log          # en vivo
$V registro.txt                                       # repetir uno guardado
$V registro.txt --comprueba                           # sin ventana: ¿sale lo mismo?
```

Espacio pausa, `+` y `-` cambian la velocidad, `M` quita el sonido, Esc cierra. Si el registro
carga una partida que no se guardó en él, hace falta su `.save`: indica la carpeta con
`--partidas`. Si lo que sale no es lo que se jugó, el título lo dice: `NO COINCIDE`.

## Repetir una partida exacta

Cada vez que arranca, el servidor abre una carpeta `ordenes/<fecha>-<proceso>/` dentro de la
de partidas. Ahí anota todas las órdenes que recibe, sin límite de tamaño, y copia las
partidas que se cargan. Si no puede escribir, `pulsar` lo avisa en el campo `aviso`.

Lo único que el juego decide con la hora es un número al azar. El servidor fija esa semilla
en cada orden y la anota, así que la repetición también da el mismo número (hace falta la
`libAbadIA.so` de esta versión, tanto en el servidor como en el visor).

```bash
$V carpeta-de-ordenes/                # verla
$V carpeta-de-ordenes/ --comprueba    # sin ventana: ¿sale lo mismo?
```

## Dónde se guardan las partidas

En el volumen `abadia-partidas`, montado en `/partidas`. Sobreviven a reinicios y a
borrar el contenedor, pero no a borrar el volumen. Para listarlas:

```bash
podman run --rm -v abadia-partidas:/partidas abadia-mcp ls /partidas
```

Fuera del contenedor, el servidor usa la carpeta de la variable `ABADIA_PARTIDAS` o,
si no está definida, `~/partidas-abadia`.

## Compilar la librería a mano

En Ubuntu 24.04, desde la raíz del repositorio:

```bash
sudo apt-get install -y g++ make python3-venv
make -C VigasocoSDL -f Makefile.libtest libAbadIA.so
cp VigasocoSDL/libAbadIA.so extra/mcp-server/mcp/
python3 -m venv ~/venv-abadia
~/venv-abadia/bin/pip install -r extra/Docker/mcp/requirements.txt
cd extra/mcp-server/mcp
~/venv-abadia/bin/fastmcp run -t stdio abadIA-MCP.py
```

## Pasar los tests del juego

`extra/tests/features` tiene tests de `behave` que manejan la librería
directamente. **Contienen la solución completa del juego:** no los abras, ni dejes
que los lea el agente, si quieres jugar sin destripes.

Con la librería compilada a mano (sección anterior), desde la raíz del repositorio:

```bash
~/venv-abadia/bin/pip install behave==1.2.6
cp VigasocoSDL/libAbadIA.so extra/tests/features/
cd extra/tests/features
~/venv-abadia/bin/behave -f progress PartidaPerfecta.feature
```

Lanza cada fichero por separado. Resultado de referencia, idéntico con la librería
de 2025 y con la de esta rama:

| Fichero | Pasan | Fallan |
|---|---|---|
| `PartidaPerfecta.feature` | 30 | 2 |
| `ResolverAbadIA.feature` | 37 | 2 |
| `abadIA.feature` | 6 | 11 |
| `lib.feature` | 1 | 31 |
| `MultiCommand.feature` | 1 | 20 |
| `HTTPErrors.feature` | 0 | 3 |
| `abadIA.Escenario1.feature` | 0 | 1 |
| `rejilla.feature` | 0 | 1 |
| `sonidos.feature` | 0 | 1 |

`PartidaPerfecta.feature` es la comprobación más útil: su último escenario termina la
investigación al 100 %. Cada escenario parte de una partida guardada, así que no es
una partida seguida de principio a fin.

En los fallos revisados la causa es que la lista de sonidos no coincide con la
esperada, o que el paso es de la interfaz HTTP y la librería no lo tiene
(`HTTPErrors` y casi todo `MultiCommand`).

## Pasar las pruebas del servidor

`extra/tests/servidor` comprueba con `behave` que el servidor no da más de lo que ve un jugador: campos del JSON,
porcentaje, muerte, teclado, instrucciones y salas a oscuras. **También destripan el juego.**

```bash
podman build --format docker -f extra/Docker/mcp/Dockerfile --target pruebas -t abadia-pruebas .
podman run --rm -v "$PWD/extra/tests/servidor:/pruebas:ro" -w /pruebas -e PYTHONDONTWRITEBYTECODE=1 \
  abadia-pruebas behave --no-color -f progress
```

Deben pasar las 44.

## Cómo está hecho

```
cliente MCP  <-stdio->  abadIA-MCP.py  <-ctypes->  libAbadIA.so (juego en C++)
```

- `VigasocoSDL/VigasocoLibSDL.cpp`: funciones que exporta la librería
  (`LibAbadIA_init`, `_step`, `_save`, `_load`, `_pantalla`, `_frase`).
- `core/abadia/`: el juego.
- `extra/mcp-server/mcp/abadIA-MCP.py`: las herramientas (submódulo AbadIA-MCP).
- `extra/mcp-server/mcp/oscuridad.py`: lo que se ve en las salas a oscuras (submódulo AbadIA-MCP).
- `extra/mcp-server/mcp/registro.py`: el registro en vivo (submódulo AbadIA-MCP).
- `extra/Docker/mcp/`: este contenedor, sus versiones de Python y la prueba.

## Problemas conocidos

- Si escribes tu propio cliente con `fastmcp.Client` 2.5.1, puede dar
  «Failed to initialize server session»: abandona si el servidor tarda más de 1 segundo en
  arrancar. `prueba_mcp.py` usa el cliente del paquete `mcp`, que no tiene ese límite.
- `pip install fastmcp==2.5.1` sin más falla al importarse, porque instala una versión
  posterior de pydantic que no es compatible. Usa siempre `requirements.txt`.
- El juego puede cerrarse solo al calcular la ruta de un personaje (`BuscadorRutas.cpp`). Hay que volver a conectar
  el servidor y cargar la última partida.
- La partida vive en la memoria del servidor. Si se reinicia sin guardar, se pierde.
- Cargar restaura todo lo que el juego guarda, pero no la ruta que cada personaje
  tenía calculada: tras cargar, Adso y los monjes pueden no repetir exactamente los
  mismos pasos. La librería original ya se comportaba así.
- Tras cargar, el momento del día se vuelve a escribir letra a letra, como al
  empezar: el rótulo tarda unos 9 pasos en verse.
- Al terminar la partida, la versión librería no dibuja la pantalla del porcentaje
  ni el pergamino final; se sabe por `fin_partida`. Hay que dejar que la última frase
  acabe antes de que `espacio` empiece otra partida; hasta entonces deja objetos.
- En `step`, `estado_scroll` no es fiable hasta que aparece la primera frase.
- En WSL, si podman falla al lanzarlo Claude Desktop pero funciona en tu terminal,
  suele ser por `XDG_RUNTIME_DIR`; por eso el ejemplo de Windows la quita.

## De dónde sale esta receta

El contenedor original de 2025 se montó a mano y no tenía Dockerfile.

**Sacado de sus historiales y de su sistema de paquetes:** la base Ubuntu 24.04; el
usuario `abadIA` y el grupo `VigasocoSDL`; `git vim make g++ libboost-all-dev
virtualenv` (g++ 13.2.0, make 4.3, Python 3.12.3); compilar con
`Makefile.libtest`; arrancar con `fastmcp run -t stdio abadIA-MCP.py`; y las
versiones de `requirements.txt`, que son las de su `pip freeze`.

**Decidido o deducido para esta versión:** compilar en una etapa aparte; no instalar
boost, git ni vim, porque la librería compila sin ellos; `venv` en lugar de
`virtualenv`; no incluir `behave`, que solo usan los tests; el volumen `/partidas`; y
no fijar versiones de apt, porque Ubuntu retira las antiguas. La imagen base sí va
fijada por su digest.
