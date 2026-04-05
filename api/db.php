<?php
function get_db_connection() {
    $db_user = 'YOUR_USER';
    $db_pass = 'YOUR_PASS';
    $db_conn_str = 'localhost/XE';

    $conn = oci_connect($db_user, $db_pass, $db_conn_str);
    if (!$conn) {
        $e = oci_error();
        header("Content-Type: application/json");
        http_response_code(500);
        echo json_encode(["error" => "Connection failed: " . $e['message']]);
        exit;
    }
    return $conn;
}