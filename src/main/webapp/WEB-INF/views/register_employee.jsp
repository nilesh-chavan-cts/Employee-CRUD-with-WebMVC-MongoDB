<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

	<!DOCTYPE html>
	<html lang="en">
	<head>
	    <meta charset="UTF-8">
	    <title>Employee Registration</title>

	    <!-- Bootstrap CSS -->
	    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

	    <!-- Tailwind CSS -->
	    <script src="https://cdn.tailwindcss.com"></script>
	</head>

	<body class="bg-gray-100">

	<!-- ================= HEADER ================= -->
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
	                    <a class="nav-link fw-medium" href="#">Dashboard</a>
	                </li>
	                <li class="nav-item">
	                    <a class="nav-link fw-medium" href="#">Employees</a>
	                </li>
	            </ul>

	            <div class="d-flex gap-2">
	                <a class="btn btn-primary btn-sm">+ Add Employee</a>
	                <button class="btn btn-outline-danger btn-sm">Logout</button>
	            </div>

	        </div>
	    </div>
	</nav>

	<!-- ================= MAIN BODY ================= -->
	<div class="container-fluid mt-4 px-4">

	    <div class="row justify-content-center">
	        <div class="col-lg-10 col-md-12">

	            <div class="bg-white shadow rounded-lg p-5">

	                <h4 class="text-center mb-4 fw-semibold text-gray-700">
	                    Employee Registrationa
	                </h4>

					<form action="${pageContext.request.contextPath}/employee-save" method="post" class="space-y-4">

	                    <div class="row g-4">

	                        <!-- First Name -->
	                        <div class="col-md-6">
	                            <label class="form-label">First Name</label>
	                            <input type="text" name="firstName" class="form-control" placeholder="Enter first name">
	                        </div>

	                        <!-- Last Name -->
	                        <div class="col-md-6">
	                            <label class="form-label">Last Name</label>
	                            <input type="text" name="lastName" class="form-control" placeholder="Enter last name">
	                        </div>

	                        <!-- Email -->
	                        <div class="col-md-6">
	                            <label class="form-label">Email</label>
	                            <input type="email" name="email" class="form-control" placeholder="Enter email">
	                        </div>

	                        <!-- Department -->
	                        <div class="col-md-6">
	                            <label class="form-label">Department</label>
	                            <select name="dept" class="form-select" >
	                                <option selected disabled>Select department</option>
	                                <option>IT</option>
	                                <option>HR</option>
	                                <option>Finance</option>
	                                <option>Sales</option>
	                            </select>
	                        </div>

	                        <!-- Address -->
	                        <div class="col-md-12">
	                            <label class="form-label">Address</label>
	                            <textarea class="form-control" name="address" rows="3" placeholder="Enter address"></textarea>
	                        </div>

	                        <!-- Salary -->
	                        <div class="col-md-6">
	                            <label class="form-label">Salary</label>
	                            <input type="number" name="salary" class="form-control" placeholder="Enter salary">
	                        </div>

	                        <!-- Role -->
	                        <div class="col-md-6">
	                            <label class="form-label">Role</label>
	                            <input type="text" name="role" class="form-control" placeholder="Enter role">
	                        </div>

	                        <!-- Gender -->
	                        <div class="col-md-6">
	                            <label class="form-label">Gender</label>
	                            <select name="gender" class="form-select">
	                                <option selected disabled>Select gender</option>
	                                <option>Male</option>
	                                <option>Female</option>
	                                <option>Other</option>
	                            </select>
	                        </div>

	                        <!-- Date of Birth -->
	                        <div class="col-md-6">
	                            <label class="form-label">Date of Birth</label>
	                            <input type="date" name="dataOfBirth" class="form-control">
	                        </div>

	                    </div>

	                    <!-- Buttons -->
	                    <div class="mt-5 d-flex justify-content-end gap-3 flex-wrap">
	                        <button type="reset" class="btn btn-outline-secondary px-4">
	                            Clear
	                        </button>
	                        <button type="submit" class="btn btn-success px-4">
	                            Register Employee
	                        </button>
	                    </div>

	                </form>

	            </div>

	        </div>
	    </div>

	</div>

	<!-- ================= BOOTSTRAP JS ================= -->
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

	</body>
	</html>
