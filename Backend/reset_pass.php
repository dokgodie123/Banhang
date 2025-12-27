<?php
include "connect.php";

if ($_GET['key'] && $_GET['reset']) {
    $email = $_GET['key'];
    $pass = $_GET['reset'];
    $query = "SELECT email, pass FROM user WHERE email = '$email' AND pass = '$pass'";
    $data = mysqli_query($conn, $query);

    if ($data == true) {
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Reset Password</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #f2f4f8, #dfe6ed);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .reset-wrapper {
            display: flex;
            width: 700px;
            height: 400px;
            background: white;
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
            border-radius: 15px;
            overflow: hidden;
        }

        .reset-left {
            flex: 1;
            background: #f8f9fc;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .reset-left img {
            width: 80%;
            max-height: 80%;
            object-fit: contain;
        }

        .reset-right {
            flex: 1;
            padding: 40px 30px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            background: #f8f9fc;
        }

        .reset-right h2 {
            margin: 0;
            font-size: 24px;
            font-family: monospace;
        }

        .reset-right p {
            margin: 10px 0 25px;
            color: #666;
            font-size: 14px;
            font-family: sans-serif;
        }

        .reset-right input[type="password"] {
            width: 92%;
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #d60019;
            border-radius: 8px;
            font-size: 16px;
        }

        .reset-right button {
            width: 100%;
            padding: 12px;
            background: #d60019;
            border: none;
            border-radius: 8px;
            color: white;
            font-weight: bold;
            font-size: 16px;
            cursor: pointer;
            transition: background 0.3s;
        }

        .reset-right button:hover {
            background: #de3347;
        }
    </style>
</head>
<body>
    <div class="reset-wrapper">
        <!-- LEFT SIDE: IMAGE -->
        <div class="reset-left">
            <img src="images\Reset_Pass_Screen.png" alt="Reset Illustration">
        </div>

        <!-- RIGHT SIDE: CONTENT -->
        <div class="reset-right">
            <h2>Reset Password</h2>
            <p>Sẵn sàng tạo mật khẩu mới? Vui lòng nhập một cái gì đó bạn sẽ nhớ.</p>
            <form method="post" action="submit_new.php">
                <input type="hidden" name="email" value="<?php echo htmlspecialchars($email); ?>">
                <input type="password" name="password" placeholder="Mật khẩu mới" required>
                <button type="submit" name="submit_password">Submit</button>
            </form>
        </div>
    </div>
</body>
</html>
<?php
    }
}
?>
