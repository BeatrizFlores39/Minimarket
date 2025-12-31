<?php
include '../../includes/auth.php';
include '../../config/database.php';
redirectIfNotLogged();

// Solo admin puede anular
if (!hasPermission(['admin'])) { header("Location: dashboard.php"); exit(); }

$database = new Database();
$db = $database->getConnection();
$mensaje = '';

// --- LÓGICA DE ANULACIÓN (TRANSACCIÓN) ---
if (isset($_POST['anular_id'])) {
    $venta_id = $_POST['anular_id'];
    
    try {
        // 1. Iniciar Transacción
        $db->beginTransaction();

        // A. Obtener los productos de esa venta para devolverlos al stock
        $stmt_detalles = $db->prepare("SELECT producto_id, cantidad FROM venta_detalle WHERE venta_id = ?");
        $stmt_detalles->execute([$venta_id]);
        $items = $stmt_detalles->fetchAll(PDO::FETCH_ASSOC);

        // B. Devolver Stock (Loop)
        $stmt_stock = $db->prepare("UPDATE producto SET producto_stock = producto_stock + ? WHERE producto_id = ?");
        foreach ($items as $item) {
            $stmt_stock->execute([$item['cantidad'], $item['producto_id']]);
        }

        // C. Cambiar estado de la venta a 'anulada'
        $stmt_anular = $db->prepare("UPDATE venta SET venta_estado = 'anulada' WHERE venta_id = ?");
        $stmt_anular->execute([$venta_id]);

        // 2. Confirmar cambios
        $db->commit();
        $mensaje = "<div class='alert success'>✅ Venta anulada y stock restaurado correctamente.</div>";

    } catch (Exception $e) {
        $db->rollBack();
        $mensaje = "<div class='alert error'>❌ Error al anular: " . $e->getMessage() . "</div>";
    }
}

// Obtener ventas completadas del día (o recientes)
$query = "SELECT v.*, u.usuario_nombre 
          FROM venta v 
          JOIN usuarios u ON v.usuario_id = u.usuario_id 
          WHERE v.venta_estado = 'completada' 
          ORDER BY v.venta_id DESC LIMIT 20";
$ventas = $db->query($query)->fetchAll(PDO::FETCH_ASSOC);
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Anular Venta</title>
    <link rel="stylesheet" href="../../css/style.css">
</head>
<body>
    <?php include '../../includes/header.php'; ?>
    
    <div class="main-container">
        <h2>🚫 Anular Ventas (Devoluciones)</h2>
        <p>Esta acción devolverá los productos al inventario.</p>
        <?php echo $mensaje; ?>

        <table class="tabla-reporte" style="width:100%; border-collapse:collapse; margin-top:20px;">
            <thead>
                <tr style="background:#2c3e50; color:white;">
                    <th style="padding:10px;">Código</th>
                    <th>Fecha</th>
                    <th>Total</th>
                    <th>Cajero</th>
                    <th>Acción</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach($ventas as $v): ?>
                <tr style="border-bottom:1px solid #ddd;">
                    <td style="padding:10px;"><strong><?php echo $v['venta_codigo']; ?></strong></td>
                    <td><?php echo $v['venta_fecha'] . ' ' . $v['venta_hora']; ?></td>
                    <td>S/ <?php echo number_format($v['venta_total'], 2); ?></td>
                    <td><?php echo $v['usuario_nombre']; ?></td>
                    <td>
                        <form method="POST" onsubmit="return confirm('¿Seguro que deseas anular esta venta? El stock se restaurará.');">
                            <input type="hidden" name="anular_id" value="<?php echo $v['venta_id']; ?>">
                            <button type="submit" style="background:#e74c3c; color:white; border:none; padding:5px 10px; cursor:pointer; border-radius:4px;">
                                ✖ ANULAR
                            </button>
                        </form>
                    </td>
                </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
        <br>
        <a href="dashboard.php">⬅ Volver al Dashboard</a>
    </div>
</body>
</html>