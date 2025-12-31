<?php
include '../../includes/auth.php';
include '../../config/database.php';
redirectIfNotLogged();
if (!hasPermission(['admin', 'supervisor'])) {
    header("Location: ../cajero/dashboard.php");
    exit();
}

$database = new Database();
$db = $database->getConnection();

// Estadísticas para supervisor
$stats = [
    'ventas_hoy' => $db->query("SELECT COUNT(*) FROM venta WHERE venta_fecha = CURDATE()")->fetchColumn(),
    'total_hoy' => $db->query("SELECT COALESCE(SUM(venta_total), 0) FROM venta WHERE venta_fecha = CURDATE() AND venta_estado = 'completada'")->fetchColumn(),
    'stock_critico' => $db->query("SELECT COUNT(*) FROM producto WHERE producto_stock <= stock_minimo AND producto_activo = 1")->fetchColumn(),
    'cajeros_activos' => $db->query("SELECT COUNT(*) FROM usuarios WHERE usuario_rol = 'cajero' AND usuario_activo = 1")->fetchColumn()
];
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Supervisor Dashboard - Minimarket</title>
    <link rel="stylesheet" href="../../css/style.css">
</head>
<body>
    <?php include '../../includes/header.php'; ?>
    
    <div class="main-container">
        <div class="dashboard-header">
            <h1>👁️ Panel de Supervisor</h1>
            <p>Supervisión y control del sistema</p>
        </div>
        
        <!-- Estadísticas -->
        <div class="stats-grid">
            <div class="stat-card">
                <h3>Ventas del Día</h3>
                <div class="stat-number"><?php echo $stats['ventas_hoy']; ?></div>
            </div>
            <div class="stat-card">
                <h3>Total Recaudado</h3>
                <div class="stat-number">S/ <?php echo number_format($stats['total_hoy'], 2); ?></div>
            </div>
            <div class="stat-card">
                <h3>Stock Crítico</h3>
                <div class="stat-number"><?php echo $stats['stock_critico']; ?></div>
            </div>
            <div class="stat-card">
                <h3>Cajeros Activos</h3>
                <div class="stat-number"><?php echo $stats['cajeros_activos']; ?></div>
            </div>
        </div>

        <!-- Menú del Supervisor -->
        <div class="menu-grid">
            <a href="inventario.php" class="menu-card">
                <h3>📦 Control de Inventario</h3>
                <p>Gestión de stock y productos</p>
            </a>
            <a href="reportes_ventas.php" class="menu-card">
                <h3>📊 Reportes de Ventas</h3>
                <p>Reportes detallados de ventas</p>
            </a>
            <a href="auditoria.php" class="menu-card">
                <h3>🔍 Auditoría</h3>
                <p>Control y seguimiento de actividades</p>
            </a>
            <a href="../common/ventas.php" class="menu-card">
                <h3>💰 Punto de Venta</h3>
                <p>Realizar ventas en caja</p>
            </a>
        </div>
    </div>
</body>
</html>