const express = require("express");
const app = express();
const http = require("http").createServer(app);
const cors = require("cors");
const socketIo = require("socket.io");
const io = socketIo(http, { cors: { origin: "*" } });

require("dotenv").config();
const turnoRoutes = require("./routes/turnoRoutes");

app.use(cors());
app.use(express.json());

app.use((req, res, next) => {
  req.io = io; // pasar socket a controllers
  next();
});

app.use("/turnos", turnoRoutes);

io.on("connection", (socket) => {
  console.log("Cliente conectado al socket:", socket.id);
});

const PORT = process.env.PORT || 3000;
http.listen(PORT, () => {
  console.log(`Servidor escuchando en puerto ${PORT}`);
});
