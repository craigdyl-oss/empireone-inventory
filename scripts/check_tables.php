<?php
require_once __DIR__ . '/../config/database.php';
$db = Database::getConnection();
foreach (['asset_requests','notifications'] as $t) {
    $r = $db->query("SHOW TABLES LIKE '$t'");
    echo $t . ': ' . ($r->rowCount() > 0 ? 'EXISTS' : 'MISSING') . PHP_EOL;
}
// Check users role column
$r2 = $db->query("SHOW COLUMNS FROM users LIKE 'role'");
$col = $r2->fetch();
echo 'users.role type: ' . ($col ? $col['Type'] : 'unknown') . PHP_EOL;
