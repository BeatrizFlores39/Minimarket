<?php
include 'includes/auth.php';
redirectIfNotLogged();

$rol = $_SESSION['usuario_rol'];
header("Location: modules/$rol/dashboard.php");
exit();
?>