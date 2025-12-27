<?php
include "connect.php";
$search = $_POST['search'];
if (empty($search)) {
    $arr = [
            'success' => false,
            'message' => "khong thanh cong"
        ];
} else {
    $query = "SELECT * FROM `sanphammoi` WHERE `tensp` LIKE '%".$search."%'";
    $data = mysqli_query($conn, $query);
    $result = array();
    while ($row = mysqli_fetch_assoc($data)) {
    $result[] = ($row);
    //code...
}
    if (empty($result)) {
        $arr = [
            'success' => false,
            'message' => "Vui lòng nhập tên sản phẩm cần tìm kiếm",
            'result' => $result
        ];
    } else {
        $arr = [
            'success' => true,
            'message' => "thanh cong",
            'result' => $result
        ];
    }
}


print_r(json_encode($arr));

?>