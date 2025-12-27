<?php
include "connect.php";
$token = $_POST['token'];
$iddonhang = $_POST['id'];

$query = 'UPDATE `donhang` SET `momo`="'.$token.'" WHERE `id`='.$iddonhang;
$data = mysqli_query($conn, $query);

    if ($data == true) {
        $arr = [
            'success' => true,
            'message' => "thành công",
        ];
    }else{
        $arr = [
            'success' => false,
            'message' => "không thành công",
        ];
    }


print_r(json_encode($arr));

?>