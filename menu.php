<style>
    table
    {
        width:55%;
    }
    table,tr,td{
        border: 1px solid black;
    }
    .minitable{
        width:100%;	
    }
    .bigphoto{
        width:50%;
        text-align: center;
    }
    .test2{
        text-align: right;
        border-color: white;
    }

    .test{
        border-color:white;
    }

    .selling{
        text-align:center;
    }

    .price{
        color:green;

    }

    #footer{
        text-align:center;
        border-collapse: collapse;
        width:100%;
    }

    .header{
        background-color: white;
    }

    .nav .sub-menu{
        display:none;
    }

    .nav div:hover .sub-menu{
        display:block;
    }

    .rowdetail
    {
        text-align:left;
    }

    #menu
    {
        width:100%;
        text-align:center;
    }
    
</style>

<table>
    
    <tr>                
        <td><a class="btn btn-primary" href="/eCar" id="menu">Home Page</a></td>                
        <td><a href="/eCar/aboutus" class="btn btn-primary" id="menu">About Us</a></td>
        <td>
            <ul class="nav">
                <div>
                    <a class="btn btn-primary" style="color:white;" id="menu" href="/eCar/brands/index.php">Brands</a>
                    <ul class="sub-menu">
                        <?php foreach ($brands as $row): ?>
                            <li><a class="btn btn-primary" href="/eCar/brands/index.php?id=<?php echo $row['id'] ?>"><?php echo $row['name']; ?></a></li>
                        <?php endforeach; ?>
                    </ul>
                </div>
            </ul>
        </td>

        <td>
            <ul class="nav">
                <div>
                    <a class="btn btn-primary" style="color:white;" id="menu" href="/eCar/categories/index.php">Range of Cars</a>
                    <ul class="sub-menu">
                        <?php foreach ($categories as $row): ?>
                            <li><a class="btn btn-primary" href="/eCar/categories/index.php?id=<?php echo $row['id'] ?>"><?php echo $row['category']; ?></a></li>
                        <?php endforeach; ?>
                    </ul>
                </div>
            </ul>
        </td>

        <td><a href="/eCar/preowned" class="btn btn-primary" id="menu">PreOwned Cars</a></td>
        <td><a href="/eCar/contactus" class="btn btn-primary" id="menu">Contact Us</a></td>
    </tr>           
</table>