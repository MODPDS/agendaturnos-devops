// Datos SIMULADOS del portal (sin información real de pacientes ni profesionales).
const ESPECIALIDADES = [
  { codigo: 'MG', nombre: 'Medicina general', descripcion: 'Consultas de atención primaria y control de salud.' },
  { codigo: 'PED', nombre: 'Pediatría', descripcion: 'Atención de niños, niñas y adolescentes.' },
  { codigo: 'GIN', nombre: 'Ginecología', descripcion: 'Controles y consultas de salud de la mujer.' },
  { codigo: 'TRA', nombre: 'Traumatología', descripcion: 'Lesiones del sistema musculoesquelético.' },
  { codigo: 'KIN', nombre: 'Kinesiología', descripcion: 'Rehabilitación y terapia física.' },
  { codigo: 'ODO', nombre: 'Odontología', descripcion: 'Atención dental general.' },
];

const HORARIOS = [
  { esp: 'MG', dia: 'Lunes', hora: '08:30', profesional: 'Profesional A', centro: 'Centro Norte' },
  { esp: 'MG', dia: 'Martes', hora: '15:00', profesional: 'Profesional B', centro: 'Centro Sur' },
  { esp: 'PED', dia: 'Lunes', hora: '10:00', profesional: 'Profesional C', centro: 'Centro Norte' },
  { esp: 'PED', dia: 'Jueves', hora: '16:30', profesional: 'Profesional C', centro: 'Centro Norte' },
  { esp: 'GIN', dia: 'Miércoles', hora: '09:15', profesional: 'Profesional D', centro: 'Centro Oriente' },
  { esp: 'TRA', dia: 'Martes', hora: '11:45', profesional: 'Profesional E', centro: 'Centro Sur' },
  { esp: 'TRA', dia: 'Viernes', hora: '08:00', profesional: 'Profesional E', centro: 'Centro Sur' },
  { esp: 'KIN', dia: 'Miércoles', hora: '17:00', profesional: 'Profesional F', centro: 'Centro Oriente' },
  { esp: 'ODO', dia: 'Jueves', hora: '09:00', profesional: 'Profesional G', centro: 'Centro Norte' },
  { esp: 'ODO', dia: 'Viernes', hora: '14:30', profesional: 'Profesional G', centro: 'Centro Norte' },
];
