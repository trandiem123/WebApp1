<?php
// API => trả về json
header('Content-Type: application/json');



// load các file cần thiết
require_once __DIR__ . '/config/config.php';
require_once __DIR__ . '/models/Database.php';
require_once __DIR__ . '/models/CategoryModel.php';
require_once __DIR__ . '/controllers/CategoryController.php';
// require_once __DIR__.'/controller/PostController.php';

// lấy uri
$uri = $_SERVER['REQUEST_URI'];
// lấy method (get, post)
$method = $_SERVER['REQUEST_METHOD'];

// Base path của backend (tùy chỉnh theo thư mục)
$base = '/Phan02_N/backend';
// Cắt bỏ phần đường dẫn thư mục gốc(Base path)của backend 
// http://localhost/Assignment_2123110104_NguyenHoaiTam/Phan02_N/backend/api/categories
// => $path: /api/categories
$path = substr($uri, strlen($base));

$headers = getallheaders();
$token = $headers['Authorization'] ?? '';
$categoryCtrl = new CategoryController();
// Admin token check only for POST
$isAdmin = ($token === 'Bearer ' . ADMIN_TOKEN);

// echo $path;
// exit;
// route
if ($path === '/api/categories') {
    if ($method === 'POST') {
        if (!$isAdmin) {
            http_response_code(401);
            echo json_encode(['error' => 'Unauthorized']);
            exit;
        }
        $categoryCtrl->create();
    } elseif ($method === 'GET')
        $categoryCtrl->index();
} elseif ($path === '/api/posts') {
    if ($method === 'POST') {
        if (!$isAdmin) {
            http_response_code(401);
            echo json_encode(['error' => 'Unauthorized']);
            exit;
        }
        $postCtrl->store();
    } elseif ($method === 'GET') $postCtrl->index();
} else {
    http_response_code(404);
    echo json_encode(['error' => 'Not Found']);
}
