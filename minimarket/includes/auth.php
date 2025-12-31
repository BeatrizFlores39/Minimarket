<?php
session_start();

function isLoggedIn() {
    return isset($_SESSION['usuario_id']);
}

function redirectIfNotLogged() {
    if (!isLoggedIn()) {
        header("Location: ../login.php");
        exit();
    }
}

function hasPermission($required_roles) {
    if (!isLoggedIn()) return false;
    return in_array($_SESSION['usuario_rol'], $required_roles);
}

function checkPermission($required_roles) {
    if (!hasPermission($required_roles)) {
        header("Location: ../dashboard.php");
        exit();
    }
}
?>