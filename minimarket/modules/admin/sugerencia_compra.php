<?php
include '../../includes/auth.php';
include '../../config/database.php';
redirectIfNotLogged();

$database = new Database();
$db = $database->getConnection();

// CONSULTA DIRECTA A TU VISTA SQL
// Usamos la vista que creaste: 'vista_reponer_stock'
$query = "SELECT * FROM vista_reponer_stock";
$productos = $db->query($query)->fetchAll(PDO::FETCH_ASSOC);
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Sugerencia de Compra</title>
    <link rel="stylesheet" href="../../css/style.css">
</head>
<body>
    <?php include '../../includes/header.php'; ?>
    
    <div class="main-container">
        <h2>📋 Sugerencia de Reposición</h2>
        <p>Basado en la vista SQL: <code>vista_reponer_stock</code></p>
        
        <?php if(count($productos) > 0): ?>
            <table style="width:100%; border-collapse:collapse; margin-top:20px; box-shadow:0 0 10px rgba(0,0,0,0.1);">
                <thead>
                    <tr style="background:#f39c12; color:white;">
                        <th style="padding:10px;">Producto</th>
                        <th>Stock Actual</th>
                        <th>Mínimo Permitido</th>
                        <th>⚠ Sugerencia Compra</th>
                    </tr>
                </thead>
                <tbody>
                    <?php foreach($productos as $p): ?>
                    <tr style="border-bottom:1px solid #ddd; background:white;">
                        <td style="padding:10px; font-weight:bold;"><?php echo $p['producto_nombre']; ?></td>
                        <td style="color:red; font-weight:bold; text-align:center;"><?php echo $p['producto_stock']; ?></td>
                        <td style="text-align:center;"><?php echo $p['stock_minimo']; ?></td>
                        <td style="text-align:center; background:#fff3cd; font-weight:bold; color:#856404;">
                            + <?php echo $p['sugerencia_compra']; ?> unidades
                        </td>
                    </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        <?php else: ?>
            <div class="alert success">✅ ¡Todo en orden! No hay productos con stock bajo.</div>
        <?php endif; ?>
        
        <br>
        <a href="dashboard.php">⬅ Volver al Dashboard</a>
    </div>
</body>
</html>