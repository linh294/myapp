<?php
include '../app.php';

$brands = $app->db->get('brands');

if(isset($_GET['id']))
{
    $brand = $app->db->rawQueryOne('select * from brands where id = ?', [$_GET['id']]);
}

$cars = $app->db->get('cars');
$categories = $app->db->get('categories');

?>

<!DOCTYPE html>
<html>
    <head>
        <title>Brand Page</title>

        <style>

            .label
            {
                font-weight: bold;
            }

            .footer{
                text-align:center;
                width:100%;
            }
            
            .branddetail{
                text-align:justify;
            }
            .detailcolumn{
                 text-align:left;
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

        <table class="selling">
            
            <?php if(isset($brand)): ?>
            <tr class="label">
                <td>Brand</td>
                <td colspan="3">Detail</td>
            </tr>
            <tr>
                <td>
                    <?php echo $brand['name'] ?>
                    <br>
                    <img width="200px" src="/eCar/upload/<?php echo $brand['image'] ?>" />
                    <br>
                </td>
                <td colspan="3" class="branddetail">
                    <?php echo nl2br($brand['detail']) ?>
                </td>
            </tr>
            <?php endif;?>

            <tr>
                <td colspan="4"><b>List of Cars</b></td>
            </tr>
            <tr class="label">
                <td>Car Name</td>
                <td>Price</td>
                <td>Image</td>
                <td>Detail</td>
            </tr>

            <!--Start - Show list of cars-->
            <?php foreach ($cars as $row2): ?>
                <?php if(!isset($brand) || $row2['brand_id'] == $brand['id']): ?>
                <tr>
                    <td>
                        <?php                         
                            echo $row2['name'] . "<br>";
                            echo "<a href=\"../buy.php?id=" . $row2['id'] . "\">Buy</a>";
                        ?>
                    </td>
                    <td class="price">
                        <?php echo '$' . $row2['price']; ?>
                    </td>
                    <td>
                        <?php echo "<img width=\"200px\" src=\"/eCar/upload/" . $row2['image'] . "?>\"/>"; ?>
                    </td>
                    <td class="detailcolumn">
                        <?php echo nl2br($row2['detail']); ?>
                    </td>
                </tr>
                <?php endif; ?>
            <?php endforeach; ?>
            <!--End - Show list of cars-->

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
