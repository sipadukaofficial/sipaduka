<?php
try {
    $dsn = 'mysql:host=127.0.0.1;port=3306;dbname=sipaduka;charset=utf8mb4';
    $user = 'root';
    $pass = '';
    $pdo = new PDO($dsn, $user, $pass, [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
    echo "OK: connected\n";
} catch (Exception $e) {
    echo "ERROR: " . $e->getMessage() . "\n";
}
