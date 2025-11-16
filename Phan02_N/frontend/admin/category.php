<?php
$title = "Quản lý Category";
include __DIR__ . "/_layout/header.php";
?>

<div class="container mt-4">
    <div class="row">

        <!-- Cột trái: Form -->
        <div class="col-md-4">
            <div class="card shadow-sm p-4 mb-4">
                <h4 class="mb-3">Tạo Chuyên mục</h4>

                <form id="categoryForm">
                    <div class="mb-3">
                        <label class="form-label">Tên chuyên mục</label>
                        <input type="text" id="catename" name="catename" class="form-control" placeholder="Nhập tên category..." required>
                    </div>

                    <button type="submit" class="btn btn-primary">
                        <i class="bi bi-plus-circle"></i> Tạo
                    </button>
                </form>
            </div>
        </div>

        <!-- Cột phải: Danh sách -->
        <div class="col-md-8">
            <h4 class="mb-3">Danh sách Category</h4>
            <table class="table table-striped table-bordered">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Tên</th>
                        <th></th>
                    </tr>
                </thead>
                <tbody id="categoryTableBody">
                    <!-- Dữ liệu sẽ load bằng JS -->
                </tbody>
            </table>
        </div>

    </div>
</div>

<script>
    // ======có thể tách đoạn script này vào public/js/category.js
    const API_URL = 'http://localhost:89/Phan02_N/backend/api/categories';
    const ADMIN_TOKEN = '123456789'; // token admin

    // Load danh sách category
    function loadCategories() {
        fetch(API_URL)
            .then(res => res.json())
            .then(data => {
                const tbody = document.getElementById('categoryTableBody');
                tbody.innerHTML = '';

                (data.categories || []).forEach(cat => {
                    const tr = document.createElement('tr');

                    tr.innerHTML = `
                        <td>${cat.id}</td>
                        <td>${cat.name}</td>
                        <td>
                            <button class="btn btn-sm btn-warning me-2 edit-btn" data-id="${cat.id}">Sửa</button>
                            <button class="btn btn-sm btn-danger delete-btn" data-id="${cat.id}">Xóa</button>
                    </td>
                    `;
                    tbody.appendChild(tr);
                });
                // Gán event cho nút Edit
               
                // Gán event cho nút Delete
                
            })
            .catch(err => {
                console.error('Error:', err);
                const tbody = document.getElementById('categoryTableBody');
                tbody.innerHTML = '<tr><td colspan="3" class="text-danger">Failed to load categories</td></tr>';
            });
    }

    // Gửi form POST category
    document.getElementById('categoryForm').addEventListener('submit', function(e) {
        e.preventDefault();
        const name = document.getElementById('catename').value;
        fetch(API_URL, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                    'Authorization': 'Bearer ' + ADMIN_TOKEN
                },
                body: JSON.stringify({name})
            })
            .then(res => res.json())
            .then(data => {
                if (data.success) {
                    alert('Category created!');
                    loadCategories();
                } else {
                    alert('Error: ' + data.error);
                }
            });
    });

    // Load category (lần đầu)
    loadCategories();
</script>
<?php include __DIR__ . "/_layout/footer.php"; ?>