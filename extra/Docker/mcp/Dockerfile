# Servidor MCP de La Abadía del Crimen (libAbadIA + FastMCP), por stdio.
# Se construye desde la raíz del repositorio:
#   podman build -f extra/Docker/mcp/Dockerfile -t abadia-mcp .
FROM docker.io/library/ubuntu:24.04@sha256:6015f66923d7afbc53558d7ccffd325d43b4e249f41a6e93eef074c9505d2233 AS compilacion
RUN apt-get update \
 && apt-get install -y --no-install-recommends g++ make
COPY core /src/core
COPY VigasocoSDL /src/VigasocoSDL
WORKDIR /src/VigasocoSDL
RUN rm -f *.o libAbadIA.so libtest \
 && make -j"$(nproc)" -f Makefile.libtest libAbadIA.so

FROM docker.io/library/ubuntu:24.04@sha256:6015f66923d7afbc53558d7ccffd325d43b4e249f41a6e93eef074c9505d2233 AS servidor
RUN apt-get update \
 && apt-get install -y --no-install-recommends python3 python3-venv libgomp1 libstdc++6 \
 && rm -rf /var/lib/apt/lists/* \
 && groupadd -r VigasocoSDL \
 && useradd --no-log-init -r -m -s /bin/bash -g VigasocoSDL abadIA \
 && mkdir /partidas && chown abadIA:VigasocoSDL /partidas
COPY extra/Docker/mcp/requirements.txt /opt/requirements.txt
RUN python3 -m venv /opt/venv \
 && /opt/venv/bin/pip install --no-cache-dir -r /opt/requirements.txt
COPY extra/mcp-server/mcp/abadIA-MCP.py extra/mcp-server/mcp/registro.py extra/mcp-server/mcp/oscuridad.py /opt/abadia/
COPY --from=compilacion /src/VigasocoSDL/libAbadIA.so /opt/abadia/
ENV LC_ALL=C.UTF-8 PATH=/opt/venv/bin:/usr/local/bin:/usr/bin:/bin ABADIA_PARTIDAS=/partidas
USER abadIA
WORKDIR /opt/abadia
VOLUME /partidas
# stdout es el canal del protocolo MCP: no escribir nada más en él
CMD ["fastmcp", "run", "-t", "stdio", "abadIA-MCP.py"]

# Las pruebas con behave. Solo se construye si se pide: --target pruebas
FROM servidor AS pruebas
USER root
RUN /opt/venv/bin/pip install --no-cache-dir behave==1.2.6
USER abadIA

FROM servidor
