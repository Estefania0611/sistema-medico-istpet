const db = require('../db/connection');

const crearTurno = async ({ nombre, cedula, codigo }) => {
  const res = await db.query(
    "INSERT INTO turnos (nombre_cliente, cedula_cliente, codigo_qr, estado) VALUES ($1, $2, $3, 'pendiente') RETURNING *",
    [nombre, cedula, codigo]
  );
  return res.rows[0];
};

const obtenerTurnos = async () => {
  const res = await db.query("SELECT * FROM turnos ORDER BY id DESC");
  return res.rows;
};

const cambiarTurno = async (id, nuevoEstado) => {
  const res = await db.query(
    "UPDATE turnos SET estado = $1 WHERE id = $2 RETURNING *",
    [nuevoEstado, id]
  );
  return res.rows[0];
};

const obtenerTurnoPorQR = async (codigo) => {
  const res = await db.query("SELECT * FROM turnos WHERE codigo_qr = $1", [codigo]);
  return res.rows[0];
};

module.exports = { crearTurno, obtenerTurnos, cambiarTurno, obtenerTurnoPorQR };
