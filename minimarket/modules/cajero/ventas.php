<?php
include '../../includes/auth.php';
include '../../config/database.php';
redirectIfNotLogged();

$database = new Database();
$db = $database->getConnection();

$usuario_id = $_SESSION['usuario_id'];
$success = '';
$error = '';

// Procesar venta
if ($_POST && isset($_POST['procesar_venta'])) {
    try {
        $db->beginTransaction();
        
        // Generar código de venta
        $venta_codigo = 'V' . date('YmdHis');
        
        // Obtener productos del formulario
        $productos = [];
        $subtotal = 0;
        
        // Buscar productos por código o nombre
        foreach ($_POST['producto_id'] as $index => $producto_id) {
            if (!empty($producto_id) && $_POST['cantidad'][$index] > 0) {
                $cantidad = intval($_POST['cantidad'][$index]);
                
                // Buscar producto en la base de datos
                $query = "SELECT * FROM producto WHERE producto_id = ? AND producto_activo = 1";
                $stmt = $db->prepare($query);
                $stmt->execute([$producto_id]);
                $producto = $stmt->fetch(PDO::FETCH_ASSOC);
                
                if ($producto) {
                    if ($producto['producto_stock'] < $cantidad) {
                        throw new Exception("Stock insuficiente para: " . $producto['producto_nombre'] . " (Stock: " . $producto['producto_stock'] . ")");
                    }
                    
                    $precio_venta = $producto['producto_precio_venta'];
                    $subtotal_item = $precio_venta * $cantidad;
                    $subtotal += $subtotal_item;
                    
                    $productos[] = [
                        'id' => $producto_id,
                        'nombre' => $producto['producto_nombre'],
                        'precio' => $precio_venta,
                        'cantidad' => $cantidad,
                        'subtotal' => $subtotal_item
                    ];
                }
            }
        }
        
        if (empty($productos)) {
            throw new Exception("No hay productos para vender");
        }
        
        // Calcular totales
        $igv = $subtotal * 0.18;
        $total = $subtotal + $igv;
        $efectivo = floatval($_POST['efectivo']);
        $vuelto = $efectivo - $total;
        
        // Validar efectivo
        if ($efectivo < $total) {
            throw new Exception("Efectivo insuficiente. Total: S/ " . number_format($total, 2) . ", Recibido: S/ " . number_format($efectivo, 2));
        }
        
        // Insertar venta
        $query = "INSERT INTO venta (venta_codigo, venta_fecha, venta_hora, venta_subtotal, venta_igv, venta_total, venta_efectivo, venta_vuelto, usuario_id) 
                  VALUES (?, CURDATE(), CURTIME(), ?, ?, ?, ?, ?, ?)";
        $stmt = $db->prepare($query);
        $stmt->execute([$venta_codigo, $subtotal, $igv, $total, $efectivo, $vuelto, $usuario_id]);
        
        $venta_id = $db->lastInsertId();
        
        // Insertar detalles y actualizar stock
        foreach ($productos as $producto) {
            // Insertar detalle
            $query = "INSERT INTO venta_detalle (venta_id, producto_id, cantidad, precio_unitario, subtotal) 
                      VALUES (?, ?, ?, ?, ?)";
            $stmt = $db->prepare($query);
            $stmt->execute([$venta_id, $producto['id'], $producto['cantidad'], $producto['precio'], $producto['subtotal']]);
            
            // Actualizar stock
            $query = "UPDATE producto SET producto_stock = producto_stock - ? WHERE producto_id = ?";
            $stmt = $db->prepare($query);
            $stmt->execute([$producto['cantidad'], $producto['id']]);
        }
        
        $db->commit();
        $success = "✅ Venta registrada exitosamente! Código: $venta_codigo - Total: S/ " . number_format($total, 2) . " - Vuelto: S/ " . number_format($vuelto, 2);
        
    } catch (Exception $e) {
        $db->rollBack();
        $error = "❌ Error: " . $e->getMessage();
    }
}

