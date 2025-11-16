<?php
// Chứa các phương thức thao tác với bảng posts
class PostModel extends Database
{
    private string $table = "posts";

    // Lấy tất cả 
    public function all(): array
    {
        return $this->getAll("SELECT * FROM {$this->table}");
    }

    // Lấy 1 record theo id
    public function find(int $id): ?stdClass
    {
        return $this->getOne("SELECT * FROM {$this->table} WHERE id = ?", [$id], "i");
    }

    // Thêm mới -> trả về id tự tăng
    public function create(string $title, string $description, int $cateid, string $img, ?string $date = null): int
    {
        $sql = "INSERT INTO {$this->table} (title, description, cateid, img, date) VALUES (?, ?, ?, ?, ?)";
        $date = $date ?? date("Y-m-d H:i:s");
        return $this->insert($sql, [$title, $description, $cateid, $img, $date], "ssiss");
    }

    // Cập nhật 
    public function updatePost(int $id, string $title, string $description, int $cateid, string $img, ?string $date = null): bool
    {
        $sql = "UPDATE {$this->table} SET title = ?, description = ?, cateid = ?, img = ?, date = ? WHERE id = ?";
        $date = $date ?? date("Y-m-d H:i:s");
        return $this->executeNonQuery($sql, [$title, $description, $cateid, $img, $date, $id], "ssissi");
    }

    // Xóa
    public function deletePost(int $id): bool
    {
        $sql = "DELETE FROM {$this->table} WHERE id = ?";
        return $this->executeNonQuery($sql, [$id], "i");
    }

    // Lấy posts theo category phân trang
    public function getPostsByCategory(int $cateId, int $limit, int $offset): array {
        return $this->getAll(
            "SELECT * FROM {$this->table} WHERE cateid = ? ORDER BY date DESC LIMIT ? OFFSET ?",
            [$cateId, $limit, $offset],
            "iii"
        );
    }

    // Đếm tổng số posts theo category
    public function countPostsByCategory(int $cateId): int {
        $row = $this->getOne(
            "SELECT COUNT(*) as total FROM {$this->table} WHERE cateid = ?",
            [$cateId],
            "i"
        );
        return $row->total ?? 0;
    }
}
