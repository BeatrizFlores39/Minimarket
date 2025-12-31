<?php
include '../../includes/auth.php';
include '../../config/database.php';
redirectIfNotLogged();

$database = new Database();
$db = $database->getConnection();

$usuario_id = $_SESSION['usuario_id'];
$fecha_hoy = date('Y-m-d');

// Obtener estadísticas
$stats = [
    'ventas_hoy' => $db->query("SELECT COUNT(*) FROM venta WHERE usuario_id = $usuario_id AND venta_fecha = '$fecha_hoy'")->fetchColumn(),
    'total_hoy' => $db->query("SELECT COALESCE(SUM(venta_total), 0) FROM venta WHERE usuario_id = $usuario_id AND venta_fecha = '$fecha_hoy'")->fetchColumn(),
    'productos_vendidos' => $db->query("SELECT COALESCE(SUM(vd.cantidad), 0) FROM venta_detalle vd JOIN venta v ON vd.venta_id = v.venta_id WHERE v.usuario_id = $usuario_id AND v.venta_fecha = '$fecha_hoy'")->fetchColumn()
];
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Panel Cajero - Minimarket</title>
    <link rel="stylesheet" href="../../css/style.css">
</head>
<body>
    <?php include '../../includes/header.php'; ?>
    
    <div class="main-container">
        <div class="dashboard-header">
            <h1>💰 Panel de Cajero</h1>
            <p>Gestión de ventas y atención al cliente</p>
        </div>
        
        <!-- Estadísticas -->
        <div class="stats-grid">
            <div class="stat-card">
                <h3>VENTAS REALIZADAS HOY</h3>
                <div class="stat-number"><?php echo $stats['ventas_hoy']; ?></div>
            </div>
            <div class="stat-card">
                <h3>TOTAL RECAUDADO</h3>
                <div class="stat-number">S/ <?php echo number_format($stats['total_hoy'], 2); ?></div>
            </div>
            <div class="stat-card">
                <h3>PRODUCTOS VENDIDOS</h3>
                <div class="stat-number"><?php echo $stats['productos_vendidos']; ?></div>
            </div>
        </div>

        <!-- Menú Principal -->
        <div class="menu-grid">
            <a href="ventas.php" class="menu-card">
                <h3>🛒 Registrar Venta</h3>
                <p>Registrar nueva venta de productos</p>
            </a>
            
            <a href="ventas_dia.php" class="menu-card">
                <h3>📋 Ventas del Día</h3>
                <p>Consultar ventas realizadas hoy</p>
            </a>
            
            <a href="../common/perfil.php" class="menu-card">
                <h3>👤 Mi Perfil</h3>
                <p>Gestionar mi cuenta personal</p>
            </a>
        </div>
    </div>
</body>
</html>