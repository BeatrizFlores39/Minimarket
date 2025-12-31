<?php
include '../../includes/auth.php';
include '../../config/database.php';
redirectIfNotLogged();

// Solo admin o supervisor
if (!hasPermission(['admin', 'supervisor'])) {
    header("Location: ../cajero/dashboard.php");
    exit();
}

$database = new Database();
$db = $database->getConnection();

// --- USO DE VISTA SQL (Requisito: Vista) ---
// Usamos la vista exacta que creaste: 'vista_dashboard_admin'
try {
    $query = "SELECT * FROM vista_dashboard_admin";
    $stmt = $db->prepare($query);
    $stmt->execute();
    $stats = $stmt->fetch(PDO::FETCH_ASSOC);

    // Si la vista no devuelve nada (base de datos vacía), ponemos 0 por defecto
    if (!$stats) {
        $stats = ['ventas_hoy' => 0, 'dinero_hoy' => 0, 'alertas_stock' => 0, 'cajeros_activos' => 0];
    }
} catch (Exception $e) {
    // Si la vista no existe, mostramos error (pero ya la creaste)
    die("Error al leer la Vista SQL: " . $e->getMessage());
}
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard | Minimarket</title>
    <link rel=\"stylesheet\" href=\"../../css/style.css\">
    <link rel="stylesheet" href="../../css/style.css">
</head>
<body>
    <?php include '../../includes/header.php'; ?>
    
    <div class="main-container">
        <div class="dashboard-header">
            <h1>📊 Panel de Administración</h1>
            <p>Datos en tiempo real desde <strong>VISTA SQL</strong></p>
        </div>
        
        <div class="stats-grid">
            <div class="stat-card">
                <h3>Ventas Hoy</h3>
                <div class="stat-number"><?php echo $stats['ventas_hoy']; ?></div>
            </div>
            <div class="stat-card">
                <h3>Dinero Hoy</h3>
                <div class="stat-number">S/ <?php echo number_format($stats['dinero_hoy'], 2); ?></div>
            </div>
            <div class="stat-card alert">
                <h3>Stock Bajo (Alerta)</h3>
                <div class="stat-number"><?php echo $stats['alertas_stock']; ?></div>
            </div>
            <div class="stat-card">
                <h3>Cajeros Online</h3>
                <div class="stat-number"><?php echo $stats['cajeros_activos']; ?></div>
            </div>
        </div>

        <div class="menu-grid">
            <a href="abastecer.php" class="menu-card" style="border-left: 5px solid #27ae60;">
                <h3>📦 Reponer Stock</h3>
                <p>Usa Transaction + Trigger Auditoría</p>
            </a>
            <a href="anular_venta.php" class="menu-card" style="border-left: 5px solid #e74c3c;">
                <h3>🚫 Anular Venta</h3>
                <p>Usa Transaction de Devolución</p>
            </a>
            <a href="../common/ventas.php" class="menu-card">
                <h3>💰 Punto de Venta</h3>
                <p>Ir a la caja registradora</p>
            </a>
           <a href="sugerencia_compra.php" class="menu-card" style="border-left: 5px solid #f39c12;">
    <h3>📋 Sugerencia Compra</h3>
    <p>Ver qué reponer</p>
</a>
        </div>
    </div>
</body>
</html>