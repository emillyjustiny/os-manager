<?php
/**
 * Redirecionamento inicial
 * Página pública ou login
 */
require_once 'config/paths.php';
require_once 'config/db.php';
require_once 'config/auth.php';

// Inicializar sessão se não estiver iniciada
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

// Se estiver logado, redireciona para dashboard
if (Auth::isLoggedIn()) {
    header('Location: ' . public_url('index.php'));
    exit;
}

// Se não estiver logado, redireciona para login
header('Location: ' . public_url('auth/login.php'));
exit;
