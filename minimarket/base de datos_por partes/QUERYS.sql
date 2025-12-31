-- =============================================
-- CONSULTAS SQL - SISTEMA MINIMARKET
-- Base de datos: minimarket_db
-- =============================================

-- CONSULTA 1: PRODUCTOS MÁS VENDIDOS DEL MES
SELECT 
    p.producto_id,
    p.producto_codigo AS 'Código',
    p.producto_nombre AS 'Producto',
    p.producto_categoria AS 'Categoría',
    SUM(vd.cantidad) AS 'Unidades_Vendidas',
    SUM(vd.subtotal) AS 'Ingreso_Total',
    COUNT(DISTINCT v.venta_id) AS 'Número_Ventas',
    ROUND(SUM(vd.subtotal) / SUM(vd.cantidad), 2) AS 'Precio_Promedio'
FROM producto p
INNER JOIN venta_detalle vd ON p.producto_id = vd.producto_id
INNER JOIN venta v ON vd.venta_id = v.venta_id
WHERE v.venta_estado = 'completada'
    AND v.venta_fecha >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
GROUP BY p.producto_id, p.producto_codigo, p.producto_nombre, p.producto_categoria
ORDER BY Unidades_Vendidas DESC
LIMIT 10;

-- CONSULTA 2: VENTAS DIARIAS CON DETALLE DE CAJEROS
SELECT 
    v.venta_fecha AS 'Fecha',
    CONCAT(u.usuario_nombre, ' ', u.usuario_apellido) AS 'Cajero',
    COUNT(v.venta_id) AS 'Total_Ventas',
    SUM(v.venta_total) AS 'Ingreso_Total',
    ROUND(AVG(v.venta_total), 2) AS 'Ticket_Promedio',
    SUM(v.venta_efectivo - v.venta_total) AS 'Vuelto_Total'
FROM venta v
INNER JOIN usuarios u ON v.usuario_id = u.usuario_id
WHERE v.venta_estado = 'completada'
    AND v.venta_fecha >= DATE_SUB(CURDATE(), INTERVAL 7 DAY)
GROUP BY v.venta_fecha, u.usuario_id, u.usuario_nombre, u.usuario_apellido
ORDER BY v.venta_fecha DESC, Ingreso_Total DESC;

-- CONSULTA 3: INVENTARIO CRÍTICO - PRODUCTOS CON STOCK BAJO
SELECT 
    p.producto_codigo AS 'Código',
    p.producto_nombre AS 'Producto',
    p.producto_categoria AS 'Categoría',
    p.producto_stock AS 'Stock_Actual',
    p.stock_minimo AS 'Stock_Mínimo',
    ROUND((p.producto_stock / p.stock_minimo) * 100, 2) AS 'Porcentaje_Stock',
    CASE 
        WHEN p.producto_stock = 0 THEN 'AGOTADO'
        WHEN p.producto_stock <= p.stock_minimo THEN 'CRÍTICO'
        WHEN p.producto_stock <= p.stock_minimo * 1.5 THEN 'BAJO'
        ELSE 'NORMAL'
    END AS 'Estado_Stock',
    p.producto_activo AS 'Activo'
FROM producto p
WHERE p.producto_stock <= p.stock_minimo * 2
    AND p.producto_activo = 1
ORDER BY p.producto_stock ASC, Porcentaje_Stock ASC;

-- CONSULTA 4: ANÁLISIS DE RENTABILIDAD POR PRODUCTO
SELECT 
    p.producto_codigo AS 'Código',
    p.producto_nombre AS 'Producto',
    p.producto_categoria AS 'Categoría',
    p.producto_precio_compra AS 'Precio_Compra',
    p.producto_precio_venta AS 'Precio_Venta',
    ROUND(p.producto_precio_venta - p.producto_precio_compra, 2) AS 'Ganancia_Unitaria',
    ROUND(((p.producto_precio_venta - p.producto_precio_compra) / p.producto_precio_compra) * 100, 2) AS 'Margen_Porcentaje',
    COALESCE(SUM(vd.cantidad), 0) AS 'Unidades_Vendidas',
    COALESCE(SUM(vd.subtotal), 0) AS 'Ingreso_Total',
    COALESCE(SUM(vd.cantidad * (p.producto_precio_venta - p.producto_precio_compra)), 0) AS 'Ganancia_Total'
FROM producto p
LEFT JOIN venta_detalle vd ON p.producto_id = vd.producto_id
LEFT JOIN venta v ON vd.venta_id = v.venta_id AND v.venta_estado = 'completada'
GROUP BY p.producto_id, p.producto_codigo, p.producto_nombre, p.producto_categoria, 
         p.producto_precio_compra, p.producto_precio_venta
