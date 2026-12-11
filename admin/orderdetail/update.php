<html>
    <head>
        <title>Change Status</title>
        <style>
            
            table,th,td{
                border-spacing: 0;
                border: 1px solid;
                margin: 5px;
            }
        </style>
    </head>
    <body>
        
        <?php
        
        include '../../app.php';
        
        ?>
        
        <form action="" method="POST">
            <table border = 1>
                <tr>
                    <th>Status</th>
                    <td>
                        <select name="status">
                            <option value="1">New</option>
                            <option value="2">In progress</option>
                            <option value="3">Cancel</option>
                            <option value="4">Complete</option>
                        </select>
                    </td>
                </tr>
                <tr>
                    <th>Function</th>
                    <td><input type="submit" value="Finish changing status"></td>
                </tr>
            </table>
        </form>

        <a href="./index.php">Back</a>
        
        <?php
        
        $row = $app->db->rawQueryOne('select * from order_details where id = ?', [$_GET['id']]); 
       
        if (filter_input(INPUT_POST, "status")) {
            
            $sql = "UPDATE order_details SET status='$status' WHERE id=$row[id];";
            $app->db->rawQueryOne($sql);
            echo "Changed status successfully";
        }
        
        ?>

    </body>
</html>
