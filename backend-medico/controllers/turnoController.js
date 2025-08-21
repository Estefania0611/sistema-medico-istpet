const modelo = require('../models/turnoModel');
const { v4: uuidv4 } = require('uuid');

const registrarTurno = async (req, res) => {
  const { nombre, cedula } = req.body;
  const codigo = uuidv4();
  const turno = await modelo.crearTurno({ nombre, cedula, codigo });
  req.io.emit("nuevo_turno", turno);
  res.status(201).json(turno);
};

const verTurnos = async (req, res) => {
  const turnos = await modelo.obtenerTurnos();
  res.json(turnos);
};

const actualizarTurno = async (req, res) => {
  const { id } = req.params;
  const { estado } = req.body;
  const turno = await modelo.cambiarTurno(id, estado);
  req.io.emit("turno_actualizado", turno);
  res.json(turno);
};

const buscarPorQR = async (req, res) => {
  const { codigo } = req.params;
  const turno = await modelo.obtenerTurnoPorQR(codigo);
  res.json(turno);
};

module.exports = { registrarTurno, verTurnos, actualizarTurno, buscarPorQR };
