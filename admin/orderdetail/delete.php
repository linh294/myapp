<?php include '../../app.php' ?>

<html>
    <head>
    </head>
    <body>
        <?php                                                      
            $sql = "DELETE FROM order_details WHERE id=$id";        
            $app->db->rawQuery($sql);    
            echo "Record deleted successfully!<br>";
            echo "<a href=\"./index.php\">Back</a>";        
        ?>
    </body>	
</html>