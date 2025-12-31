<?php
// 1. INICIALIZACIÓN Y SEGURIDAD
include '../../includes/auth.php';
include '../../config/database.php';
redirectIfNotLogged();

$database = new Database();
$db = $database->getConnection();
$usuario_id = $_SESSION['usuario_id']; // El ID del cajero/admin logueado

// Variables para mensajes
$mensaje = '';
$tipo_mensaje = ''; // 'success' o 'error'

// 2. PROCESAR EL FORMULARIO (CUANDO LE DAS A "COBRAR")
if ($_SERVER['REQUEST_METHOD'] == 'POST' && isset($_POST['accion']) && $_POST['accion'] == 'procesar_venta') {
    try {
        // --- INICIO DE TRANSACCIÓN ---
        $db->beginTransaction();

        // A. Validar datos básicos
        $efectivo = floatval($_POST['efectivo']);
        $carrito_json = $_POST['carrito_json'];
        $productos_carrito = json_decode($carrito_json, true);

        if (empty($productos_carrito)) {
            throw new Exception("El carrito está vacío. Agrega productos antes de cobrar.");
        }

        // B. Calcular totales
        $total_venta = 0;
        foreach ($productos_carrito as $item) {
            $total_venta += $item['precio'] * $item['cantidad'];
        }

        if ($efectivo < $total_venta) {
            throw new Exception("Dinero insuficiente. Faltan S/ " . number_format($total_venta - $efectivo, 2));
        }

        $vuelto = $efectivo - $total_venta;
        $codigo_venta = 'V-' . date('Ymd') . '-' . rand(1000, 9999);

        // C. Insertar Cabecera de Venta
        $query_venta = "INSERT INTO venta (usuario_id, venta_codigo, venta_fecha, venta_hora, venta_total, venta_efectivo, venta_vuelto, venta_estado) 
                        VALUES (?, ?, CURDATE(), CURTIME(), ?, ?, ?, 'completada')";
        $stmt_venta = $db->prepare($query_venta);
        $stmt_venta->execute([$usuario_id, $codigo_venta, $total_venta, $efectivo, $vuelto]);
        
        // Obtenemos el ID de la venta recién creada
        $id_venta = $db->lastInsertId();

        // D. Insertar Detalles (Aquí tus TRIGGERS restarán el stock automáticamente)
        $query_detalle = "INSERT INTO venta_detalle (venta_id, producto_id, cantidad, precio_unitario, subtotal) 
                          VALUES (?, ?, ?, ?, ?)";
        $stmt_detalle = $db->prepare($query_detalle);

        foreach ($productos_carrito as $item) {
            $subtotal = $item['precio'] * $item['cantidad'];
            $stmt_detalle->execute([
                $id_venta,
                $item['id'],
                $item['cantidad'],
                $item['precio'],
                $subtotal
            ]);
        }

        // --- CONFIRMAR TRANSACCIÓN ---
        // Si llegamos aquí sin errores, guardamos todo permanentemente
        $db->commit();
        
        $mensaje = "✅ Venta registrada con éxito. Código: $codigo_venta";
        $tipo_mensaje = 'success';
        
        // Limpiamos el carrito en JS
        echo "<script>localStorage.removeItem('carritoVentas');</script>";

    } catch (Exception $e) {
        // --- REVERTIR TRANSACCIÓN ---
        // Si algo falló (ej. el Trigger de stock insuficiente), deshacemos todo
        $db->rollBack();
        $mensaje = "❌ Error al procesar venta: " . $e->getMessage();
        $tipo_mensaje = 'error';
    }
}

// 3. OBTENER LISTA DE PRODUCTOS (Para mostrar en pantalla)
// Consulta simple sin JOINs para evitar errores de columnas no encontradas
$query_productos = "SELECT * FROM producto WHERE producto_activo = 1 ORDER BY producto_nombre ASC";
$productos = $db->query($query_productos)->fetchAll(PDO::FETCH_ASSOC);

