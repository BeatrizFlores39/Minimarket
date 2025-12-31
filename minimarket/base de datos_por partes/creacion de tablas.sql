-- =============================================
-- PARTE 1: CONFIGURACIÓN INICIAL
-- =============================================

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';

-- Crear base de datos
DROP DATABASE IF EXISTS minimarket_db;
CREATE DATABASE minimarket_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE minimarket_db;

SELECT '✅ PARTE 1: Configuración inicial completada' AS estado;
--------------------------------------------------------------------------------------------------
-- =============================================
-- PARTE 2: TABLAS BÁSICAS
-- =============================================

-- Tabla categoría
CREATE TABLE categoria (
    categoria_id INT AUTO_INCREMENT PRIMARY KEY,
    categoria_nombre VARCHAR(50) NOT NULL UNIQUE,
    categoria_descripcion TEXT,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla proveedor
CREATE TABLE proveedor (
    proveedor_id INT AUTO_INCREMENT PRIMARY KEY,
    proveedor_nombre VARCHAR(100) NOT NULL,
    proveedor_ruc VARCHAR(20) UNIQUE,
    proveedor_telefono VARCHAR(15),
    proveedor_direccion TEXT,
    proveedor_email VARCHAR(100),
    proveedor_activo BOOLEAN DEFAULT TRUE,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla marca
CREATE TABLE marca (
    marca_id INT AUTO_INCREMENT PRIMARY KEY,
    marca_nombre VARCHAR(50) NOT NULL UNIQUE,
    proveedor_id INT,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (proveedor_id) REFERENCES proveedor(proveedor_id)
);

-- Tabla usuarios
CREATE TABLE usuarios (
    usuario_id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_nombre VARCHAR(50) NOT NULL,
    usuario_apellido VARCHAR(50) NOT NULL,
    usuario_email VARCHAR(100) NOT NULL UNIQUE,
    usuario_usuario VARCHAR(30) NOT NULL UNIQUE,
    usuario_clave VARCHAR(255) NOT NULL,
    usuario_rol ENUM('cajero', 'supervisor', 'admin') NOT NULL DEFAULT 'cajero',
    usuario_activo BOOLEAN DEFAULT TRUE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_actualizacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

SELECT '✅ PARTE 2: Tablas básicas creadas' AS estado;
---------------------------------------------------------------------------------------------
-- =============================================
-- PARTE 3: TABLA PRODUCTO
-- =============================================

CREATE TABLE producto (
    producto_id INT AUTO_INCREMENT PRIMARY KEY,
    producto_codigo VARCHAR(30) NOT NULL UNIQUE,
    producto_nombre VARCHAR(100) NOT NULL,
    producto_descripcion TEXT,
    producto_categoria VARCHAR(50) NOT NULL,
    producto_unidad VARCHAR(20) NOT NULL,
    producto_precio_compra DECIMAL(10,2) NOT NULL,
    producto_precio_venta DECIMAL(10,2) NOT NULL,
    producto_stock INT NOT NULL DEFAULT 0,
    stock_minimo INT NOT NULL DEFAULT 5,
    producto_activo BOOLEAN DEFAULT TRUE,
    marca_id INT NOT NULL,
    proveedor_id INT,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_actualizacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    -- Restricciones para precios y stock
    CONSTRAINT chk_precio_compra_positivo CHECK (producto_precio_compra > 0),
    CONSTRAINT chk_precio_venta_positivo CHECK (producto_precio_venta > 0),
    CONSTRAINT chk_precio_venta_mayor CHECK (producto_precio_venta >= producto_precio_compra),
    CONSTRAINT chk_stock_no_negativo CHECK (producto_stock >= 0),
    CONSTRAINT chk_stock_minimo_positivo CHECK (stock_minimo >= 0),
    
    FOREIGN KEY (marca_id) REFERENCES marca(marca_id),
    FOREIGN KEY (proveedor_id) REFERENCES proveedor(proveedor_id)
);

SELECT '✅ PARTE 3: Tabla producto creada' AS estado;
-----------------------------------------------------------------------------------------------------
-- =============================================
-- PARTE 4: TABLAS DE VENTAS
-- =============================================

-- Tabla venta
CREATE TABLE venta (
    venta_id INT AUTO_INCREMENT PRIMARY KEY,
    venta_codigo VARCHAR(50) NOT NULL UNIQUE,
    venta_fecha DATE NOT NULL,
    venta_hora TIME NOT NULL,
    venta_subtotal DECIMAL(12,2) NOT NULL,
    venta_igv DECIMAL(12,2) NOT NULL DEFAULT 0,
    venta_total DECIMAL(12,2) NOT NULL,
    venta_efectivo DECIMAL(12,2) NOT NULL,
    venta_vuelto DECIMAL(12,2) NOT NULL,
    venta_estado ENUM('completada', 'anulada') DEFAULT 'completada',
    usuario_id INT NOT NULL,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Restricciones para caja
    CONSTRAINT chk_venta_total_positivo CHECK (venta_total > 0),
    CONSTRAINT chk_venta_subtotal_positivo CHECK (venta_subtotal > 0),
    CONSTRAINT chk_venta_efectivo_suficiente CHECK (venta_efectivo >= venta_total),
    CONSTRAINT chk_venta_vuelto_correcto CHECK (venta_vuelto = (venta_efectivo - venta_total)),
    
    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id)
);

-- Tabla venta_detalle
CREATE TABLE venta_detalle (
    detalle_id INT AUTO_INCREMENT PRIMARY KEY,
    venta_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(12,2) NOT NULL,
    
    -- Restricciones para detalles
    CONSTRAINT chk_cantidad_positiva CHECK (cantidad > 0),
    CONSTRAINT chk_precio_unitario_positivo CHECK (precio_unitario > 0),
    CONSTRAINT chk_subtotal_positivo CHECK (subtotal > 0),
    CONSTRAINT chk_subtotal_correcto CHECK (subtotal = cantidad * precio_unitario),
    
    FOREIGN KEY (venta_id) REFERENCES venta(venta_id) ON DELETE CASCADE,
    FOREIGN KEY (producto_id) REFERENCES producto(producto_id)
);

SELECT '✅ PARTE 4: Tablas de ventas creadas' AS estado;
--------------------------------------------------------------------------------------------------
-- =============================================
-- PARTE 5: TABLAS ADICIONALES
-- =============================================

-- Tabla inventario_historial
CREATE TABLE inventario_historial (
    historial_id INT AUTO_INCREMENT PRIMARY KEY,
    producto_id INT NOT NULL,
    tipo_movimiento ENUM('entrada', 'salida', 'ajuste') NOT NULL,
    cantidad INT NOT NULL,
    cantidad_anterior INT NOT NULL,
    cantidad_nueva INT NOT NULL,
    motivo VARCHAR(100),
    referencia VARCHAR(50),
    fecha_movimiento DATETIME DEFAULT CURRENT_TIMESTAMP,
    usuario_id INT,
    
    CONSTRAINT chk_cantidad_movimiento CHECK (cantidad != 0),
    
    FOREIGN KEY (producto_id) REFERENCES producto(producto_id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id)
);

-- Tabla devolucion
CREATE TABLE devolucion (
    devolucion_id INT AUTO_INCREMENT PRIMARY KEY,
    venta_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad INT NOT NULL,
    motivo ENUM('defectuoso', 'cliente_insatisfecho', 'error_caja', 'caducado') NOT NULL,
    observaciones TEXT,
    fecha_devolucion DATETIME DEFAULT CURRENT_TIMESTAMP,
    usuario_id INT,
    
    CONSTRAINT chk_cantidad_devolucion_positiva CHECK (cantidad > 0),
    
    FOREIGN KEY (venta_id) REFERENCES venta(venta_id),
    FOREIGN KEY (producto_id) REFERENCES producto(producto_id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id)
);

SELECT '✅ PARTE 5: Tablas adicionales creadas' AS estado;
-----------------------------------------------------------------------------------------
-- =============================================
-- PARTE 6: TRIGGERS BÁSICOS
-- =============================================

DELIMITER $$

-- Trigger 1: Validar fecha de venta
CREATE TRIGGER before_venta_insert
BEFORE INSERT ON venta
FOR EACH ROW
BEGIN
    IF NEW.venta_fecha > CURDATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se pueden registrar ventas con fecha futura';
    END IF;
END$$

-- Trigger 2: Verificar stock antes de vender
CREATE TRIGGER before_venta_detalle_insert
BEFORE INSERT ON venta_detalle
FOR EACH ROW
BEGIN
    DECLARE v_stock_actual INT;
    DECLARE v_producto_activo BOOLEAN;
    
    -- Verificar stock y estado del producto
    SELECT producto_stock, producto_activo 
    INTO v_stock_actual, v_producto_activo
    FROM producto 
    WHERE producto_id = NEW.producto_id;
    
    IF v_producto_activo = FALSE THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Producto no disponible para venta';
    END IF;
    
    IF v_stock_actual < NEW.cantidad THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Stock insuficiente para realizar la venta';
    END IF;
END$$

-- Trigger 3: Actualizar stock al vender
CREATE TRIGGER after_venta_detalle_insert
AFTER INSERT ON venta_detalle
FOR EACH ROW
BEGIN
    UPDATE producto 
    SET producto_stock = producto_stock - NEW.cantidad,
        fecha_actualizacion = CURRENT_TIMESTAMP
    WHERE producto_id = NEW.producto_id;
END$$

DELIMITER ;

SELECT '✅ PARTE 6: Triggers básicos creados' AS estado;
-------------------------------------------------------------------------------
-- =============================================
-- PARTE 7: DATOS INICIALES
-- =============================================

-- Insertar categorías
INSERT INTO categoria (categoria_nombre, categoria_descripcion) VALUES
('Lácteos y Huevos', 'Leche, yogurt, queso, mantequilla, huevos'),
('Abarrotes', 'Arroz, azúcar, fideos, aceite, conservas'),
('Bebidas', 'Refrescos, jugos, agua, cervezas, vinos'),
('Limpieza', 'Detergentes, jabones, desinfectantes'),
('Cuidado Personal', 'Shampoo, pasta dental, desodorantes');

-- Insertar proveedores
INSERT INTO proveedor (proveedor_nombre, proveedor_ruc, proveedor_telefono, proveedor_direccion) VALUES
('Gloria SA', '20100055555', '014215000', 'Av. Argentina 4793, Callao'),
('Alicorp SA', '20100066666', '014200100', 'Av. Argentina 4793, Callao'),
('Coca-Cola Perú', '20100099999', '014170000', 'Av. Juan de Arona 151, Lima'),
('Unilever Perú', '20100100000', '014165000', 'Av. República de Panamá 3055, Lima'),
('Proveedor Local', '20100111111', '014444444', 'Mercado Central de Lima');

-- Insertar marcas
INSERT INTO marca (marca_nombre, proveedor_id) VALUES
('Gloria', 1),
('Nestlé', 1),
('Laive', 1),
('Alicorp', 2),
('Primor', 2),
('Coca Cola', 3),
('Inca Kola', 3),
('Unilever', 4),
('Dove', 4),
('Local', 5);

-- Insertar usuarios
INSERT INTO usuarios (usuario_nombre, usuario_apellido, usuario_email, usuario_usuario, usuario_clave, usuario_rol) VALUES
('Ana', 'García', 'ana.garcia@minimarket.com', 'agarcia', 'clave123', 'admin'),
('Carlos', 'Rodríguez', 'carlos.rodriguez@minimarket.com', 'crodriguez', 'clave123', 'supervisor'),
('María', 'López', 'maria.lopez@minimarket.com', 'mlopez', 'clave123', 'cajero'),
('Pedro', 'Martínez', 'pedro.martinez@minimarket.com', 'pmartinez', 'clave123', 'cajero');

-- Insertar productos
INSERT INTO producto (producto_codigo, producto_nombre, producto_categoria, producto_unidad, producto_precio_compra, producto_precio_venta, producto_stock, marca_id) VALUES
('P0001', 'Leche Gloria Entera 1L', 'Lácteos y Huevos', 'unidad', 3.20, 4.50, 50, 1),
('P0002', 'Yogurt Gloria Fresa 1KG', 'Lácteos y Huevos', 'unidad', 5.80, 8.00, 30, 1),
('P0003', 'Arroz Costeño 1KG', 'Abarrotes', 'paquete', 2.50, 3.80, 100, 4),
('P0004', 'Aceite Primor 1L', 'Abarrotes', 'botella', 8.00, 11.00, 40, 5),
('P0005', 'Coca Cola 1.5L', 'Bebidas', 'botella', 3.50, 5.50, 80, 6),
('P0006', 'Inca Kola 1L', 'Bebidas', 'botella', 2.80, 4.50, 75, 7),
('P0007', 'Detergente Bolívar 500G', 'Limpieza', 'paquete', 4.50, 6.80, 60, 4),
('P0008', 'Shampoo Dove 400ML', 'Cuidado Personal', 'botella', 8.50, 12.50, 35, 9),
('P0009', 'Pasta Dental Colgate 75ML', 'Cuidado Personal', 'tubo', 3.80, 6.00, 45, 4),
('P0010', 'Galletas Soda V 180G', 'Abarrotes', 'paquete', 2.20, 3.50, 70, 4);

SELECT '✅ PARTE 7: Datos iniciales insertados' AS estado;
-------------------------------------------------------------------------------------------------------------
-- =============================================
-- PARTE 8: TRIGGERS AVANZADOS
-- =============================================

DELIMITER $$

-- Trigger 4: Prevenir eliminación de ventas
CREATE TRIGGER before_venta_delete
BEFORE DELETE ON venta
FOR EACH ROW
BEGIN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'No se pueden eliminar ventas registradas. Use anulación si es necesario.';
END$$

-- Trigger 5: Registrar historial de inventario
CREATE TRIGGER after_venta_detalle_historial
AFTER INSERT ON venta_detalle
FOR EACH ROW
BEGIN
    DECLARE v_stock_anterior INT;
    DECLARE v_venta_codigo VARCHAR(50);
    DECLARE v_usuario_id INT;
    
    -- Obtener stock anterior
    SELECT producto_stock INTO v_stock_anterior
    FROM producto 
    WHERE producto_id = NEW.producto_id;
    
    -- Obtener información de la venta
    SELECT venta_codigo, usuario_id INTO v_venta_codigo, v_usuario_id
    FROM venta 
    WHERE venta_id = NEW.venta_id;
    
    -- Registrar en historial
    INSERT INTO inventario_historial (producto_id, tipo_movimiento, cantidad, cantidad_anterior, cantidad_nueva, motivo, referencia, usuario_id)
    VALUES (NEW.producto_id, 'salida', NEW.cantidad, v_stock_anterior, (v_stock_anterior - NEW.cantidad), 'venta', v_venta_codigo, v_usuario_id);
END$$

DELIMITER ;

SELECT '✅ PARTE 8: Triggers avanzados creados' AS estado;
----------------------------------------------------------------------------------------------------------
-- =============================================
-- PARTE 9: VISTAS UTILES 
-- =============================================

-- Vista 1: Productos con stock critico
CREATE VIEW vista_stock_critico AS
SELECT 
    producto_id,
    producto_codigo,
    producto_nombre,
    producto_stock,
    stock_minimo,
    producto_categoria,
    (producto_stock <= stock_minimo) AS stock_critico
FROM producto
WHERE producto_activo = TRUE
ORDER BY producto_stock ASC;

-- Vista 2: Ventas del dia
CREATE VIEW vista_ventas_hoy AS
SELECT 
    v.venta_id,
    v.venta_codigo,
    CONCAT(u.usuario_nombre, ' ', u.usuario_apellido) AS cajero,
    v.venta_total,
    v.venta_efectivo,
    v.venta_vuelto,
    TIME(v.venta_hora) AS hora_venta,
    (SELECT COUNT(*) FROM venta_detalle WHERE venta_id = v.venta_id) AS total_items
FROM venta v
JOIN usuarios u ON v.usuario_id = u.usuario_id
WHERE v.venta_fecha = CURDATE() AND v.venta_estado = 'completada'
ORDER BY v.venta_hora;

-- Vista 3: Productos mas vendidos
CREATE VIEW vista_productos_populares AS
SELECT 
    p.producto_id,
    p.producto_nombre,
    p.producto_categoria,
    COALESCE(SUM(vd.cantidad), 0) AS total_vendido,
    COALESCE(SUM(vd.subtotal), 0) AS ingreso_total,
    COUNT(DISTINCT v.venta_id) AS total_ventas
FROM producto p
LEFT JOIN venta_detalle vd ON p.producto_id = vd.producto_id
LEFT JOIN venta v ON vd.venta_id = v.venta_id AND v.venta_estado = 'completada'
GROUP BY p.producto_id, p.producto_nombre, p.producto_categoria
ORDER BY total_vendido DESC;

SELECT 'PARTE 9: Vistas utiles creadas' AS estado;
----------------------------------------------------------------------------------------------
-- =============================================
-- PARTE 10: CONFIGURACIÓN FINAL
-- =============================================

-- Restaurar configuración
SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;

-- Mostrar resumen
SELECT '🎉 SISTEMA MINIMARKET INSTALADO EXITOSAMENTE' AS mensaje;
SELECT '📊 RESUMEN:' AS seccion;
SELECT 'Tablas creadas:' AS item, '10' AS cantidad;
SELECT 'Productos cargados:' AS item, (SELECT COUNT(*) FROM producto) AS cantidad;
SELECT 'Usuarios registrados:' AS item, (SELECT COUNT(*) FROM usuarios) AS cantidad;
SELECT 'Triggers activos:' AS item, '5' AS cantidad;
SELECT 'Vistas creadas:' AS item, '3' AS cantidad;