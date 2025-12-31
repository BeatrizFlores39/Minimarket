<?php
function getCajeroStats($db, $usuario_id, $fecha) {
    $stats = [
        'ventas_hoy' => 0,
        'total_recaudado' => 0,
        'productos_vendidos' => 0,
        'ultimas_ventas' => []
    ];
    
    try {
        // Ventas realizadas hoy
        $query = "SELECT COUNT(*) as total FROM venta 
                 WHERE usuario_id = ? AND venta_fecha = ? AND venta_estado = 'completada'";
        $stmt = $db->prepare($query);
        $stmt->execute([$usuario_id, $fecha]);
        $stats['ventas_hoy'] = $stmt->fetch(PDO::FETCH_ASSOC)['total'];
        
        // Total recaudado
        $query = "SELECT COALESCE(SUM(venta_total), 0) as total FROM venta 
                 WHERE usuario_id = ? AND venta_fecha = ? AND venta_estado = 'completada'";
        $stmt = $db->prepare($query);
        $stmt->execute([$usuario_id, $fecha]);
        $stats['total_recaudado'] = $stmt->fetch(PDO::FETCH_ASSOC)['total'];
        
        // Productos vendidos
        $query = "SELECT COALESCE(SUM(vd.cantidad), 0) as total 
                 FROM venta_detalle vd 
                 JOIN venta v ON vd.venta_id = v.venta_id 
                 WHERE v.usuario_id = ? AND v.venta_fecha = ? AND v.venta_estado = 'completada'";
        $stmt = $db->prepare($query);
        $stmt->execute([$usuario_id, $fecha]);
        $stats['productos_vendidos'] = $stmt->fetch(PDO::FETCH_ASSOC)['total'];
        
        // Últimas ventas
        $query = "SELECT v.venta_codigo, v.venta_total, TIME(v.venta_hora) as hora, 
                 COUNT(vd.detalle_id) as items 
                 FROM venta v 
                 LEFT JOIN venta_detalle vd ON v.venta_id = vd.venta_id 
                 WHERE v.usuario_id = ? AND v.venta_fecha = ? AND v.venta_estado = 'completada' 
                 GROUP BY v.venta_id 
                 ORDER BY v.venta_hora DESC 
                 LIMIT 5";
        $stmt = $db->prepare($query);
        $stmt->execute([$usuario_id, $fecha]);
        $stats['ultimas_ventas'] = $stmt->fetchAll(PDO::FETCH_ASSOC);
        
    } catch (PDOException $e) {
        error_log("Error getting cajero stats: " . $e->getMessage());
    }
    
    return $stats;
}

function formatCurrency($amount) {
    return 'S/ ' . number_format($amount, 2);
}

function getCurrentDate() {
    return date('Y-m-d');
}

function generateSaleCode() {
    return 'V' . date('YmdHis');
}
?>