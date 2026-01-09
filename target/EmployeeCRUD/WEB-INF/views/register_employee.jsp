<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>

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
                    Employee Registration
                </h4>

                <!-- 🔴 SPRING FORM -->
                <form:form action="${pageContext.request.contextPath}/employee-save"
                           method="post"
                           modelAttribute="employeeData"
                           class="space-y-4">

                    <div class="row g-4">

                        <!-- First Name -->
                        <div class="col-md-6">
                            <label class="form-label">First Name</label>
                            <form:input path="firstName" class="form-control"/>
                            <form:errors path="firstName" cssClass="text-danger small"/>
                        </div>

                        <!-- Last Name -->
                        <div class="col-md-6">
                            <label class="form-label">Last Name</label>
                            <form:input path="lastName" class="form-control"/>
                            <form:errors path="lastName" cssClass="text-danger small"/>
                        </div>

                        <!-- Email -->
                        <div class="col-md-6">
                            <label class="form-label">Email</label>
                            <form:input path="email" type="email" class="form-control"/>
                            <form:errors path="email" cssClass="text-danger small"/>
                        </div>

                        <!-- Department -->
                        <div class="col-md-6">
                            <label class="form-label">Department</label>
                            <form:select path="dept" class="form-select">
                                <form:option value="" label="Select department"/>
                                <form:option value="IT" label="IT"/>
                                <form:option value="HR" label="HR"/>
                                <form:option value="Finance" label="Finance"/>
                                <form:option value="Sales" label="Sales"/>
                            </form:select>
                            <form:errors path="dept" cssClass="text-danger small"/>
                        </div>

                        <!-- Address -->
                        <div class="col-md-12">
                            <label class="form-label">Address</label>
                            <form:textarea path="address" rows="3" class="form-control"/>
                            <form:errors path="address" cssClass="text-danger small"/>
                        </div>

                        <!-- Salary -->
                        <div class="col-md-6">
                            <label class="form-label">Salary</label>
                            <form:input path="salary" type="number" class="form-control"/>
                            <form:errors path="salary" cssClass="text-danger small"/>
                        </div>

                        <!-- Role -->
                        <div class="col-md-6">
                            <label class="form-label">Role</label>
                            <form:input path="role" class="form-control"/>
                            <form:errors path="role" cssClass="text-danger small"/>
                        </div>

                        <!-- Gender -->
                        <div class="col-md-6">
                            <label class="form-label">Gender</label>
                            <form:select path="gender" class="form-select">
                                <form:option value="" label="Select gender"/>
                                <form:option value="Male" label="Male"/>
                                <form:option value="Female" label="Female"/>
                                <form:option value="Other" label="Other"/>
                            </form:select>
                            <form:errors path="gender" cssClass="text-danger small"/>
                        </div>

                        <!-- Date of Birth -->
                        <div class="col-md-6">
                            <label class="form-label">Date of Birth</label>
                            <form:input path="dataOfBirth" type="date" class="form-control"/>
                            <form:errors path="dataOfBirth" cssClass="text-danger small"/>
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

                </form:form>

            </div>

        </div>
    </div>

</div>

<!-- ================= BOOTSTRAP JS ================= -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
