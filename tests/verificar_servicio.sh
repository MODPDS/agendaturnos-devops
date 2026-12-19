#!/usr/bin/env bash
# Pruebas HTTP contra el servicio en ejecución (contenedor levantado).
# Uso: tests/verificar_servicio.sh [URL_BASE] [VERSION_ESPERADA]
set -u
BASE="${1:-http://localhost:8080}"
VERSION="${2:-${APP_VERSION:-1.0.0}}"
fallos=0
ok()    { echo "OK     $*"; }
falla() { echo "FALLA  $*"; fallos=$((fallos + 1)); }
codigo() { curl -s -o /dev/null -w '%{http_code}' "$BASE$1"; }

echo "== Servicio: $BASE (versión esperada $VERSION)"
for ruta in / /verificacion.html /css/estilos.css /js/datos.js /js/app.js; do
  c=$(codigo "$ruta")
  [ "$c" = "200" ] && ok "GET $ruta -> $c" || falla "GET $ruta -> $c (se esperaba 200)"
done

pagina=$(curl -s "$BASE/")
for texto in "AgendaTurnos" "Especialidades" "Horarios disponibles" "Solicitud de hora" "Estado general del servicio"; do
  echo "$pagina" | grep -q "$texto" && ok "la página principal contiene \"$texto\"" || falla "falta \"$texto\" en la página principal"
done

verif=$(curl -s "$BASE/verificacion.html")
echo "$verif" | grep -q "Estado del servicio: OPERATIVO" && ok "verificacion.html: OPERATIVO" || falla "verificacion.html no indica OPERATIVO"
echo "$verif" | grep -q "Versión: $VERSION" && ok "verificacion.html: versión $VERSION" || falla "verificacion.html no muestra la versión $VERSION"

c=$(codigo /ruta-inexistente)
[ "$c" = "404" ] && ok "GET /ruta-inexistente -> 404 (respuesta esperada)" || falla "ruta inexistente -> $c (se esperaba 404)"

echo "----"
if [ "$fallos" -gt 0 ]; then echo "RESULTADO: $fallos prueba(s) fallida(s)"; exit 1; fi
echo "RESULTADO: todas las pruebas del servicio aprobadas"
