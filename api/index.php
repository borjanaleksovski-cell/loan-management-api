<?php

require_once 'functions.php';

header("Content-Type: application/json");
$method = $_SERVER['REQUEST_METHOD'];
$request = explode('/', trim($_SERVER['PATH_INFO'], '/'));

if ($request[0] === 'loans' && $method === 'POST') {
    $input = json_decode(file_get_contents('php://input'), true);
    $result = create_loan($input);
    
    if ($result) {
        echo json_encode(["status" => "success", "loan_id" => $result]);
    } else {
        http_response_code(500);
        echo json_encode(["error" => "Failed to create loan"]);
    }
}