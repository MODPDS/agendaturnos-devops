// Lógica de la interfaz: lista especialidades, filtra horarios, muestra el estado
// y bloquea el envío del formulario (es solo demostrativo).
const nombreEsp = codigo => (ESPECIALIDADES.find(e => e.codigo === codigo) || {}).nombre || codigo;

function pintarEspecialidades() {
  const lista = document.getElementById('lista-especialidades');
  const filtro = document.getElementById('filtro-especialidad');
  const formEsp = document.getElementById('form-especialidad');
  ESPECIALIDADES.forEach(e => {
    const li = document.createElement('li');
    li.innerHTML = `<strong>${e.nombre}</strong><span>${e.descripcion}</span>`;
    lista.appendChild(li);
    filtro.add(new Option(e.nombre, e.codigo));
    formEsp.add(new Option(e.nombre, e.codigo));
  });
}

function pintarHorarios(codigo) {
  const cuerpo = document.getElementById('tabla-horarios');
  cuerpo.innerHTML = '';
  HORARIOS.filter(h => !codigo || h.esp === codigo).forEach(h => {
    const tr = document.createElement('tr');
    [nombreEsp(h.esp), h.dia, h.hora, h.profesional, h.centro].forEach(v => {
      const td = document.createElement('td');
      td.textContent = v;
      tr.appendChild(td);
    });
    cuerpo.appendChild(tr);
  });
}

// Estado general: consulta /verificacion.html y muestra el resultado
async function comprobarEstado() {
  const texto = document.getElementById('estado-texto');
  const tarjeta = document.getElementById('estado');
  try {
    const r = await fetch('verificacion.html', { cache: 'no-store' });
    const html = await r.text();
    const ok = r.ok && html.includes('OPERATIVO');
    const version = (html.match(/Versión: ([^<]+)/) || [])[1] || 'desconocida';
    texto.textContent = ok
      ? `Servicio operativo · HTTP ${r.status} · versión ${version} · ${new Date().toLocaleString('es-CL')}`
      : `Servicio con problemas · HTTP ${r.status}`;
    tarjeta.classList.add(ok ? 'ok' : 'error');
  } catch (e) {
    texto.textContent = 'No fue posible comprobar el servicio.';
    tarjeta.classList.add('error');
  }
}

document.getElementById('filtro-especialidad')
  .addEventListener('change', ev => pintarHorarios(ev.target.value));
document.getElementById('form-solicitud').addEventListener('submit', ev => {
  ev.preventDefault();
  const msg = document.getElementById('form-mensaje');
  msg.textContent = 'Formulario de demostración: la solicitud no fue enviada.';
  msg.hidden = false;
});

pintarEspecialidades();
pintarHorarios('');
comprobarEstado();
