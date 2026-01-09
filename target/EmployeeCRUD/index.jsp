<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Employee List</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>

<jsp:include page="/WEB-INF/views/header.jsp" />

<div class="container-fluid mt-4 px-4">

    <!-- Top Bar -->
    <div class="bg-white shadow rounded p-4 mb-4">
        <div class="row g-3 align-items-center">

            <div class="col-lg-6">
                <input type="text" class="form-control"
                       placeholder="Search employee by name, email, department...">
            </div>

            <div class="col-lg-6 d-flex gap-2 justify-content-end">
                <a href="${pageContext.request.contextPath}/register-employee"
                   class="btn btn-success">
                    ➕ Add Employee
                </a>
            </div>

        </div>
    </div>

    <!-- Employee Table -->
    <div class="bg-white shadow rounded p-4">

        <h5 class="mb-3">👥 Employee List</h5>

        <div class="table-responsive">
            <table class="table table-bordered table-hover align-middle text-center">

                <thead class="table-light">
                <tr>
                    <th>#</th>
                    <th>First</th>
                    <th>Last</th>
                    <th>Email</th>
                    <th>Dept</th>
                    <th>Address</th>
                    <th>Salary</th>
                    <th>Role</th>
                    <th>Gender</th>
                    <th>DOB</th>
                    <th>Actions</th>
                </tr>
                </thead>

                <tbody>

                <c:if test="${empty employeeList}">
                    <tr>
                        <td colspan="11" class="text-muted">No employees found</td>
                    </tr>
                </c:if>

                <c:forEach var="emp" items="${employeeList}" varStatus="status">
                    <tr>
                        <td>${status.count}</td>
                        <td>${emp.firstName}</td>
                        <td>${emp.lastName}</td>
                        <td>${emp.email}</td>
                        <td>${emp.dept}</td>
                        <td>${emp.address}</td>
                        <td>${emp.salary}</td>
                        <td>${emp.role}</td>
                        <td>${emp.gender}</td>
                        <td>${emp.dataOfBirth}</td>

                        <td>
                            <!-- VIEW BUTTON -->
                            <button class="btn btn-sm btn-outline-primary"
                                    data-bs-toggle="modal"
                                    data-bs-target="#viewEmployeeModal"
                                    data-name="${emp.firstName} ${emp.lastName}"
                                    data-email="${emp.email}"
                                    data-dept="${emp.dept}"
                                    data-address="${emp.address}"
                                    data-salary="${emp.salary}"
                                    data-role="${emp.role}"
                                    data-gender="${emp.gender}"
                                    data-dob="${emp.dataOfBirth}">
                                View
                            </button>

                            <!-- DELETE -->
                            <a href="${pageContext.request.contextPath}/employee/delete/${emp.id}"
                               class="btn btn-sm btn-outline-danger"
                               onclick="return confirm('Are you sure you want to delete?')">
                                Delete
                            </a>
                        </td>
                    </tr>
                </c:forEach>

                </tbody>

            </table>
        </div>
    </div>
</div>

<!-- ================= VIEW EMPLOYEE MODAL ================= -->
<div class="modal fade" id="viewEmployeeModal" tabindex="-1">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">

            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title">👤 Employee Details</h5>
                <button type="button" class="btn-close btn-close-white"
                        data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body">
                <div class="row g-3">

                    <div class="col-md-6">
                        <strong>Name</strong>
                        <p id="v-name"></p>
                    </div>

                    <div class="col-md-6">
                        <strong>Email</strong>
                        <p id="v-email"></p>
                    </div>

                    <div class="col-md-6">
                        <strong>Department</strong>
                        <p id="v-dept"></p>
                    </div>

                    <div class="col-md-6">
                        <strong>Role</strong>
                        <p id="v-role"></p>
                    </div>

                    <div class="col-md-6">
                        <strong>Salary</strong>
                        <p id="v-salary"></p>
                    </div>

                    <div class="col-md-6">
                        <strong>Gender</strong>
                        <p id="v-gender"></p>
                    </div>

                    <div class="col-md-6">
                        <strong>Date of Birth</strong>
                        <p id="v-dob"></p>
                    </div>

                    <div class="col-md-12">
                        <strong>Address</strong>
                        <p id="v-address"></p>
                    </div>

                </div>
            </div>

            <div class="modal-footer">
                <button class="btn btn-secondary"
                        data-bs-dismiss="modal">Close</button>
            </div>

        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
    const modal = document.getElementById('viewEmployeeModal');

    modal.addEventListener('show.bs.modal', function (event) {
        const btn = event.relatedTarget;

        document.getElementById('v-name').innerText = btn.getAttribute('data-name');
        document.getElementById('v-email').innerText = btn.getAttribute('data-email');
        document.getElementById('v-dept').innerText = btn.getAttribute('data-dept');
        document.getElementById('v-role').innerText = btn.getAttribute('data-role');
        document.getElementById('v-salary').innerText = btn.getAttribute('data-salary');
        document.getElementById('v-gender').innerText = btn.getAttribute('data-gender');
        document.getElementById('v-dob').innerText = btn.getAttribute('data-dob');
        document.getElementById('v-address').innerText = btn.getAttribute('data-address');
    });
</script>

</body>
</html>
