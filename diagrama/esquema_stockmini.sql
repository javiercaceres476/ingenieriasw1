-- Diseño físico propuesto. MySQL con restricciones CHECK activas.
-- No incluye credenciales, usuarios reales ni datos de inventario.
CREATE DATABASE IF NOT EXISTS stockmini CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE stockmini;
CREATE TABLE categorias (
 id BIGINT PRIMARY KEY AUTO_INCREMENT,
 nombre VARCHAR(80) NOT NULL UNIQUE
) ENGINE=InnoDB;
CREATE TABLE roles (
 id BIGINT PRIMARY KEY AUTO_INCREMENT,
 nombre VARCHAR(20) NOT NULL UNIQUE,
 CONSTRAINT ck_rol CHECK (nombre IN ('ADMINISTRADOR','ENCARGADO'))
) ENGINE=InnoDB;
CREATE TABLE productos (
 id BIGINT PRIMARY KEY AUTO_INCREMENT,
 codigo VARCHAR(40) NOT NULL UNIQUE,
 nombre VARCHAR(120) NOT NULL,
 categoria_id BIGINT NOT NULL,
 unidad_medida VARCHAR(20) NOT NULL,
 stock_actual DECIMAL(12,3) NOT NULL DEFAULT 0,
 stock_minimo DECIMAL(12,3) NOT NULL DEFAULT 0,
 activo BOOLEAN NOT NULL DEFAULT TRUE,
 CONSTRAINT fk_producto_categoria FOREIGN KEY (categoria_id) REFERENCES categorias(id) ON DELETE RESTRICT,
 CONSTRAINT ck_stock_actual CHECK (stock_actual >= 0),
 CONSTRAINT ck_stock_minimo CHECK (stock_minimo >= 0),
 CONSTRAINT ck_unidad CHECK (unidad_medida IN ('UNIDAD','KILOGRAMO','LITRO','PAQUETE')),
 INDEX idx_producto_nombre (nombre),
 INDEX idx_producto_categoria (categoria_id)
) ENGINE=InnoDB;
CREATE TABLE usuarios (
 id BIGINT PRIMARY KEY AUTO_INCREMENT,
 nombre_usuario VARCHAR(60) NOT NULL UNIQUE,
 password_hash VARCHAR(100) NOT NULL,
 rol_id BIGINT NOT NULL,
 activo BOOLEAN NOT NULL DEFAULT TRUE,
 CONSTRAINT fk_usuario_rol FOREIGN KEY (rol_id) REFERENCES roles(id) ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE TABLE movimientos (
 id BIGINT PRIMARY KEY AUTO_INCREMENT,
 producto_id BIGINT NOT NULL,
 usuario_id BIGINT NOT NULL,
 tipo VARCHAR(10) NOT NULL,
 cantidad DECIMAL(12,3) NOT NULL,
 fecha DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 motivo VARCHAR(25) NULL,
 observacion VARCHAR(255) NULL,
 CONSTRAINT fk_movimiento_producto FOREIGN KEY (producto_id) REFERENCES productos(id) ON DELETE RESTRICT,
 CONSTRAINT fk_movimiento_usuario FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE RESTRICT,
 CONSTRAINT ck_mov_tipo CHECK (tipo IN ('ENTRADA','SALIDA')),
 CONSTRAINT ck_mov_cantidad CHECK (cantidad > 0),
 CONSTRAINT ck_mov_motivo CHECK (
  (tipo = 'ENTRADA' AND motivo IS NULL)
  OR (tipo = 'SALIDA' AND motivo IS NOT NULL AND motivo IN ('VENTA','MERMA_VENCIMIENTO','AJUSTE'))
 ),
 INDEX idx_mov_producto_fecha (producto_id,fecha),
 INDEX idx_mov_fecha (fecha)
) ENGINE=InnoDB;
INSERT INTO roles (nombre) VALUES ('ADMINISTRADOR'),('ENCARGADO');
INSERT INTO categorias (nombre) VALUES ('Almacén'),('Bebidas'),('Lácteos'),('Limpieza'),('Higiene');
-- Las reglas de permisos, desactivación y operaciones atómicas
-- se aplicarán en los servicios. No conceder UPDATE ni DELETE
-- sobre movimientos al usuario de aplicación.
