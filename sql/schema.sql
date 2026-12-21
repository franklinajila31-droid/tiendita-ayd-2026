CREATE TABLE usuarios (
  id_usuario SERIAL PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  rol VARCHAR(20) NOT NULL CHECK (rol IN ('DUENA', 'VENDEDOR')),
  activo BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE productos (
  id_producto SERIAL PRIMARY KEY,
  nombre VARCHAR(120) NOT NULL,
  categoria VARCHAR(60) NOT NULL,
  costo_unitario NUMERIC(10,2) NOT NULL CHECK (costo_unitario >= 0),
  precio_venta NUMERIC(10,2) NOT NULL CHECK (precio_venta >= 0),
  stock_minimo INT NOT NULL CHECK (stock_minimo >= 0),
  stock_actual INT NOT NULL DEFAULT 0 CHECK (stock_actual >= 0)
);

CREATE TABLE lotes (
  id_lote SERIAL PRIMARY KEY,
  id_producto INT NOT NULL REFERENCES productos(id_producto),
  codigo_lote VARCHAR(50) NOT NULL,
  fecha_caducidad DATE NOT NULL,
  cantidad_disponible INT NOT NULL CHECK (cantidad_disponible >= 0)
);

CREATE TABLE clientes_fiados (
  id_cliente SERIAL PRIMARY KEY,
  nombre_completo VARCHAR(120) NOT NULL,
  telefono VARCHAR(25),
  saldo_pendiente NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (saldo_pendiente >= 0)
);

CREATE TABLE ventas (
  id_venta SERIAL PRIMARY KEY,
  id_usuario INT NOT NULL REFERENCES usuarios(id_usuario),
  id_cliente INT REFERENCES clientes_fiados(id_cliente),
  fecha_hora TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  es_fiado BOOLEAN NOT NULL DEFAULT FALSE,
  total NUMERIC(10,2) NOT NULL CHECK (total >= 0)
);

CREATE TABLE detalle_ventas (
  id_detalle SERIAL PRIMARY KEY,
  id_venta INT NOT NULL REFERENCES ventas(id_venta),
  id_producto INT NOT NULL REFERENCES productos(id_producto),
  id_lote INT REFERENCES lotes(id_lote),
  cantidad INT NOT NULL CHECK (cantidad > 0),
  precio_unitario NUMERIC(10,2) NOT NULL CHECK (precio_unitario >= 0)
);

CREATE TABLE abonos_fiados (
  id_abono SERIAL PRIMARY KEY,
  id_cliente INT NOT NULL REFERENCES clientes_fiados(id_cliente),
  id_usuario INT NOT NULL REFERENCES usuarios(id_usuario),
  fecha_hora TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  monto NUMERIC(10,2) NOT NULL CHECK (monto > 0)
);

CREATE TABLE auditoria_movimientos (
  id_auditoria SERIAL PRIMARY KEY,
  id_usuario INT NOT NULL REFERENCES usuarios(id_usuario),
  tipo_movimiento VARCHAR(20) NOT NULL CHECK (tipo_movimiento IN ('ENTRADA', 'VENTA', 'AJUSTE', 'MERMA')),
  id_producto INT NOT NULL REFERENCES productos(id_producto),
  id_lote INT REFERENCES lotes(id_lote),
  cantidad INT NOT NULL,
  fecha_hora TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  detalle VARCHAR(200)
);
