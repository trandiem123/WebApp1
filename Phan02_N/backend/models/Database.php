<?php
// Chứa các phương thức thao tác với Cơ sở dữ liệu
class Database
{
    private ?mysqli $conn = null;

    /**
     * Tạo kết nối mới
     */
    private function connect()
    {
        try {
            $this->conn = new mysqli(DB_HOST, DB_USER, DB_PASS, DB_NAME);
        } catch (Exception $e) {
            // Nếu connect lỗi, ném exception
            throw new Exception("Lỗi kết nối:" . $e->getMessage());
        }
    }

    // Đóng kết nối
    private function close(): void
    {
        if ($this->conn !== null) {
            $this->conn->close();
            $this->conn = null;
        }
    }

    // Thực hiện PREPARE và bindParams dùng chung
    private function stmt(string $sql, array $params = [], string $types = ""): mysqli_stmt
    {
        $stmt = $this->conn->prepare($sql);
        if ($stmt === false) {
            throw new Exception("Lỗi prepare(): " . $this->conn->error);
        }

        // chỉ bind nếu có params
        if (!empty($params)) {
            if (empty($types)) {
                // tự động gán 's' cho tất cả params nếu không có types
                $types = str_repeat('s', count($params));
            }
            $stmt->bind_param($types, ...$params);
        }
        return $stmt;
    }


    // getAll - trả về mảng object
    protected function getAll(string $sql, array $params = [], string $types = "")
    {
        $data = [];
        try {
            $this->connect();
            $stmt = $this->stmt($sql, $params, $types);
            $stmt->execute();
            $result = $stmt->get_result();
            while ($row = $result->fetch_object()) {
                $data[] = $row;
            }
        } catch (Exception $e) {
            throw new Exception("Select error: " . $e->getMessage());
        } finally {
            $this->close();
        }
        return $data;
    }

    // getOne - trả về 1 object hoặc null
    protected function getOne(string $sql, array $params = [], string $types = "")
    {
        $data = $this->getAll($sql, $params, $types);
        return $data[0] ?? null;
    }

    // insert -> trả về khóa chính (kiểu tự tăng)
    // Ném ngoại lệ nếu insert thất bại
    protected function insert(string $sql, array $params = [], string $types = ""): int
    {
        try {
            $this->connect();
            $stmt = $this->stmt($sql, $params, $types);
            $re = $stmt->execute();
            if ($re === false)
                throw new Exception("Insert thất bại: " . $stmt->error);

            return $this->conn->insert_id;
        } catch (Exception $e) {
            throw new Exception("Insert error: " . $e->getMessage());
        } finally {
            $this->close();
        }
    }

    // executeNonQuery - thực hiện UPDATE/DELETE
    protected function executeNonQuery(string $sql, array $params = [], string $types = ""): bool
    {
        try {
            $this->connect();
            $stmt = $this->stmt($sql, $params, $types);
            $stmt->execute();
            return $stmt->affected_rows > 0;
        } catch (Exception $e) {
            throw new Exception("executeNonQuery(UPDATE/DELETE) error: " . $e->getMessage());
        } finally {
            $this->close();
        }
    }
}
