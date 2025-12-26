<?php
require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/controllers/EmployeeController.php';

$action = isset($_GET['action']) ? $_GET['action'] : 'index';

$controller = new EmployeeController();

switch($action) {
    case 'index':
        $controller->index();
        break;
    case 'create':
        $controller->create();
        break;
    default:
        $controller->index();
        break;
}
?>