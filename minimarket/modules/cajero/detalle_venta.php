<?php
include '../../includes/auth.php';
include '../../config/database.php';
redirectIfNotLogged();

if (isset($_GET['venta_id'])) {
    $database = new Database();
    $db = $database->getConnection();
    
    $venta_id = $_GET['venta_id'];
    $usuario_id = $_SESSION['usuario_id'];
    
    // Verificar que la venta pertenece al cajero
    $query_verificar = "SELECT venta_id FROM venta WHERE venta_id = ? AND usuario_id = ?";
    $stmt = $db->prepare($query_verificar);
    $stmt->execute([$venta_id, $usuario_id]);
    
    if ($stmt->rowCount() > 0) {
        // Obtener detalles de la venta
        $query_detalles = "SELECT vd.*, p.producto_nombre, p.producto_codigo 
                          FROM venta_detalle vd 
                          JOIN producto p ON vd.producto_id = p.producto_id 
                          WHERE vd.venta_id = ?";
        $stmt = $db->prepare($query_detalles);
        $stmt->execute([$venta_id]);
        $detalles = $stmt->fetchAll(PDO::FETCH_ASSOC);
        
        foreach($detalles as $detalle): ?>
            <div class="producto-vendido">
                <div>
                    <strong><?php echo $detalle['producto_nombre']; ?></strong><br>
                    <small>Código: <?php echo $detalle['producto_codigo']; ?></small>
                </div>
                <div style="text-align: right;">
                    <div><?php echo $detalle['cantidad']; ?> x S/ <?php echo number_format($detalle['precio_unitario'], 2); ?></div>
                    <strong>S/ <?php echo number_format($detalle['subtotal'], 2); ?></strong>
                </div>
            </div>
        <?php endforeach;
    } else {
        echo '<p style="color: #e74c3c;">No tienes permisos para ver esta venta</p>';
    }
} else {
    echo '<p style="color: #e74c3c;">Venta no especificada</p>';
}
?>