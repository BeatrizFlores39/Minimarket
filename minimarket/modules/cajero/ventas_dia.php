<?php
include '../../includes/auth.php';
include '../../config/database.php';
redirectIfNotLogged();

$database = new Database();
$db = $database->getConnection();

$usuario_id = $_SESSION['usuario_id'];
$fecha_hoy = date('Y-m-d');
$fecha_consulta = isset($_GET['fecha']) ? $_GET['fecha'] : $fecha_hoy;

// Obtener ventas del día
$query_ventas = "SELECT v.*, COUNT(vd.detalle_id) as total_items 
                 FROM venta v 
                 LEFT JOIN venta_detalle vd ON v.venta_id = vd.venta_id 
                 WHERE v.usuario_id = ? AND v.venta_fecha = ? 
                 GROUP BY v.venta_id 
                 ORDER BY v.venta_hora DESC";
$stmt_ventas = $db->prepare($query_ventas);
$stmt_ventas->execute([$usuario_id, $fecha_consulta]);
$ventas = $stmt_ventas->fetchAll(PDO::FETCH_ASSOC);

// Calcular totales del día
$query_totales = "SELECT 
                  COUNT(*) as total_ventas,
                  COALESCE(SUM(venta_total), 0) as total_recaudado,
                  COALESCE(SUM(venta_efectivo), 0) as total_efectivo,
                  COALESCE(SUM(venta_vuelto), 0) as total_vuelto
                  FROM venta 
                  WHERE usuario_id = ? AND venta_fecha = ?";
$stmt_totales = $db->prepare($query_totales);
$stmt_totales->execute([$usuario_id, $fecha_consulta]);
$totales = $stmt_totales->fetch(PDO::FETCH_ASSOC);

// Obtener productos más vendidos del día
$query_productos = "SELECT p.producto_nombre, SUM(vd.cantidad) as total_vendido, 
                    SUM(vd.subtotal) as total_ingresos
                    FROM venta_detalle vd
                    JOIN venta v ON vd.venta_id = v.venta_id
                    JOIN producto p ON vd.producto_id = p.producto_id
                    WHERE v.usuario_id = ? AND v.venta_fecha = ?
                    GROUP BY p.producto_id
                    ORDER BY total_vendido DESC
                    LIMIT 10";