?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Punto de Venta | Minimarket</title>
    <link rel="stylesheet" href="../../css/style.css">
    <style>
        /* Estilos específicos para el POS (Punto de Venta) */
        .pos-wrapper { display: flex; gap: 20px; height: calc(100vh - 80px); padding: 10px; }
        
        /* Panel Izquierdo: Productos */
        .products-panel { flex: 7; overflow-y: auto; padding-right: 10px; }
        .products-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(140px, 1fr)); gap: 15px; }
        .product-card { 
            background: white; border: 1px solid #ddd; border-radius: 8px; 
            padding: 15px; text-align: center; cursor: pointer; transition: transform 0.2s;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
        }
        .product-card:hover { transform: translateY(-3px); border-color: #3498db; }
        .product-card.disabled { opacity: 0.5; cursor: not-allowed; background: #f8f9fa; }
        .price-tag { display: block; font-size: 1.2em; color: #2c3e50; font-weight: bold; margin: 10px 0; }
        .stock-tag { font-size: 0.85em; color: #7f8c8d; }

        /* Panel Derecho: Carrito */
        .cart-panel { 
            flex: 3; background: white; border-left: 2px solid #ecf0f1; 
            display: flex; flex-direction: column; padding: 20px; border-radius: 8px;
            box-shadow: -2px 0 10px rgba(0,0,0,0.05);
        }
        .cart-items-container { flex: 1; overflow-y: auto; margin-bottom: 15px; border-bottom: 2px solid #eee; }
        .cart-item { 
            display: flex; justify-content: space-between; align-items: center; 
            padding: 10px 0; border-bottom: 1px dashed #eee; 
        }
        .total-section { text-align: right; margin-bottom: 15px; }
        .total-amount { font-size: 2em; color: #27ae60; font-weight: bold; }
        
        .btn-cobrar { 
            background: #27ae60; color: white; border: none; padding: 15px; 
            width: 100%; font-size: 1.2em; border-radius: 5px; cursor: pointer; font-weight: bold;
        }
        .btn-cobrar:hover { background: #219150; }

        /* Mensajes */
        .alert { padding: 15px; margin-bottom: 20px; border-radius: 5px; color: white; text-align: center; font-weight: bold; }
        .alert.success { background-color: #27ae60; }
        .alert.error { background-color: #e74c3c; }
    </style>
</head>
<body>

    <?php include '../../includes/header.php'; ?>

    <div class="main-container">
        
        <?php if (!empty($mensaje)): ?>
            <div class="alert <?php echo $tipo_mensaje; ?>">
                <?php echo $mensaje; ?>
            </div>
        <?php endif; ?>

        <div class="pos-wrapper">
            
            <div class="products-panel">
                <h2 style="margin-bottom: 15px;">🛍️ Productos Disponibles</h2>
                <div class="products-grid">
                    <?php foreach ($productos as $p): 
                        $stock = $p['producto_stock'];
                        $sin_stock = $stock <= 0;
                    ?>
                        <div class="product-card <?php echo $sin_stock ? 'disabled' : ''; ?>" 
                             onclick="<?php echo $sin_stock ? '' : "agregarAlCarrito({$p['producto_id']}, '" . addslashes($p['producto_nombre']) . "', {$p['producto_precio_venta']}, $stock)"; ?>">
                            
                            <strong><?php echo htmlspecialchars($p['producto_nombre']); ?></strong>
                            <span class="price-tag">S/ <?php echo number_format($p['producto_precio_venta'], 2); ?></span>
                            
                            <?php if ($sin_stock): ?>
                                <span style="color:red; font-weight:bold;">AGOTADO</span>
                            <?php else: ?>
                                <span class="stock-tag">Stock: <?php echo $stock; ?></span>
                            <?php endif; ?>
                        </div>
                    <?php endforeach; ?>
                </div>
            </div>

            <div class="cart-panel">
                <h3 style="border-bottom: 2px solid #3498db; padding-bottom: 10px; margin-bottom: 10px;">🛒 Ticket de Venta</h3>
                
                <div class="cart-items-container" id="cart-container">
                    <p style="text-align: center; color: #aaa; margin-top: 20px;">El carrito está vacío</p>
                </div>

                <div class="total-section">
                    <small>Total a Pagar:</small>
                    <div class="total-amount" id="display-total">S/ 0.00</div>
                </div>

                <form method="POST" id="form-venta" onsubmit="return validarVenta()">
                    <input type="hidden" name="accion" value="procesar_venta">
                    <input type="hidden" name="carrito_json" id="input-carrito-json">
                    
                    <div style="margin-bottom: 15px;">
                        <label>Efectivo Recibido (S/):</label>
                        <input type="number" name="efectivo" id="input-efectivo" step="0.01" min="0" class="form-control" required style="width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 4px;">
                    </div>

                    <button type="submit" class="btn-cobrar">✅ COBRAR</button>
                </form>
            </div>

        </div>
    </div>

    <script>
        // Inicializamos el carrito (o lo recuperamos si recargó la página, opcional)
        let carrito = [];

        function agregarAlCarrito(id, nombre, precio, stockMaximo) {
            // Buscar si ya existe
            let itemExistente = carrito.find(item => item.id === id);

            if (itemExistente) {
                if (itemExistente.cantidad < stockMaximo) {
                    itemExistente.cantidad++;
                } else {
                    alert("⚠️ No puedes agregar más. Has alcanzado el límite de stock (" + stockMaximo + ").");
                    return;
                }
            } else {
                carrito.push({
                    id: id,
                    nombre: nombre,
                    precio: parseFloat(precio),
                    cantidad: 1,
                    stockMax: stockMaximo
                });
            }
            renderizarCarrito();
        }

        function eliminarDelCarrito(id) {
            carrito = carrito.filter(item => item.id !== id);
            renderizarCarrito();
        }

        function renderizarCarrito() {
            const container = document.getElementById('cart-container');
            const displayTotal = document.getElementById('display-total');
            const inputJson = document.getElementById('input-carrito-json');
            
            container.innerHTML = '';
            let total = 0;

            if (carrito.length === 0) {
                container.innerHTML = '<p style="text-align: center; color: #aaa; margin-top: 20px;">El carrito está vacío</p>';
            } else {
                carrito.forEach(item => {
                    let subtotal = item.cantidad * item.precio;
                    total += subtotal;

                    container.innerHTML += `
                        <div class="cart-item">
                            <div>
                                <strong>${item.nombre}</strong><br>
                                <small>${item.cantidad} x S/ ${item.precio.toFixed(2)}</small>
                            </div>
                            <div style="text-align: right;">
                                <div style="font-weight:bold;">S/ ${subtotal.toFixed(2)}</div>
                                <button onclick="eliminarDelCarrito(${item.id})" style="color: red; border: none; background: none; cursor: pointer; font-size: 0.9em;">(Eliminar)</button>
                            </div>
                        </div>
                    `;
                });
            }

            displayTotal.innerText = 'S/ ' + total.toFixed(2);
            // Guardamos el array de objetos como texto JSON para enviarlo a PHP
            inputJson.value = JSON.stringify(carrito);
        }

        function validarVenta() {
            if (carrito.length === 0) {
                alert("❌ El carrito está vacío.");
                return false;
            }
            
            let total = carrito.reduce((sum, item) => sum + (item.precio * item.cantidad), 0);
            let efectivo = parseFloat(document.getElementById('input-efectivo').value);

            if (isNaN(efectivo) || efectivo < total) {
                alert("❌ Dinero insuficiente. El total es S/ " + total.toFixed(2));
                return false;
            }

            return confirm("¿Confirmar venta por S/ " + total.toFixed(2) + "?");
        }
    </script>
</body>
</html>