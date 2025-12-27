<?php
include "connect.php";
$email = $_POST['email'];
$pass = $_POST['pass'];

// query database mysql
$query = 'SELECT * FROM `user` WHERE `email` = "'.$email.'" ';
$data = mysqli_query($conn, $query);
$result = array();
while ($row = mysqli_fetch_assoc($data)) {
    $result[] = ($row);
    //code...
}

// định dạng json response
if (!empty($result)) {
    $arr = [
        'success' => true,
        'message' => "thanh cong",
        'data' => $result
    ];
}else{
    $arr = [
        'success' => false,
        'message' => "khong thanh cong",
        'result' => $result
    ];
}
print_r(json_encode($arr));

?>