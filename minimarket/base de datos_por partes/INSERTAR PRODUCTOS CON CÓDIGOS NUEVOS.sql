-- =============================================
-- PARTE 5 INSERTAR PRODUCTOS CON CÓDIGOS NUEVOS
-- =============================================
USE minimarket_db;
-- Insertar más productos con códigos nuevos
INSERT IGNORE INTO producto (
    producto_codigo, producto_nombre, producto_descripcion, producto_categoria, 
    producto_unidad, producto_precio_compra, producto_precio_venta, 
    producto_stock, stock_minimo, producto_activo, marca_id, proveedor_id
) VALUES
('P0111', 'Pollo Entero San Fernando', 'Pollo entero fresco', 'Carnes y Embutidos', 'unidad', 12.00, 16.00, 15, 3, 1, 10, 5),
('P0112', 'Jamón de Pavo', 'Jamón de pavo en rebanadas', 'Carnes y Embutidos', 'paquete', 8.50, 12.00, 25, 5, 1, 10, 5),
('P0113', 'Pan de Molde Bimbo', 'Pan de molde integral', 'Panadería y Pastelería', 'paquete', 4.20, 6.50, 30, 8, 1, 10, 5),
('P0114', 'Croissants', 'Croissants de mantequilla', 'Panadería y Pastelería', 'paquete', 3.50, 5.50, 20, 5, 1, 10, 5),
('P0115', 'Manzana Roja', 'Manzana roja importada', 'Frutas y Verduras', 'kilo', 3.80, 6.00, 40, 10, 1, 10, 5),
('P0116', 'Plátano de Seda', 'Plátano orgánico', 'Frutas y Verduras', 'kilo', 2.50, 4.00, 35, 8, 1, 10, 5),
('P0117', 'Leche de Almendras', 'Leche vegetal de almendras', 'Lácteos Alternativos', 'litro', 6.50, 9.50, 18, 5, 1, 2, 1),
('P0118', 'Hamburguesas de Res', 'Hamburguesas de res congeladas', 'Congelados', 'paquete', 7.80, 11.50, 22, 6, 1, 10, 5),
('P0119', 'Papas Fritas Congeladas', 'Papas fritas para freír', 'Congelados', 'paquete', 5.20, 8.00, 28, 7, 1, 10, 5),
('P0120', 'Cerveza Cusqueña', 'Cerveza rubia botella 620ml', 'Bebidas Alcohólicas', 'botella', 4.50, 7.50, 50, 15, 1, 10, 3);
USE minimarket_db;

INSERT IGNORE INTO producto (
    producto_codigo, producto_nombre, producto_descripcion, producto_categoria, 
    producto_unidad, producto_precio_compra, producto_precio_venta, 
    producto_stock, stock_minimo, producto_activo, marca_id, proveedor_id
) VALUES
('P0121', 'Vino Tinto Tacama', 'Vino tinto selección', 'Bebidas Alcohólicas', 'botella', 18.00, 25.00, 20, 5, 1, 10, 3),
('P0122', 'Chocolate La Iberica', 'Tableta de chocolate 50% cacao', 'Dulces y Chocolates', 'unidad', 4.80, 7.50, 45, 12, 1, 10, 5),
('P0123', 'Caramelos Surtidos', 'Mezcla de caramelos de frutas', 'Dulces y Chocolates', 'bolsa', 3.20, 5.00, 60, 20, 1, 10, 5),
('P0124', 'Alimento para Perro Pedigree', 'Alimento adulto raza pequeña', 'Mascotas', 'bolsa', 25.00, 35.00, 15, 4, 1, 10, 5),
('P0125', 'Alimento para Gato Whiskas', 'Alimento húmedo para gatos', 'Mascotas', 'lata', 2.80, 4.50, 40, 10, 1, 10, 5),
('P0126', 'Detergente Líquido Cif', 'Detergente para ropa', 'Limpieza', 'botella', 7.50, 11.00, 25, 6, 1, 4, 4),
('P0127', 'Desinfectante Ayudín', 'Desinfectante multiusos', 'Limpieza', 'botella', 5.80, 8.50, 30, 8, 1, 4, 4),
('P0128', 'Shampoo Head & Shoulders', 'Shampoo anticaspa', 'Cuidado Personal', 'botella', 9.20, 14.00, 22, 5, 1, 4, 4),
('P0129', 'Crema Corporal Nivea', 'Crema hidratante para cuerpo', 'Cuidado Personal', 'frasco', 6.50, 10.00, 28, 7, 1, 4, 4),
('P0130', 'Jugo de Naranja Frugos', 'Jugo de naranja natural', 'Bebidas', 'caja', 4.20, 6.50, 35, 10, 1, 4, 3);
------------------------------------------------------------------------------------------------------------------------------------

