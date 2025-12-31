<?php
include 'config/database.php';

if ($_POST) {
    $database = new Database();
    $db = $database->getConnection();
    
    $usuario = $_POST['usuario_usuario'];
    $clave = $_POST['usuario_clave'];
    
    $query = "SELECT * FROM usuarios WHERE usuario_usuario = ? AND usuario_activo = 1";
    $stmt = $db->prepare($query);
    $stmt->execute([$usuario]);
    
    if ($stmt->rowCount() == 1) {
        $user = $stmt->fetch(PDO::FETCH_ASSOC);
        
        // En producción usar password_verify()
        if ($clave === $user['usuario_clave']) {
            session_start();
            $_SESSION['usuario_id'] = $user['usuario_id'];
            $_SESSION['usuario_nombre'] = $user['usuario_nombre'];
            $_SESSION['usuario_rol'] = $user['usuario_rol'];
            $_SESSION['usuario_email'] = $user['usuario_email'];
            
            header("Location: modules/{$user['usuario_rol']}/dashboard.php");
            exit();
        }
    }
    $error = "Usuario o contraseña incorrectos";
}
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Login - Minimarket</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="login-body">
    <div class="login-container">
        <div class="login-box">
            <h2>🔐 MINIMARKET PRO</h2>
            <form method="POST">
                <div class="form-group">
                    <input type="text" name="usuario_usuario" placeholder="👤 Usuario" required>
                </div>
                <div class="form-group">
                    <input type="password" name="usuario_clave" placeholder="🔒 Contraseña" required>
                </div>
                <button type="submit" class="btn">Ingresar al Sistema</button>
                <?php if(isset($error)): ?>
                    <div class="alert error" style="margin-top: 15px;"><?php echo $error; ?></div>
                <?php endif; ?>
            </form>
        </div>
    </div>
</body>
</html>