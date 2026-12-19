# AgendaTurnos · CI/CD con monitoreo (DevOps, IACC – Semana 8)

Portal web **estático** de información y solicitud de horas médicas para una red de centros de
atención ambulatoria. Muestra especialidades, horarios disponibles **simulados**, un formulario
**no funcional** de solicitud de hora y el estado general del servicio. Se sirve con **Nginx** en
**Docker**, en el puerto **8080**, con la ruta de verificación **`/verificacion.html`**.

> Proyecto académico. No usa API, base de datos ni nube, y no contiene datos personales ni credenciales.

## Estructura

```
agendaturnos-devops/
├── .github/workflows/ci-cd.yml   # pipeline build → test → deploy (comentado)
├── site/                         # sitio estático
│   ├── index.html                # especialidades, horarios, formulario y estado
│   ├── verificacion.html         # ruta de verificación (estado, versión y commit)
│   ├── css/estilos.css
│   └── js/datos.js, js/app.js    # datos simulados y lógica de la interfaz
├── nginx/default.conf            # configuración del sitio en Nginx
├── tests/
│   ├── verificar_contenido.sh    # comprobaciones estáticas (archivos, secciones, recursos, credenciales)
│   └── verificar_servicio.sh     # pruebas HTTP (200 en páginas y recursos, 404 esperado)
├── Dockerfile                    # imagen nginx:alpine + sitio + HEALTHCHECK
├── compose.yaml                  # puerto 8080, healthcheck, límites, rotación de logs
└── evidencias/                   # salidas de monitoreo obtenidas localmente
```

## Requisitos

Git, Docker Desktop (con Docker Compose v2), un navegador y una terminal.

## Ejecución local

```bash
git clone https://github.com/MODPDS/agendaturnos-devops.git
cd agendaturnos-devops
docker compose config --quiet          # valida compose.yaml
docker compose up -d --build           # construye y levanta el servicio
docker compose ps                      # debe indicar (healthy)
```

- Portal: <http://localhost:8080>
- Verificación: <http://localhost:8080/verificacion.html>

## Pruebas

```bash
bash tests/verificar_contenido.sh site                  # sin Docker
bash tests/verificar_servicio.sh http://localhost:8080   # con el servicio levantado
```

## Pipeline CI/CD (GitHub Actions)

| Job | Se ejecuta en | Qué valida |
|-----|---------------|------------|
| **build** | push a main y pull request | `docker compose config`, construcción de la imagen y entrega como artefacto |
| **test** (`needs: build`) | push a main y pull request | contenido estático, contenedor *healthy*, HTTP 200 en `/`, recursos y `/verificacion.html`, 404 en ruta inexistente |
| **deploy** (`needs: test`, solo `main`) | push a main o ejecución manual | despliegue con Compose, estado *healthy*, `verificacion.html`, 20 solicitudes + `docker stats`, logs como artefacto y limpieza |

El despliegue es **simulado**: ocurre dentro del runner (entorno `development`) y termina con
`docker compose down --volumes`.

## Monitoreo

```bash
docker logs agendaturnos-web
docker logs --timestamps --since 5m agendaturnos-web
docker stats --no-stream agendaturnos-web
for i in $(seq 1 20); do curl -s -o /dev/null -w "%{http_code} %{time_total}\n" http://localhost:8080/; done
```

## Detener y limpiar

```bash
docker compose down --volumes
```
