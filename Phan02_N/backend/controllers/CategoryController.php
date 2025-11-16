<?php
class CategoryController
{
    private CategoryModel $model;

    public function __construct()
    {
        $this->model = new CategoryModel();
    }

    public function index() {
        $categories = $this->model->all();
        echo json_encode(['categories'=>$categories]);
    }

    // Thêm mới category qua AJAX hoặc form
    public function create()
    {
        try {
            // đọc dữ liệu của HTTP request => chuyển thành mảng PHP
            $input = json_decode(file_get_contents('php://input'), true);
            $name = trim($input['name'] ?? '');
            $id = $this->model->create($name);
        
            echo json_encode(['success' => true, 'id' => $id]);
        } catch (Exception $e) {
            echo json_encode(['success' => false, 'error' => $e->getMessage()]);
        }
    }

}
