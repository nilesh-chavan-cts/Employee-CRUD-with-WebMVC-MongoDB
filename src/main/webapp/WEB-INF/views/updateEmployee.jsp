<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Update Employee</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Tailwind -->
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100">

<jsp:include page="/WEB-INF/views/header.jsp" />

<div class="container mt-5">

    <!-- ================= SEARCH BY EMAIL ================= -->
    <div class="card shadow mb-4">
        <div class="card-body">

            <h5 class="mb-3 fw-semibold text-secondary">
                🔍 Find Employee by Email
            </h5>

            <form action="${pageContext.request.contextPath}/employee/load" method="get"
                  class="row g-3 align-items-center">

                <div class="col-md-8">
                    <input type="email"
                           name="email"
                           class="form-control"
                           placeholder="Enter employee email"
                           required>
                </div>

                <div class="col-md-4 d-grid">
                    <button type="submit" class="btn btn-primary">
                        Load Employee
                    </button>
                </div>

            </form>

        </div>
    </div>

    <!-- ================= UPDATE FORM ================= -->
    <c:if test="${not empty employeeData}">
        <div class="card shadow">
            <div class="card-body">

                <h5 class="mb-4 text-center fw-semibold text-gray-700">
                    ✏️ Update Employee Details
                </h5>

                <form action="${pageContext.request.contextPath}/employee/update" method="post">

                    <!-- hidden id -->
                    <input type="hidden" name="id" value="${employeeData.id}" />

                    <div class="row g-3">

                        <div class="col-md-6">
                            <label class="form-label">First Name</label>
                            <input type="text" name="firstName"
                                   value="${employeeData.firstName}"
                                   class="form-control">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Last Name</label>
                            <input type="text" name="lastName"
                                   value="${employeeData.lastName}"
                                   class="form-control">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Email</label>
                            <input type="email" name="email"
                                   value="${employeeData.email}"
                                   class="form-control" readonly>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Department</label>
                            <input type="text" name="dept"
                                   value="${employeeData.dept}"
                                   class="form-control">
                        </div>

                        <div class="col-md-12">
                            <label class="form-label">Address</label>
                            <textarea name="address" class="form-control" rows="2">
${employeeData.address}</textarea>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Salary</label>
                            <input type="number" name="salary"
                                   value="${employeeData.salary}"
                                   class="form-control">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Role</label>
                            <input type="text" name="role"
                                   value="${employeeData.role}"
                                   class="form-control">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Gender</label>
                            <select name="gender" class="form-select">
                                <option ${employeeData.gender == 'Male' ? 'selected' : ''}>Male</option>
                                <option ${employeeData.gender == 'Female' ? 'selected' : ''}>Female</option>
                                <option ${employeeData.gender == 'Other' ? 'selected' : ''}>Other</option>
                            </select>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Date of Birth</label>
                            <input type="date" name="dataOfBirth"
                                   value="${employeeData.dataOfBirth}"
                                   class="form-control">
                        </div>

                    </div>

                    <div class="mt-4 text-end">
                        <button type="submit" class="btn btn-success px-4">
                            Update Employee
                        </button>
                    </div>

                </form>

            </div>
        </div>
    </c:if>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
