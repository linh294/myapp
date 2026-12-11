<?php 
include 'app.php';
$row = $app->db->rawQueryOne('select * from cars where id = ?', [$_GET['id']]);
$car_id=filter_input(INPUT_GET,"id");

echo "Are you sure you want to buy <br> <img width=\"200px\" src=\"/eCar/upload/" .$row['image']."?>\"/>";

?> 
    <br>
    
        <?php 
    echo $row['name'];
    $car_name=$row['name'];
            ?> 
    
    (<?php echo "<span style='color:green'>$".$row['price']."</span>";
            $car_price=$row['price'];
            ?>) ?

    <br><br>
    If yes, please fill in the following form:

<html>
    <head>
        <title>Buy Page</title>
    </head>
    <body>
        
        <table>
        
        <form action="" method="POST">
            <tr><td><label>Name:</label></td><td><input name="name" type="text" required></td></tr>
            <tr><td><label>Email:</label></td><td><input name="email" type="email" required></td></tr>
            <tr><td><label>Phone Number:</label></td><td><input name="phone_number" type="text" required></td></tr>
            <tr><td><input type="submit" value="Buy"></td></tr>
        </form>
        
        </table>
        
        <br>
        <a href="#" onclick="window.history.back();">Back</a>
        
        <?php
        if (filter_input(INPUT_POST, "name")) {
            
            $name=filter_input(INPUT_POST,"name");
            $email=filter_input(INPUT_POST,"email");
            $phone_number=filter_input(INPUT_POST,"phone_number");
            
            $sql = "INSERT INTO order_details (name,email,phone_number,car_id,car_name,car_price)
			VALUES (N'$name','$email','$phone_number','$car_id','$car_name','$car_price');";
            $app->db->rawQuery($sql);
            
            echo "Thank you for your order! We will contact you soon!";

            }
        ?>	
    </body>
</html>