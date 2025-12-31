<?php
if (!isset($_SESSION)) {
    session_start();
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Minimarket Pro</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="header">
        <div class="navbar">
            <div class="logo">
                <h2>🏪 MINIMARKET PRO</h2>
            </div>
            <div class="user-info">
                <span>👤 <?php echo $_SESSION['usuario_nombre']; ?> (<?php echo $_SESSION['usuario_rol']; ?>)</span>
                <a href="../../logout.php" class="logout-btn">🚪 Cerrar Sesión</a>
            </div>
        </div>
    </div>
    
    <div class="main-container">
        <?php if (isset($success)): ?>
            <div class="alert success">✅ <?php echo $success; ?></div>
        <?php endif; ?>
        
        <?php if (isset($error)): ?>
            <div class="alert error">❌ <?php echo $error; ?></div>
        <?php endif; ?>