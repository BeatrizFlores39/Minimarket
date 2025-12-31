<?php
include '../../includes/auth.php';
include '../../config/database.php';
redirectIfNotLogged();

// Solo admin o supervisor pueden entrar
if (!hasPermission(['admin', 'supervisor'])) { header("Location: ../cajero/dashboard.php"); exit(); }

$database = new Database();
$db = $database->getConnection();
$mensaje = '';

// --- INICIO TRANSACCIÓN #2: ABASTECER ---
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $id = $_POST['producto_id'];
    $cant = intval($_POST['cantidad']);

    if ($cant > 0) {
        try {
            // 1. INICIO DE LA TRANSACCIÓN
            $db->beginTransaction();

            // 2. ACTUALIZAR STOCK
            // Al ejecutar este UPDATE, el TRIGGER 'tg_auditoria_abastecimiento'
            // saltará automáticamente y guardará el registro en el historial.
            $stmt = $db->prepare("UPDATE producto SET producto_stock = producto_stock + ? WHERE producto_id = ?");
            $stmt->execute([$cant, $id]);

            // 3. CONFIRMAR TODO
            $db->commit();
            
            $mensaje = "<div class='alert success'>✅ Stock agregado correctamente. (Auditoría registrada por Trigger)</div>";
        } catch (Exception $e) {
            // SI FALLA, REVERTIR
            $db->rollBack();
            $mensaje = "<div class='alert error'>❌ Error: " . $e->getMessage() . "</div>";
        }
    }
}

// Obtener productos para la lista
$productos = $db->query("SELECT * FROM producto WHERE producto_activo = 1 ORDER BY producto_nombre")->fetchAll(PDO::FETCH_ASSOC);
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Abastecer | Minimarket</title>
    <link rel="stylesheet" href="../../css/style.css">
</head>
<body>
    <?php include '../../includes/header.php'; ?>
    
    <div class="main-container">
        <h1>📦 Reponer Stock (Transacción #2)</h1>
        <p>Aumenta el inventario de forma segura.</p>
        
        <?php echo $mensaje; ?>

        <form method="POST" class="form-card" style="max-width: 500px; margin: 20px auto;">
            <div class="form-group">
                <label>Seleccionar Producto:</label>
                <select name="producto_id" class="form-control" required style="width:100%; padding: 10px;">
                    <?php foreach($productos as $p): ?>
                        <option value="<?php echo $p['producto_id']; ?>">
                            <?php echo $p['producto_nombre']; ?> (Stock actual: <?php echo $p['producto_stock']; ?>)
                        </option>
                    <?php endforeach; ?>
                </select>
            </div>
            
            <div class="form-group" style="margin-top: 15px;">
                <label>Cantidad a agregar:</label>
                <input type="number" name="cantidad" min="1" required class="form-control" style="width:100%; padding: 10px;">
            </div>

            <button type="submit" class="btn-primary" style="margin-top: 20px; width:100%;">💾 Guardar Entrada</button>
        </form>
        
        <br>
        <center><a href="dashboard.php">Volver al Panel</a></center>
    </div>
</body>
</html>