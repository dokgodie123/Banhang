<?php
include "connect.php";

if (isset($_POST['submit_password']) && $_POST['email']) {
    $email = $_POST['email'];
    $pass = $_POST['password'];

    $query = "UPDATE user SET pass='$pass' WHERE email='$email'";
    $data = mysqli_query($conn, $query);

    if ($data == true) {
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Thành công</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #eef3f7, #dbe3eb);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .success-box {
            width: 400px;
            height: 400px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.15);
            display: flex;
            flex-direction: column;
            overflow: hidden;
            text-align: center;
        }

        .success-top {
            flex: 1;
            background: white;
            display: flex;
            justify-content: center;
            align-items: center;
            padding-top: 20px;
        }

        .success-top img {
            width: 60%;
            height: auto;
        }

        .success-bottom {
            flex: 1;
            background: #ffffff;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .success-bottom h3 {
            color: #0d120e;
            font-size: 18px;
        }

        .success-bottom p {
            margin-top: 10px;
            color: #7e8f9e;
            font-size: 14px;
            line-height: 1.5;
        }
    </style>
</head>
<body>
    <div class="success-box">
        <div class="success-top">
            <img src="images/success_pass.png" alt="Success Image">
        </div>
        <div class="success-bottom">
            <h3>Yes! Reset password successfull</h3>
            <p>Bạn đã thay đổi mật khẩu thành công.<br>Hãy trở lại ứng dụng để tận hưởng mua sắm!</p>
        </div>
    </div>
</body>
</html>
<?php
    } else {
        echo "Failed to update password";
    }
}
?>