-- =============================================
-- PARTE 7 CORREGIDA: INSERTAR VENTAS CON CÓDIGOS NUEVOS
-- =============================================

USE minimarket_db;
-- Insertar más ventas con códigos nuevos
INSERT IGNORE INTO venta (venta_codigo, venta_fecha, venta_hora, venta_subtotal, venta_igv, venta_total, venta_efectivo, venta_vuelto, venta_estado, usuario_id) VALUES
('V1001', '2025-10-24', '08:15:00', 45.50, 8.19, 53.69, 60.00, 6.31, 'completada', 3),
('V1002', '2025-10-24', '09:30:00', 28.80, 5.18, 33.98, 40.00, 6.02, 'completada', 4),
('V1003', '2025-10-24', '10:45:00', 67.20, 12.10, 79.30, 80.00, 0.70, 'completada', 3),
('V1004', '2025-10-24', '11:20:00', 22.50, 4.05, 26.55, 30.00, 3.45, 'completada', 4),
('V1005', '2025-10-24', '12:15:00', 89.70, 16.15, 105.85, 110.00, 4.15, 'completada', 3),
('V1006', '2025-10-24', '13:40:00', 34.20, 6.16, 40.36, 50.00, 9.64, 'completada', 4),
('V1007', '2025-10-24', '14:25:00', 56.80, 10.22, 67.02, 70.00, 2.98, 'completada', 3),
('V1008', '2025-10-24', '15:10:00', 41.30, 7.43, 48.73, 50.00, 1.27, 'completada', 4),
('V1009', '2025-10-24', '16:35:00', 73.90, 13.30, 87.20, 100.00, 12.80, 'completada', 3),
('V1010', '2025-10-24', '17:20:00', 29.60, 5.33, 34.93, 40.00, 5.07, 'completada', 4);

----------------------------------------------------------------------------------------------------------

USE minimarket_db;

-- =============================================
-- PARTE 8: INSERTAR DETALLES PARA VENTAS 24-31
-- =============================================

-- Insertar detalles para las ventas nuevas (24-31)
INSERT IGNORE INTO venta_detalle (venta_id, producto_id, cantidad, precio_unitario, subtotal) VALUES
(24, 3, 2, 3.80, 7.60), (24, 5, 1, 5.50, 5.50), (24, 8, 1, 12.50, 12.50), (24, 10, 2, 3.50, 7.00), (24, 1, 1, 4.50, 4.50),
(25, 1, 1, 4.50, 4.50), (25, 4, 1, 11.00, 11.00), (25, 6, 2, 4.50, 9.00), (25, 9, 3, 6.00, 18.00), (25, 2, 1, 8.00, 8.00),
(26, 2, 1, 8.00, 8.00), (26, 7, 1, 6.80, 6.80), (26, 5, 1, 5.50, 5.50), (26, 8, 1, 12.50, 12.50),
(27, 3, 3, 3.80, 11.40), (27, 5, 2, 5.50, 11.00), (27, 8, 2, 12.50, 25.00), (27, 10, 3, 3.50, 10.50),
(28, 4, 1, 11.00, 11.00), (28, 6, 1, 4.50, 4.50), (28, 9, 2, 6.00, 12.00), (28, 2, 1, 8.00, 8.00), (28, 7, 1, 6.80, 6.80),
(29, 1, 2, 4.50, 9.00), (29, 5, 1, 5.50, 5.50), (29, 7, 1, 6.80, 6.80), (29, 8, 1, 12.50, 12.50), (29, 10, 2, 3.50, 7.00),
(30, 3, 1, 3.80, 3.80), (30, 6, 2, 4.50, 9.00), (30, 8, 1, 12.50, 12.50), (30, 10, 1, 3.50, 3.50), (30, 1, 1, 4.50, 4.50),
(31, 4, 2, 11.00, 22.00), (31, 5, 3, 5.50, 16.50), (31, 9, 1, 6.00, 6.00), (31, 2, 1, 8.00, 8.00), (31, 7, 1, 6.80, 6.80);