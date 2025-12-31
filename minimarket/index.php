<?php
session_start();

if (isset($_SESSION['usuario_id'])) {
    $rol = $_SESSION['usuario_rol'];
    header("Location: modules/$rol/dashboard.php");
    exit();
} else {
    header("Location: login.php");
    exit();
}
?>