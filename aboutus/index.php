<?php
require __DIR__ . '/../config.php';   // Tạo sẵn biến $pdo

function e($value) {
    return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
}

$brands     = $pdo->query('SELECT * FROM brands')->fetchAll(PDO::FETCH_ASSOC);
$categories = $pdo->query('SELECT * FROM categories')->fetchAll(PDO::FETCH_ASSOC);

// Sắp xếp sự kiện theo ngày tăng dần
$events = $pdo->query('SELECT * FROM events ORDER BY date ASC')->fetchAll(PDO::FETCH_ASSOC);

$companies = $pdo->query('SELECT * FROM company')->fetchAll(PDO::FETCH_ASSOC);
?>

<!DOCTYPE html>
<html>
    <head>
        <title>About Us Page</title>
        <style>
            .header{
                font-weight:bold;
            }
            .footer{
                text-align:center;
                width:100%;
            }
        </style>
    </head>
    <body>

        <table>
            <tr>
                <td colspan="6"><img src="../assets/img/carvan.jpg" alt="Carvan" width=150px height=150px></td>
            </tr>
        </table>

        <?php include '../menu.php'; ?>

        <table>
            <tr>
                <td colspan="2">

                    <?php
                    echo "<hr>";

                    foreach ($companies as $row):
                        echo nl2br(e($row['detail']));
                    endforeach;
                    ?>
                    <hr>
                </td>
            </tr>
            <tr>
                <th>Date</th>
                <th>Event</th>
            </tr>

            <?php foreach ($events as $row): ?>
                <tr>
                    <td><?= e($row['date']) ?></td>
                    <td><?= e($row['event']) ?></td>
                </tr>
            <?php endforeach; ?>

        </table>

        <?php include '../menu.php'; ?>

        <table class="footer">
            <tr>
                <td>
                    CARVAN AUTO<br>
                    Copyright © 2019 carvan.com
                </td>
            </tr>
        </table>

    </body>
</html>