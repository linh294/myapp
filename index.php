<?php
require __DIR__ . '/config.php';

// Tạo bảng nếu chưa có
$pdo->exec('CREATE TABLE IF NOT EXISTS items (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL
)');

// Thêm dữ liệu mẫu chỉ khi bảng còn trống
if ((int) $pdo->query('SELECT COUNT(*) FROM items')->fetchColumn() === 0) {
    $pdo->exec("INSERT INTO items (name) VALUES ('Sản phẩm 1'), ('Sản phẩm 2')");
}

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