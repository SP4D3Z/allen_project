<?php
class Employee {
    private $conn;

    public function __construct($db) {
        $this->conn = $db;
    }

    public function getAll($page = 1, $perPage = 5) {
        $offset = ($page - 1) * $perPage;
        $query = "SELECT * FROM R LIMIT $offset, $perPage";
        return $this->conn->query($query);
    }

    public function getTotal() {
        $result = $this->conn->query("SELECT COUNT(*) as total FROM R");
        return $result->fetch_assoc()['total'];
    }

    public function create($firstname, $lastname, $gender, $email, $password) {
        $stmt = $this->conn->prepare("CALL sp_add_employee(?, ?, ?, ?, ?)");
        $stmt->bind_param("sssss", $firstname, $lastname, $gender, $email, $password);
        return $stmt->execute();
    }
}
?>