CREATE TABLE turnos (
  id SERIAL PRIMARY KEY,
  nombre_cliente VARCHAR(100),
  cedula_cliente VARCHAR(20),
  estado VARCHAR(20), -- pendiente, atendido, cancelado
  codigo_qr VARCHAR(100) UNIQUE,
  fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
