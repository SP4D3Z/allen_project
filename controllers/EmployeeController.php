<?php
require_once __DIR__ . '/../models/Employee.php';
require_once __DIR__ . '/../config/database.php';

class EmployeeController {
    private $model;
    
    public function __construct() {
        global $conn;
        $this->model = new Employee($conn);
    }
    
    public function index() {
        $page = isset($_GET['page']) ? (int)$_GET['page'] : 1;
        $employees = $this->model->getAll($page);
        $total = $this->model->getTotal();
        $totalPages = ceil($total / 5);
        
        require __DIR__ . '/../views/employees/index.php';
    }
    
    public function create() {
        if ($_SERVER['REQUEST_METHOD'] == 'POST') {
            try {
                $this->model->create(
                    $_POST['firstname'],
                    $_POST['lastname'],
                    $_POST['gender'],
                    $_POST['email'],
                    $_POST['password']
                );
                header('Location: index.php?action=index');
            } catch (Exception $e) {
                $error = $e->getMessage();
            }
        }
        require __DIR__ . '/../views/employees/create.php';
    }
}
?>