$stmt_productos = $db->prepare($query_productos);
$stmt_productos->execute([$usuario_id, $fecha_consulta]);
$productos_vendidos = $stmt_productos->fetchAll(PDO::FETCH_ASSOC);
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ventas del Día - Cajero</title>
    <link rel="stylesheet" href="../../css/style.css">
    <style>
        .ventas-dia {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        .header-ventas {
            text-align: center;
            background: linear-gradient(135deg, #2c3e50, #34495e);
            color: white;
            padding: 25px;
            border-radius: 10px;
            margin-bottom: 25px;
        }
        .filtros {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }
        .resumen-dia {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-bottom: 25px;
        }
        .resumen-card {
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
            text-align: center;
        }
        .resumen-card h3 {
            color: #666;
            font-size: 0.9em;
            margin-bottom: 8px;
        }
        .resumen-card .numero {
            font-size: 1.8em;
            font-weight: bold;
            color: #2c3e50;
        }
        .tabla-ventas {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            margin-bottom: 25px;
        }
        .acciones-impresion {
            text-align: center;
            margin: 20px 0;
        }
        .btn-imprimir {
            background: #3498db;
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 1em;
            margin: 0 10px;
        }
        .btn-pdf {
            background: #e74c3c;
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 1em;
            margin: 0 10px;
        }
        .estado-completada {
            background: #d4edda;
            color: #155724;
            padding: 5px 10px;
            border-radius: 15px;
            font-size: 0.8em;
            font-weight: bold;
        }
        .estado-anulada {
            background: #f8d7da;
            color: #721c24;
            padding: 5px 10px;
            border-radius: 15px;
            font-size: 0.8em;
            font-weight: bold;
        }
        .detalle-venta {
            background: #f8f9fa;
            border-radius: 8px;
            padding: 15px;
            margin: 10px 0;
            display: none;
        }
        .producto-vendido {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
            border-bottom: 1px solid #e1e8ed;
        }
        .producto-vendido:last-child {
            border-bottom: none;
        }
        @media print {
            .no-print { display: none !important; }
            body { background: white; }
            .tabla-ventas { box-shadow: none; }
            .header-ventas { background: #2c3e50 !important; }
        }
    </style>
</head>
<body>
    <?php include '../../includes/header.php'; ?>
    
    <div class="ventas-dia">
        <!-- Header -->
        <div class="header-ventas">
            <h1>📊 Ventas del Día</h1>
            <p>Resumen detallado de ventas realizadas</p>
            <p><strong>Fecha:</strong> <?php echo date('d/m/Y', strtotime($fecha_consulta)); ?></p>
        </div>

        <!-- Filtros -->
        <div class="filtros no-print">
            <form method="GET" style="display: flex; gap: 15px; align-items: center;">
                <div>
                    <label><strong>Consultar fecha:</strong></label>
                    <input type="date" name="fecha" value="<?php echo $fecha_consulta; ?>" max="<?php echo date('Y-m-d'); ?>">
                </div>
                <button type="submit" class="btn btn-primary">🔍 Consultar</button>
                <button type="button" onclick="location.href='?fecha=<?php echo $fecha_hoy; ?>'" class="btn">
                    📅 Hoy
                </button>
            </form>
        </div>

        <!-- Resumen del Día -->
        <div class="resumen-dia">
            <div class="resumen-card">
                <h3>VENTAS REALIZADAS</h3>
                <div class="numero"><?php echo $totales['total_ventas']; ?></div>
            </div>
            <div class="resumen-card">
                <h3>TOTAL RECAUDADO</h3>
                <div class="numero">S/ <?php echo number_format($totales['total_recaudado'], 2); ?></div>
            </div>
            <div class="resumen-card">
                <h3>EFECTIVO RECIBIDO</h3>
                <div class="numero">S/ <?php echo number_format($totales['total_efectivo'], 2); ?></div>
            </div>
            <div class="resumen-card">
                <h3>TOTAL VUELTO</h3>
                <div class="numero">S/ <?php echo number_format($totales['total_vuelto'], 2); ?></div>
            </div>
        </div>

        <!-- Botones de Impresión -->
        <div class="acciones-impresion no-print">
            <button class="btn-imprimir" onclick="window.print()">
                🖨️ Imprimir Reporte
            </button>
            <button class="btn-pdf" onclick="generarPDF()">
                📄 Generar PDF
            </button>
            <button class="btn btn-success" onclick="exportarExcel()">
                📊 Exportar Excel
            </button>
        </div>

        <!-- Lista de Ventas -->
        <div class="tabla-ventas">
            <table style="width: 100%;">
                <thead>
                    <tr>
                        <th>Hora</th>
                        <th>Código Venta</th>
                        <th>Items</th>
                        <th>Subtotal</th>
                        <th>IGV</th>
                        <th>Total</th>
                        <th>Efectivo</th>
                        <th>Vuelto</th>
                        <th>Estado</th>
                        <th class="no-print">Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <?php if (empty($ventas)): ?>
                        <tr>
                            <td colspan="10" style="text-align: center; padding: 30px; color: #7f8c8d;">
                                No hay ventas registradas para esta fecha
                            </td>
                        </tr>
                    <?php else: ?>
                        <?php foreach($ventas as $venta): ?>
                            <tr>
                                <td><?php echo date('H:i', strtotime($venta['venta_hora'])); ?></td>
                                <td><strong><?php echo $venta['venta_codigo']; ?></strong></td>
                                <td><?php echo $venta['total_items']; ?> items</td>
                                <td>S/ <?php echo number_format($venta['venta_subtotal'], 2); ?></td>
                                <td>S/ <?php echo number_format($venta['venta_igv'], 2); ?></td>
                                <td><strong>S/ <?php echo number_format($venta['venta_total'], 2); ?></strong></td>
                                <td>S/ <?php echo number_format($venta['venta_efectivo'], 2); ?></td>
                                <td>S/ <?php echo number_format($venta['venta_vuelto'], 2); ?></td>
                                <td>
                                    <span class="estado-<?php echo $venta['venta_estado']; ?>">
                                        <?php echo strtoupper($venta['venta_estado']); ?>
                                    </span>
                                </td>
                                <td class="no-print">
                                    <button class="btn btn-primary" onclick="verDetalle(<?php echo $venta['venta_id']; ?>)">
                                        👁️ Ver
                                    </button>
                                </td>
                            </tr>
                            <!-- Detalle de la venta (oculto inicialmente) -->
                            <tr id="detalle_<?php echo $venta['venta_id']; ?>" style="display: none;">
                                <td colspan="10">
                                    <div class="detalle-venta">
                                        <h4>📦 Productos Vendidos - <?php echo $venta['venta_codigo']; ?></h4>
                                        <div id="contenido_detalle_<?php echo $venta['venta_id']; ?>">
                                            Cargando detalles...
                                        </div>
                                    </div>
                                </td>
                            </tr>
                        <?php endforeach; ?>
                    <?php endif; ?>
                </tbody>
            </table>
        </div>

        <!-- Productos Más Vendidos -->
        <?php if (!empty($productos_vendidos)): ?>
        <div class="tabla-ventas">
            <h3 style="padding: 20px; margin: 0; border-bottom: 1px solid #ecf0f1;">🏆 Productos Más Vendidos</h3>
            <table style="width: 100%;">
                <thead>
                    <tr>
                        <th>Producto</th>
                        <th>Cantidad Vendida</th>
                        <th>Total Recaudado</th>
                    </tr>
                </thead>
                <tbody>
                    <?php foreach($productos_vendidos as $producto): ?>
                    <tr>
                        <td><?php echo $producto['producto_nombre']; ?></td>
                        <td style="text-align: center;"><?php echo $producto['total_vendido']; ?> unidades</td>
                        <td>S/ <?php echo number_format($producto['total_ingresos'], 2); ?></td>
                    </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        </div>
        <?php endif; ?>

        <!-- Resumen para Impresión -->
        <div style="display: none;" id="resumen-impresion">
            <h2>Reporte de Ventas - <?php echo date('d/m/Y', strtotime($fecha_consulta)); ?></h2>
            <p><strong>Cajero:</strong> <?php echo $_SESSION['usuario_nombre']; ?></p>
            <p><strong>Total Ventas:</strong> <?php echo $totales['total_ventas']; ?></p>
            <p><strong>Total Recaudado:</strong> S/ <?php echo number_format($totales['total_recaudado'], 2); ?></p>
            <p><strong>Generado:</strong> <?php echo date('d/m/Y H:i:s'); ?></p>
        </div>
    </div>

    <script>
        // Ver detalle de venta
        function verDetalle(ventaId) {
            const detalleRow = document.getElementById('detalle_' + ventaId);
            const contenido = document.getElementById('contenido_detalle_' + ventaId);
            
            if (detalleRow.style.display === 'none') {
                // Cargar detalles via AJAX
                fetch(`detalle_venta.php?venta_id=${ventaId}`)
                    .then(response => response.text())
                    .then(data => {
                        contenido.innerHTML = data;
                    })
                    .catch(error => {
                        contenido.innerHTML = 'Error al cargar detalles';
                    });
                
                detalleRow.style.display = '';
            } else {
                detalleRow.style.display = 'none';
            }
        }

        // Generar PDF (simulado)
        function generarPDF() {
            alert('📄 Generando PDF del reporte...');
            // Aquí iría la lógica para generar PDF
            window.open('generar_pdf.php?fecha=<?php echo $fecha_consulta; ?>', '_blank');
        }

        // Exportar Excel (simulado)
        function exportarExcel() {
            alert('📊 Exportando a Excel...');
            // Aquí iría la lógica para exportar Excel
            window.open('exportar_excel.php?fecha=<?php echo $fecha_consulta; ?>', '_blank');
        }

        // Configuración de impresión
        window.onbeforeprint = function() {
            document.querySelector('.header-ventas').innerHTML = `
                <h1>MINIMARKET PRO - REPORTE DE VENTAS</h1>
                <p><strong>Fecha:</strong> <?php echo date('d/m/Y', strtotime($fecha_consulta)); ?></p>
                <p><strong>Cajero:</strong> <?php echo $_SESSION['usuario_nombre']; ?></p>
                <p><strong>Generado:</strong> <?php echo date('d/m/Y H:i:s'); ?></p>
            `;
        };
    </script>
</body>
</html>