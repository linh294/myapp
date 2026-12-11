<?php
require __DIR__ . '/config.php';

$rows = $pdo->query('SELECT id, name FROM items ORDER BY id')->fetchAll(PDO::FETCH_ASSOC);
?>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>My PHP App</title>
</head>
<body>
    <h1>Hello from PHP + PostgreSQL</h1>
    <ul>
        <?php foreach ($rows as $row): ?>
            <li><?= htmlspecialchars($row['name']) ?></li>
        <?php endforeach; ?>
    </ul>
</body>
</html>