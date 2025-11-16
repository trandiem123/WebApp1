<?php
// Chứa các phương thức thao tác với bảng categories
class CategoryModel extends Database
{
    public int $id;
    public string $name;
    private string $table = 'categories';

    // Lấy tất cả categories
    public function all(): array
    {
        return $this->getAll("SELECT * FROM {$this->table}");
    }

    // Lấy một category theo ID
    public function find(int $id): ?stdClass
    {
        return $this->getOne("SELECT * FROM {$this->table} WHERE id = ?", [$id], "i");
    }

    // Thêm category
    public function create(string $name): int
    {
        return $this->insert("INSERT INTO {$this->table} (name) VALUES (?)", [$name], "s");
    }

    // Cập nhật category
    public function update(int $id, string $name): bool
    {
        return $this->executeNonQuery(
            "UPDATE {$this->table} SET name = ? WHERE id = ?",
            [$name, $id],
            "si"
        );
    }

    // Xóa category
    public function delete(int $id): bool
    {
        return $this->executeNonQuery(
            "DELETE FROM {$this->table} WHERE id = ?",
            [$id],
            "i"
        );
    }
}