ORDER BY Ganancia_Total DESC
LIMIT 15;

-- CONSULTA 5: HORARIOS PICO DE VENTAS
SELECT 
    HOUR(v.venta_hora) AS 'Hora_Día',
    COUNT(v.venta_id) AS 'Total_Ventas',
    SUM(v.venta_total) AS 'Ingreso_Total',
    ROUND(AVG(v.venta_total), 2) AS 'Ticket_Promedio',
    SUM(
        (SELECT COUNT(*) FROM venta_detalle vd WHERE vd.venta_id = v.venta_id)
    ) AS 'Total_Productos_Vendidos',
    ROUND(
        SUM((SELECT COUNT(*) FROM venta_detalle vd WHERE vd.venta_id = v.venta_id)) / 
        COUNT(v.venta_id), 2
    ) AS 'Productos_Por_Venta'
FROM venta v
WHERE v.venta_estado = 'completada'
    AND v.venta_fecha >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
GROUP BY HOUR(v.venta_hora)
ORDER BY Ingreso_Total DESC;

-- CONSULTA 6: CLIENTES FRECUENTES (MEJORES VENTAS)
SELECT 
    CONCAT(u.usuario_nombre, ' ', u.usuario_apellido) AS 'Cajero',
    u.usuario_rol AS 'Rol',
    COUNT(v.venta_id) AS 'Total_Ventas_Procesadas',
    SUM(v.venta_total) AS 'Total_Vendido',
    ROUND(AVG(v.venta_total), 2) AS 'Ticket_Promedio',
    MAX(v.venta_total) AS 'Venta_Más_Alta',
    ROUND(SUM(v.venta_total) / COUNT(DISTINCT DATE(v.venta_fecha)), 2) AS 'Promedio_Diario'
FROM venta v
INNER JOIN usuarios u ON v.usuario_id = u.usuario_id
WHERE v.venta_estado = 'completada'
    AND v.venta_fecha >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
GROUP BY u.usuario_id, u.usuario_nombre, u.usuario_apellido, u.usuario_rol
ORDER BY Total_Vendido DESC;

-- CONSULTA 7: PRODUCTOS NUNCA VENDIDOS
SELECT 
    p.producto_codigo AS 'Código',
    p.producto_nombre AS 'Producto',
    p.producto_categoria AS 'Categoría',
    p.producto_precio_compra AS 'Precio_Compra',
    p.producto_precio_venta AS 'Precio_Venta',
    p.producto_stock AS 'Stock_Actual',
    p.stock_minimo AS 'Stock_Mínimo',
    p.fecha_creacion AS 'Fecha_Registro',
    DATEDIFF(CURDATE(), p.fecha_creacion) AS 'Días_Inventario'
FROM producto p
LEFT JOIN venta_detalle vd ON p.producto_id = vd.producto_id
LEFT JOIN venta v ON vd.venta_id = v.venta_id AND v.venta_estado = 'completada'
WHERE vd.producto_id IS NULL
    AND p.producto_activo = 1
ORDER BY p.fecha_creacion DESC;

-- CONSULTA 8: TENDENCIA DE VENTAS POR DÍA DE LA SEMANA
SELECT 
    DAYNAME(v.venta_fecha) AS 'Día_Semana',
    COUNT(v.venta_id) AS 'Total_Ventas',
    SUM(v.venta_total) AS 'Ingreso_Total',
    ROUND(AVG(v.venta_total), 2) AS 'Ticket_Promedio',
    SUM(v.venta_efectivo - v.venta_total) AS 'Vuelto_Total',
    MIN(v.venta_total) AS 'Venta_Mínima',
    MAX(v.venta_total) AS 'Venta_Máxima'
FROM venta v
WHERE v.venta_estado = 'completada'
    AND v.venta_fecha >= DATE_SUB(CURDATE(), INTERVAL 60 DAY)
GROUP BY DAYNAME(v.venta_fecha), DAYOFWEEK(v.venta_fecha)
ORDER BY DAYOFWEEK(v.venta_fecha);

-- CONSULTA 9: EFICIENCIA DE PROVEEDORES
SELECT 
    pr.proveedor_nombre AS 'Proveedor',
    pr.proveedor_ruc AS 'RUC',
    pr.proveedor_telefono AS 'Teléfono',
    COUNT(p.producto_id) AS 'Total_Productos',
    SUM(p.producto_stock) AS 'Stock_Total',
    ROUND(AVG(p.producto_precio_venta - p.producto_precio_compra), 2) AS 'Margen_Promedio',
    COALESCE(SUM(vd.cantidad), 0) AS 'Unidades_Vendidas',
    COALESCE(SUM(vd.subtotal), 0) AS 'Ingreso_Generado'
