const express = require("express");
const router = express.Router();
const controlador = require("../controllers/turnoController");

router.get("/", controlador.verTurnos);
router.post("/", controlador.registrarTurno);
router.put("/:id", controlador.actualizarTurno);
router.get("/qr/:codigo", controlador.buscarPorQR);

module.exports = router;
