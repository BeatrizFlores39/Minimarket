
-- =============================================
-- PARTE 9: VERIFICACIÓN FINAL
-- =============================================
USE minimarket_db;

-- Verificar total de registros
SELECT 'Categorías' as tabla, COUNT(*) as total FROM categoria
UNION ALL SELECT 'Marcas', COUNT(*) FROM marca
UNION ALL SELECT 'Productos', COUNT(*) FROM producto
UNION ALL SELECT 'Proveedores', COUNT(*) FROM proveedor
UNION ALL SELECT 'Usuarios', COUNT(*) FROM usuarios
UNION ALL SELECT 'Ventas', COUNT(*) FROM venta
UNION ALL SELECT 'Detalle Ventas', COUNT(*) FROM venta_detalle
UNION ALL SELECT 'Historial Inventario', COUNT(*) FROM inventario_historial;

-- Verificar que las restricciones funcionan
SELECT 'Productos con stock negativo:' as verificacion;
SELECT producto_id, producto_nombre, producto_stock 
FROM producto WHERE producto_stock < 0;

SELECT 'Productos con precio venta < compra:' as verificacion;
SELECT producto_id, producto_nombre, producto_precio_compra, producto_precio_venta
FROM producto WHERE producto_precio_venta < producto_precio_compra;

-- Mostrar productos más vendidos
SELECT * FROM vista_productos_populares LIMIT 10;

-- Mostrar stock crítico
SELECT * FROM vista_stock_critico WHERE stock_critico = 1;

-- Mostrar ventas por día
SELECT * FROM vista_ventas_por_dia;

-- Mostrar productos rentables
SELECT * FROM vista_productos_rentables;

-- Mostrar productos con bajo stock
SELECT * FROM vista_productos_bajo_stock WHERE estado_stock IN ('AGOTADO', 'CRÍTICO', 'BAJO');