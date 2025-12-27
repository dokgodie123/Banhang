<?php
include "connect.php";

// Debug parameters
error_log("POST data: " . print_r($_POST, true));

// Validate and set default values for parameters from both GET and POST
$page = isset($_REQUEST['page']) ? (int)$_REQUEST['page'] : 1;
$loai = isset($_REQUEST['loai']) ? (int)$_REQUEST['loai'] : 0;

error_log("page: $page, loai: $loai");

// Validate page number
if ($page < 1) {
    $page = 1;
}

$total = 5; // lay 5 san pham tren 1 trang
$pos = ($page - 1) * $total;

error_log("pos: $pos, total: $total");

// Use prepared statement to prevent SQL injection
$query = "SELECT * FROM `sanphammoi` WHERE `loai` = ? LIMIT ?, ?";
error_log("SQL Query: " . $query);

$stmt = mysqli_prepare($conn, $query);
mysqli_stmt_bind_param($stmt, "iii", $loai, $pos, $total);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);

// Log any SQL errors
if (mysqli_error($conn)) {
    error_log("SQL Error: " . mysqli_error($conn));
}

$data = array();
while ($row = mysqli_fetch_assoc($result)) {
    $data[] = $row;
}

$arr = [
    'success' => !empty($data),
    'message' => !empty($data) ? "thanh cong" : "khong thanh cong",
    'result' => $data
];

header('Content-Type: application/json');
echo json_encode($arr);
mysqli_stmt_close($stmt);
?>