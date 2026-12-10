<?php
header('Content-Type: application/json; charset=utf-8');
echo json_encode([
    'message' => 'Nginx + PHP-FPM is running',
    'php' => PHP_VERSION,
    'extensions' => [
        'pdo' => extension_loaded('PDO'),
        'pdo_mysql' => extension_loaded('pdo_mysql'),
        'redis' => extension_loaded('redis'),
        'gd' => extension_loaded('gd'),
        'zip' => extension_loaded('zip'),
    ],
], JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT);
