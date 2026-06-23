<?php
require_once __DIR__ . '/../config/database.php';
$db  = Database::getConnection();
$sql = file_get_contents(__DIR__ . '/../config/assign_employee_migration.sql');
foreach (array_filter(array_map('trim', explode(';', $sql))) as $stmt) {
    if ($stmt) $db->exec($stmt);
}
echo "Migration done.\n";
