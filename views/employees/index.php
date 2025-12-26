<?php require_once __DIR__ . '/../layouts/headers.php'; ?>

<div class="mb-3">
    <a href="index.php?action=create" class="btn btn-success">Add New Employee</a>
</div>

<table id="employeesTable" class="table table-striped table-bordered">
    <thead>
        <tr>
            <th>EMP ID</th>
            <th>Username</th>
            <th>Full Name</th>
            <th>Gender</th>
            <th>Email</th>
        </tr>
    </thead>
    <tbody>
        <?php while ($employee = $employees->fetch_assoc()): ?>
        <tr>
            <td><?= $employee['emp_id'] ?></td>
            <td><?= $employee['username'] ?></td>
            <td><?= $employee['firstname'] . ' ' . $employee['lastname'] ?></td>
            <td><?= $employee['gender'] ?></td>
            <td><?= $employee['email'] ?></td>
        </tr>
        <?php endwhile; ?>
    </tbody>
</table>

<nav aria-label="Page navigation">
    <ul class="pagination justify-content-center">
        <?php for ($i = 1; $i <= $totalPages; $i++): ?>
        <li class="page-item <?= $i == $page ? 'active' : '' ?>">
            <a class="page-link" href="index.php?action=index&page=<?= $i ?>"><?= $i ?></a>
        </li>
        <?php endfor; ?>
    </ul>
</nav>

<?php require_once __DIR__ . '/../layouts/footer.php'; ?>