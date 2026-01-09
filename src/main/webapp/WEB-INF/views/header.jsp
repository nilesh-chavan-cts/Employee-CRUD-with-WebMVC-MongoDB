<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Dashboard</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body>

	<nav class="navbar navbar-expand-md navbar-light bg-white shadow px-4">
	    <div class="container-fluid">

	        <a class="navbar-brand fw-bold text-primary" href="#">
	            Employee Dashboard
	        </a>

	        <button class="navbar-toggler" type="button" 
	                data-bs-toggle="collapse" 
	                data-bs-target="#navbarContent">
	            <span class="navbar-toggler-icon"></span>
	        </button>

	        <div class="collapse navbar-collapse" id="navbarContent">

	            <ul class="navbar-nav me-auto">
	                <li class="nav-item">
	                    <a class="nav-link text-dark fw-medium" href="#">Dashboard</a>
	                </li>
	                <li class="nav-item">
	                    <a class="nav-link text-dark fw-medium" href="#">Employees</a>
	                </li>
	            </ul>

	            <div class="d-flex gap-2">
	                <a class="btn btn-primary btn-sm">+ Create Employee</a>
	                <a class="btn btn-outline-secondary btn-sm">Edit Employee</a>
	                <button class="btn btn-outline-danger btn-sm">Logout</button>
	            </div>

	        </div>
	    </div>
	</nav>



<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
