<?php
include '../app.php';

$brands = $app->db->get('brands');

$categories = $app->db->get('categories');

$app->db->orderBy("date","asc"); //Sorting by date
$events = $app->db->get('events');

$companies = $app->db->get('company');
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
                        echo nl2br($row['detail']);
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
                    <td><?php echo $row['date']; ?></td>
                    <td><?php echo $row['event']; ?></td>
                </tr>
            <?php endforeach; ?>

        </table>

        <?php include '../menu.php';?>
        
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