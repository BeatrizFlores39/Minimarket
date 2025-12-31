-- =============================================
-- PARTE 1: RESTRICCIONES CHECK
-- =============================================
USE minimarket_db;
-- 1. Prevenir precio de venta menor al de compra
ALTER TABLE producto
ADD CONSTRAINT IF NOT EXISTS chk_precio_venta_mayor_compra 
CHECK (producto_precio_venta >= producto_precio_compra);

-- 2. Stock no puede ser negativo
ALTER TABLE producto
ADD CONSTRAINT IF NOT EXISTS chk_stock_no_negativo 
CHECK (producto_stock >= 0);

-- 3. Precio de venta debe ser al menos 10% mayor al de compra
ALTER TABLE producto
ADD CONSTRAINT IF NOT EXISTS chk_margen_ganancia 
CHECK (producto_precio_venta >= producto_precio_compra * 1.1);

-- 4. Stock mínimo debe ser razonable
ALTER TABLE producto
ADD CONSTRAINT IF NOT EXISTS chk_stock_minimo_razonable 
CHECK (stock_minimo >= 0 AND stock_minimo <= 100);

-- 5. RUC debe tener 11 dígitos
ALTER TABLE proveedor
ADD CONSTRAINT IF NOT EXISTS chk_ruc_formato 
CHECK (proveedor_ruc REGEXP '^[0-9]{11}$');

-- 6. Email válido si está presente
ALTER TABLE usuarios
ADD CONSTRAINT IF NOT EXISTS chk_email_valido 
CHECK (usuario_email LIKE '%@%.%');

-- 7. El vuelto no puede ser negativo
ALTER TABLE venta
ADD CONSTRAINT IF NOT EXISTS chk_vuelto_no_negativo 
CHECK (venta_vuelto >= 0);

-- 8. El efectivo debe ser mayor o igual al total
ALTER TABLE venta
ADD CONSTRAINT IF NOT EXISTS chk_efectivo_suficiente 
CHECK (venta_efectivo >= venta_total);

-- 9. Cantidad en venta_detalle debe ser positiva
ALTER TABLE venta_detalle
ADD CONSTRAINT IF NOT EXISTS chk_cantidad_positiva 
CHECK (cantidad > 0);

-- 10. Precios deben ser positivos
ALTER TABLE producto
ADD CONSTRAINT IF NOT EXISTS chk_precios_positivos 
CHECK (producto_precio_compra > 0 AND producto_precio_venta > 0);

-- 11. Subtotal debe ser cantidad * precio_unitario
ALTER TABLE venta_detalle
ADD CONSTRAINT IF NOT EXISTS chk_subtotal_correcto 
CHECK (subtotal = cantidad * precio_unitario);
-------------------------------------------------------------------------------------
-- =============================================
-- PARTE 2: TRIGGERS ADICIONALES
-- =============================================

USE minimarket_db;
DELIMITER $$

-- Trigger: Actualizar estado de producto cuando stock es cero
CREATE TRIGGER IF NOT EXISTS update_producto_agotado
BEFORE UPDATE ON producto
FOR EACH ROW
BEGIN
    IF NEW.producto_stock = 0 AND OLD.producto_stock > 0 THEN
        SET NEW.producto_activo = 0;
    END IF;
    
    IF NEW.producto_stock > 0 AND OLD.producto_activo = 0 THEN
        SET NEW.producto_activo = 1;
    END IF;
END$$
------------------------------------------------------------------------------------------

-- =============================================
-- PARTE 3: VISTAS ADICIONALES 
-- =============================================
USE minimarket_db;
-- Vista: Productos con bajo stock
CREATE OR REPLACE VIEW vista_productos_bajo_stock AS
SELECT 
    p.producto_id,
    p.producto_codigo,
    p.producto_nombre,
    p.producto_categoria,
    p.producto_stock,
    p.stock_minimo,
    ROUND((p.producto_stock / p.stock_minimo) * 100, 2) as porcentaje_stock,
    CASE 
        WHEN p.producto_stock = 0 THEN 'AGOTADO'
        WHEN p.producto_stock <= p.stock_minimo THEN 'CRÍTICO'
        WHEN p.producto_stock <= (p.stock_minimo * 2) THEN 'BAJO'
        ELSE 'NORMAL'
    END as estado_stock
FROM producto p
WHERE p.producto_activo = 1
ORDER BY p.producto_stock ASC;

-- Vista: Ventas por día
CREATE OR REPLACE VIEW vista_ventas_por_dia AS
SELECT 
    venta_fecha,
    COUNT(*) as total_ventas,
    SUM(venta_total) as ingreso_total,
    AVG(venta_total) as promedio_venta,
    MAX(venta_total) as venta_maxima,
    MIN(venta_total) as venta_minima
FROM venta
WHERE venta_estado = 'completada'
GROUP BY venta_fecha
ORDER BY venta_fecha DESC;
------------------------------------------------------------------

-- =============================================
-- PARTE 4: VISTA PRODUCTOS RENTABLES
-- =============================================

USE minimarket_db;
-- Vista: Top 10 productos más rentables
CREATE OR REPLACE VIEW vista_productos_rentables AS
SELECT 
    p.producto_id,
    p.producto_nombre,
    p.producto_categoria,
    p.producto_precio_compra,
    p.producto_precio_venta,
    (p.producto_precio_venta - p.producto_precio_compra) as ganancia_unitaria,
    ROUND(((p.producto_precio_venta - p.producto_precio_compra) / p.producto_precio_compra * 100), 2) as margen_porcentaje,
    COALESCE(SUM(vd.cantidad), 0) as total_vendido,
    COALESCE(SUM(vd.subtotal), 0) as ingreso_total,
    COALESCE(SUM(vd.cantidad * (p.producto_precio_venta - p.producto_precio_compra)), 0) as ganancia_total
FROM producto p
LEFT JOIN venta_detalle vd ON p.producto_id = vd.producto_id
LEFT JOIN venta v ON vd.venta_id = v.venta_id AND v.venta_estado = 'completada'
GROUP BY p.producto_id, p.producto_nombre, p.producto_categoria, p.producto_precio_compra, p.producto_precio_venta
ORDER BY ganancia_total DESC
LIMIT 10;