FROM proveedor pr
LEFT JOIN producto p ON pr.proveedor_id = p.proveedor_id
LEFT JOIN venta_detalle vd ON p.producto_id = vd.producto_id
LEFT JOIN venta v ON vd.venta_id = v.venta_id AND v.venta_estado = 'completada'
WHERE pr.proveedor_activo = 1
GROUP BY pr.proveedor_id, pr.proveedor_nombre, pr.proveedor_ruc, pr.proveedor_telefono
ORDER BY Unidades_Vendidas DESC;

-- CONSULTA 10: ANÁLISIS COMPARATIVO MENSUAL
SELECT 
    DATE_FORMAT(v.venta_fecha, '%Y-%m') AS 'Mes_Año',
    COUNT(v.venta_id) AS 'Total_Ventas',
    SUM(v.venta_total) AS 'Ingreso_Total',
    ROUND(AVG(v.venta_total), 2) AS 'Ticket_Promedio',
    SUM(v.venta_efectivo - v.venta_total) AS 'Vuelto_Total',
    COUNT(DISTINCT v.usuario_id) AS 'Cajeros_Activos',
    (SELECT COUNT(*) FROM venta v2 
     WHERE DATE_FORMAT(v2.venta_fecha, '%Y-%m') = DATE_FORMAT(v.venta_fecha, '%Y-%m')
     AND v2.venta_total > 100) AS 'Ventas_Mayores_100'
FROM venta v
WHERE v.venta_estado = 'completada'
    AND v.venta_fecha >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
GROUP BY DATE_FORMAT(v.venta_fecha, '%Y-%m')
ORDER BY Mes_Año DESC;

-- CONSULTA EXTRA 11: PRODUCTOS CON MEJOR ROTACIÓN
SELECT 
    p.producto_codigo AS 'Código',
    p.producto_nombre AS 'Producto',
    p.producto_categoria AS 'Categoría',
    p.producto_stock AS 'Stock_Actual',
    COALESCE(SUM(vd.cantidad), 0) AS 'Unidades_Vendidas',
    CASE 
        WHEN p.producto_stock = 0 THEN 0
        ELSE COALESCE(SUM(vd.cantidad), 0) / p.producto_stock 
    END AS 'Indice_Rotación',
    CASE 
        WHEN COALESCE(SUM(vd.cantidad), 0) = 0 THEN 'SIN VENTAS'
        WHEN (COALESCE(SUM(vd.cantidad), 0) / p.producto_stock) > 2 THEN 'ALTA ROTACIÓN'
        WHEN (COALESCE(SUM(vd.cantidad), 0) / p.producto_stock) > 1 THEN 'MEDIA ROTACIÓN'
        ELSE 'BAJA ROTACIÓN'
    END AS 'Categoria_Rotación'
FROM producto p
LEFT JOIN venta_detalle vd ON p.producto_id = vd.producto_id
LEFT JOIN venta v ON vd.venta_id = v.venta_id AND v.venta_estado = 'completada'
WHERE p.producto_activo = 1
    AND v.venta_fecha >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
GROUP BY p.producto_id, p.producto_codigo, p.producto_nombre, p.producto_categoria, p.producto_stock
HAVING Unidades_Vendidas > 0
ORDER BY Indice_Rotación DESC
LIMIT 15;

-- CONSULTA EXTRA 12: DETECCIÓN DE ANOMALÍAS EN VENTAS
SELECT 
    v.venta_id,
    v.venta_codigo,
    v.venta_fecha,
    v.venta_total,
    v.venta_efectivo,
    v.venta_vuelto,
    (SELECT COUNT(*) FROM venta_detalle vd WHERE vd.venta_id = v.venta_id) AS 'Items_Vendidos',
    CASE 
        WHEN v.venta_total > 500 THEN 'VENTA ALTA'
        WHEN v.venta_total < 10 THEN 'VENTA BAJA'
        WHEN v.venta_efectivo < v.venta_total THEN 'PAGO INSUFICIENTE'
        ELSE 'NORMAL'
    END AS 'Tipo_Anomalía'
FROM venta v
WHERE v.venta_estado = 'completada'
    AND (
        v.venta_total > 500 
        OR v.venta_total < 10 
        OR v.venta_efectivo < v.venta_total
    )
ORDER BY v.venta_fecha DESC;