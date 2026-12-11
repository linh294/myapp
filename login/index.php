<?php
include "../app.php";

$error = "";

// username and password sent from form 

if (filter_input(INPUT_SERVER, "REQUEST_METHOD") == "POST") {

    $myusername = filter_input(INPUT_POST, "username");
    $mypassword = filter_input(INPUT_POST, "password");
    $mypassword = sha1($mypassword);
    $sql = "SELECT id FROM staff WHERE username = '$myusername' and password = '$mypassword'";
    $result = mysqli_query($conn, $sql); //query with data in database
    $row = mysqli_fetch_array($result, MYSQLI_ASSOC); //result is returned in array
    $count = mysqli_num_rows($result); // count the number of records
    // If result matched $myusername and $mypassword, table row must be 1 row
   
    if ($count == 1) { // there's 1 record
        $_SESSION['login_user'] = $myusername; //In session, there's 1 record of username
        //if $myusername exists, redirects to other page
        header("location: ../admin"); // location: link
       
    } else {
        $error = "Your Login Name or Password is invalid"; //No record -> display error below 'Submit' button
     
    }
}
?>

<html>
    <head>
        <title>Login Page</title>
        <style> 
            body {
                background-image: url('.jpg');
                background-repeat: no-repeat;
                background-attachment: fixed;
                background-position: center;
                background-size:cover;
            }

            div.middle-div {
                position:fixed;
                top:40%;
                left:40%;
                width : 20%;
            }
        </style>
    </head>

    <body>
        <div class='middle-div' >
            <div style = "width:350px; border: solid 1px #333333; " align = "left">
                <div style = "background-color:#333333; color:#FFFFFF; padding:3px;"><b>Login</b></div>

                <div style = "margin:30px">

                    <form action = "" method = "POST">
                        <table>
                            <tr>
                                <td align="right">Username:</td>
                                <td align="left"><input type="text" name="username" /></td>
                            </tr>
                            <tr>
                                <td align="right">Password:</td>
                                <td align="left"><input type="password" name="password" /></td>
                            </tr>
                            <tr>
                                <td align="right"></td>
                                <td align="left"><input type="submit"  value = " Log in " /></td>
                            </tr>
                        </table>
                    </form>
                    <div style = "font-size:11px; color:#cc0000; margin-top:10px"><?php echo $error; ?></div> 
                </div>
            </div>
        </div>
    </body>
</html> 