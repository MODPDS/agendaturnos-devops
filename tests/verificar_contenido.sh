#!/usr/bin/env bash
# Comprobaciones estáticas del contenido del sitio (no requieren Docker).
# Termina con código 1 si alguna comprobación falla: eso detiene el pipeline.
set -u
SITE="${1:-site}"
fallos=0
ok()    { echo "OK     $*"; }
falla() { echo "FALLA  $*"; fallos=$((fallos + 1)); }

echo "== 1. Archivos obligatorios"
for f in index.html verificacion.html css/estilos.css js/datos.js js/app.js; do
  [ -f "$SITE/$f" ] && ok "$f" || falla "no existe $f"
done

echo "== 2. Secciones mínimas de la página principal"
for id in estado especialidades horarios solicitud; do
  grep -q "id=\"$id\"" "$SITE/index.html" && ok "sección #$id" || falla "falta la sección #$id"
done

echo "== 3. Recursos referenciados en index.html (evita respuestas 404)"
for ref in $(grep -oE '(href|src)="[^"#:]+"' "$SITE/index.html" | cut -d'"' -f2); do
  [ -f "$SITE/$ref" ] && ok "recurso $ref" || falla "index.html referencia $ref, que no existe"
done

echo "== 4. Ruta de verificación"
grep -q "Estado del servicio: OPERATIVO" "$SITE/verificacion.html" \
  && ok "verificacion.html declara el estado OPERATIVO" || falla "verificacion.html sin estado OPERATIVO"

echo "== 5. Datos simulados"
n=$(grep -c "codigo:" "$SITE/js/datos.js")
[ "$n" -ge 6 ] && ok "$n especialidades" || falla "solo $n especialidades (mínimo 6)"
h=$(grep -c "esp:" "$SITE/js/datos.js")
[ "$h" -ge 1 ] && ok "$h horarios simulados" || falla "sin horarios simulados"

echo "== 6. Sin credenciales en el sitio"
if grep -rniE '(password|passwd|token|secret|api[_-]?key)\s*[:=]' "$SITE"; then
  falla "posible credencial en el contenido"
else
  ok "no se detectan credenciales"
fi

echo "----"
if [ "$fallos" -gt 0 ]; then echo "RESULTADO: $fallos comprobación(es) fallida(s)"; exit 1; fi
echo "RESULTADO: todas las comprobaciones de contenido aprobadas"