// Obtener productos para búsqueda
$productos = $db->query("SELECT producto_id, producto_codigo, producto_nombre, producto_precio_venta, producto_stock FROM producto WHERE producto_activo = 1 ORDER BY producto_nombre")->fetchAll(PDO::FETCH_ASSOC);
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registro de Ventas - Cajero</title>
    <link rel="stylesheet" href="../../css/style.css">
    <style>
        .ventas-simple {
            max-width: 1000px;
            margin: 0 auto;
            padding: 20px;
        }
        .header-ventas {
            text-align: center;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
        }
        .form-venta {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        .producto-row {
            display: grid;
            grid-template-columns: 2fr 1fr 1fr 1fr auto;
            gap: 10px;
            align-items: end;
            margin-bottom: 15px;
            padding: 15px;
            border: 1px solid #e1e8ed;
            border-radius: 8px;
        }
        .totales-section {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin: 20px 0;
        }
        .total-line {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            font-size: 1.1em;
        }
        .total-final {
            font-size: 1.3em;
            font-weight: bold;
            color: #2c3e50;
            border-top: 2px solid #34495e;
            padding-top: 10px;
        }
        .btn-agregar {
            background: #27ae60;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            margin-bottom: 15px;
        }
        .btn-eliminar {
            background: #e74c3c;
            color: white;
            border: none;
            padding: 8px 12px;
            border-radius: 5px;
            cursor: pointer;
        }
        .search-product {
            position: relative;
        }
        .search-results {
            position: absolute;
            top: 100%;
            left: 0;
            right: 0;
            background: white;
            border: 1px solid #ddd;
            border-radius: 5px;
            max-height: 200px;
            overflow-y: auto;
            z-index: 1000;
            display: none;
        }
        .search-item {
            padding: 10px;
            cursor: pointer;
            border-bottom: 1px solid #eee;
        }
        .search-item:hover {
            background: #f8f9fa;
        }
        .product-info {
            font-size: 0.9em;
            color: #666;
        }
    </style>
</head>
<body>
    <div class="ventas-simple">
        <!-- Header -->
        <div class="header-ventas">
            <h1>🏪 MINIMARKET PRO - CAJERO</h1>
            <h2>💰 Registro de Ventas</h2>
            <p>Escribe los productos que se están vendiendo</p>
        </div>

        <?php if ($success): ?>
            <div class="alert success">
                <?php echo $success; ?>
            </div>
        <?php endif; ?>
        
        <?php if ($error): ?>
            <div class="alert error">
                <?php echo $error; ?>
            </div>
        <?php endif; ?>

        <!-- Formulario de Venta -->
        <form method="POST" class="form-venta" id="formVenta">
            <h3>📝 Productos a Vender</h3>
            
            <!-- Botón para agregar más productos -->
            <button type="button" class="btn-agregar" onclick="agregarProducto()">➕ Agregar Producto</button>
            
            <!-- Contenedor de productos -->
            <div id="productosContainer">
                <!-- Fila de producto inicial -->
                <div class="producto-row" id="productoRow_0">
                    <div class="search-product">
                        <label>Producto:</label>
                        <input type="text" class="producto-search" placeholder="Buscar producto..." 
                               oninput="buscarProducto(this)" data-index="0">
                        <input type="hidden" name="producto_id[]" id="productoId_0">
                        <div class="search-results" id="searchResults_0"></div>
                        <div id="productoInfo_0" class="product-info"></div>
                    </div>
                    
                    <div>
                        <label>Precio Unitario:</label>
                        <input type="number" step="0.01" name="precio[]" id="precio_0" readonly 
                               style="background: #f8f9fa;">
                    </div>
                    
                    <div>
                        <label>Stock Disponible:</label>
                        <input type="number" name="stock[]" id="stock_0" readonly 
                               style="background: #f8f9fa;">
                    </div>
                    
                    <div>
                        <label>Cantidad:</label>
                        <input type="number" name="cantidad[]" min="1" value="1" 
                               oninput="calcularSubtotal(0)">
                    </div>
                    
                    <div>
                        <label>Subtotal:</label>
                        <input type="number" step="0.01" name="subtotal[]" id="subtotal_0" readonly 
                               style="background: #f8f9fa; font-weight: bold;">
                    </div>
                </div>
            </div>

            <!-- Sección de totales -->
            <div class="totales-section">
                <div class="total-line">
                    <span>Subtotal:</span>
                    <span id="totalSubtotal">S/ 0.00</span>
                </div>
                <div class="total-line">
                    <span>IGV (18%):</span>
                    <span id="totalIgv">S/ 0.00</span>
                </div>
                <div class="total-line total-final">
                    <span>TOTAL A PAGAR:</span>
                    <span id="totalFinal">S/ 0.00</span>
                </div>
                
                <div style="margin-top: 20px;">
                    <div class="form-group">
                        <label>💵 Efectivo Recibido:</label>
                        <input type="number" step="0.01" name="efectivo" id="efectivoInput" 
                               required oninput="calcularVuelto()" min="0">
                    </div>
                    <div id="vueltoInfo" style="padding: 10px; border-radius: 5px; margin: 10px 0; display: none;"></div>
                </div>
            </div>

            <button type="submit" name="procesar_venta" class="btn btn-success" style="width: 100%; padding: 15px; font-size: 1.2em;">
                ✅ REGISTRAR VENTA
            </button>
        </form>
    </div>

    <script>
        let contadorProductos = 0;
        const todosProductos = <?php echo json_encode($productos); ?>;

        // Buscar productos
        function buscarProducto(input) {
            const index = input.getAttribute('data-index');
            const searchTerm = input.value.toLowerCase();
            const resultsDiv = document.getElementById('searchResults_' + index);
            
            if (searchTerm.length < 2) {
                resultsDiv.style.display = 'none';
                return;
            }
            
            const filtered = todosProductos.filter(producto => 
                producto.producto_nombre.toLowerCase().includes(searchTerm) ||
                producto.producto_codigo.toLowerCase().includes(searchTerm)
            );
            
            resultsDiv.innerHTML = '';
            filtered.forEach(producto => {
                const div = document.createElement('div');
                div.className = 'search-item';
                div.innerHTML = `
                    <strong>${producto.producto_nombre}</strong><br>
                    <small>Código: ${producto.producto_codigo} | Precio: S/ ${producto.producto_precio_venta} | Stock: ${producto.producto_stock}</small>
                `;
                div.onclick = function() {
                    seleccionarProducto(index, producto);
                };
                resultsDiv.appendChild(div);
            });
            
            resultsDiv.style.display = 'block';
        }

        // Seleccionar producto
        function seleccionarProducto(index, producto) {
            document.getElementById('productoId_' + index).value = producto.producto_id;
            document.querySelector(`[data-index="${index}"]`).value = producto.producto_nombre;
            document.getElementById('precio_' + index).value = producto.producto_precio_venta;
            document.getElementById('stock_' + index).value = producto.producto_stock;
            document.getElementById('searchResults_' + index).style.display = 'none';
            
            // Actualizar información del producto
            document.getElementById('productoInfo_' + index).innerHTML = 
                `Código: ${producto.producto_codigo} | Stock: ${producto.producto_stock}`;
            
            calcularSubtotal(index);
        }

        // Calcular subtotal por producto
        function calcularSubtotal(index) {
            const precio = parseFloat(document.getElementById('precio_' + index).value) || 0;
            const cantidad = parseInt(document.getElementById('cantidad_' + index).value) || 0;
            const subtotal = precio * cantidad;
            
            document.getElementById('subtotal_' + index).value = subtotal.toFixed(2);
            calcularTotales();
        }

        // Calcular totales generales
        function calcularTotales() {
            let subtotal = 0;
            
            // Sumar todos los subtotales
            const subtotalInputs = document.querySelectorAll('input[name="subtotal[]"]');
            subtotalInputs.forEach(input => {
                subtotal += parseFloat(input.value) || 0;
            });
            
            const igv = subtotal * 0.18;
            const total = subtotal + igv;
            
            document.getElementById('totalSubtotal').textContent = 'S/ ' + subtotal.toFixed(2);
            document.getElementById('totalIgv').textContent = 'S/ ' + igv.toFixed(2);
            document.getElementById('totalFinal').textContent = 'S/ ' + total.toFixed(2);
            
            calcularVuelto();
        }

        // Calcular vuelto
        function calcularVuelto() {
            const totalFinal = parseFloat(document.getElementById('totalFinal').textContent.replace('S/ ', '')) || 0;
            const efectivo = parseFloat(document.getElementById('efectivoInput').value) || 0;
            const vuelto = efectivo - totalFinal;
            const vueltoInfo = document.getElementById('vueltoInfo');
            
            if (efectivo > 0) {
                vueltoInfo.style.display = 'block';
                if (efectivo >= totalFinal) {
                    vueltoInfo.style.background = '#d4edda';
                    vueltoInfo.style.color = '#155724';
                    vueltoInfo.innerHTML = `💰 Vuelto: S/ ${vuelto.toFixed(2)}`;
                } else {
                    vueltoInfo.style.background = '#f8d7da';
                    vueltoInfo.style.color = '#721c24';
                    vueltoInfo.innerHTML = `❌ Faltan: S/ ${Math.abs(vuelto).toFixed(2)}`;
                }
            } else {
                vueltoInfo.style.display = 'none';
            }
        }

        // Agregar nueva fila de producto
        function agregarProducto() {
            contadorProductos++;
            const newRow = document.createElement('div');
            newRow.className = 'producto-row';
            newRow.id = 'productoRow_' + contadorProductos;
            
            newRow.innerHTML = `
                <div class="search-product">
                    <label>Producto:</label>
                    <input type="text" class="producto-search" placeholder="Buscar producto..." 
                           oninput="buscarProducto(this)" data-index="${contadorProductos}">
                    <input type="hidden" name="producto_id[]" id="productoId_${contadorProductos}">
                    <div class="search-results" id="searchResults_${contadorProductos}"></div>
                    <div id="productoInfo_${contadorProductos}" class="product-info"></div>
                </div>
                
                <div>
                    <label>Precio Unitario:</label>
                    <input type="number" step="0.01" name="precio[]" id="precio_${contadorProductos}" readonly 
                           style="background: #f8f9fa;">
                </div>
                
                <div>
                    <label>Stock Disponible:</label>
                    <input type="number" name="stock[]" id="stock_${contadorProductos}" readonly 
                           style="background: #f8f9fa;">
                </div>
                
                <div>
                    <label>Cantidad:</label>
                    <input type="number" name="cantidad[]" min="1" value="1" 
                           oninput="calcularSubtotal(${contadorProductos})">
                </div>
                
                <div>
                    <label>Subtotal:</label>
                    <input type="number" step="0.01" name="subtotal[]" id="subtotal_${contadorProductos}" readonly 
                           style="background: #f8f9fa; font-weight: bold;">
                </div>
                
                <div>
                    <button type="button" class="btn-eliminar" onclick="eliminarFila(${contadorProductos})">✕</button>
                </div>
            `;
            
            document.getElementById('productosContainer').appendChild(newRow);
        }

        // Eliminar fila de producto
        function eliminarFila(index) {
            const row = document.getElementById('productoRow_' + index);
            if (row) {
                row.remove();
                calcularTotales();
            }
        }

        // Cerrar resultados de búsqueda al hacer clic fuera
        document.addEventListener('click', function(e) {
            if (!e.target.classList.contains('producto-search')) {
                document.querySelectorAll('.search-results').forEach(div => {
                    div.style.display = 'none';
                });
            }
        });

        // Inicializar cálculos
        document.addEventListener('DOMContentLoaded', function() {
            calcularTotales();
        });
    </script>
</body>
</html>