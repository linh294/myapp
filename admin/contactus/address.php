<html>
    <head>
        <title>Edit address of the company</title>
        <style>

            table,th,td{
                border: 1px solid;
                margin: 5px;
            }
            .address
            {
                width:400px;
            }
        </style>
    </head>
    <body>

        <?php
        include '../../app.php';

        $row = $app->db->rawQueryOne('select address from company');
        ?>

        <form method="POST">
            <table border = 1>
                <tr>
                    <th>Address of the company</th>  
                </tr>
                <tr>
                    <td><textarea name="address" class="address" type="text"><?php echo $row['address'] ?></textarea></td>
                </tr>
                <tr>
                    <td><input type="submit" value="Finish editing"></td>
                </tr>
            </table>
        </form>

        <a href="./index.php">Back</a>
        
         <?php
            if (filter_input(INPUT_POST, "address")) {
                $sql = "UPDATE company SET address='$address';";
                $app->db->rawQuery($sql);
                echo "Address of the company was edited successfully<br>";
            }
        ?>

    </body>
</html>