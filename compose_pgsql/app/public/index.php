<?php
header('Content-Type: application/json; charset=utf-8');
echo json_encode([
    'message' => 'Nginx + PHP-FPM is running',
    'php' => PHP_VERSION,
    'extensions' => [
        'pdo' => extension_loaded('PDO'),
        'pdo_pgsql' => extension_loaded('pdo_pgsql'),
        'redis' => extension_loaded('redis'),
    ],
], JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT);
