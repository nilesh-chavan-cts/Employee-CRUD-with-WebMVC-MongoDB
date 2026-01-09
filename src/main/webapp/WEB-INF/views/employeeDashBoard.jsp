<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title></title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body>

<jsp:include page="/WEB-INF/views/header.jsp" />

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<div class="container-fluid mt-4 px-4">

    <!-- Top Bar (UNCHANGED) -->
    <div class="bg-white shadow rounded-lg p-4 mb-4">
        <div class="row g-3 align-items-center">

            <div class="col-lg-6 col-md-12">
                <input type="text"
                       class="form-control"
                       placeholder="Search employee by name, email, department...">
            </div>

            <div class="col-lg-6 col-md-12 d-flex gap-2 flex-wrap justify-content-lg-end">
                <button class="btn btn-primary px-4">🔍 Search</button>

                <a href="${pageContext.request.contextPath}/register-employee"
                   class="btn btn-success px-4">
                    ➕ Add Employee
                </a>

                <a href="${pageContext.request.contextPath}/employee/load?email=${emp.email}"
                   class="btn btn-outline-secondary px-4">
                    ✏️ Edit Employee
                </a>
            </div>

        </div>
    </div>

    <!-- Employee Table -->
    <div class="bg-white shadow rounded-lg p-4">

        <h5 class="mb-3 font-semibold text-gray-700">Employee List</h5>

        <div class="table-responsive">
            <table class="table table-bordered table-hover align-middle text-center">

                <thead class="table-light">
                <tr>
                    <th>#</th>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Email</th>
                    <th>Department</th>
                    <th>Address</th>
                    <th>Salary</th>
                    <th>Role</th>
                    <th>Gender</th>
                    <th>Date of Birth</th>
                    <th>Actions</th>
                </tr>
                </thead>

                <tbody>

                <c:if test="${empty employeeList}">
                    <tr>
                        <td colspan="11" class="text-center text-muted">
                            No employees found
                        </td>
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
                            <!-- ✅ FIXED VIEW BUTTON -->
                            <button type="button"
                                    class="btn btn-sm btn-outline-primary"
                                    data-bs-toggle="modal"
                                    data-bs-target="#viewEmployeeModal"
                                    data-firstname="${emp.firstName}"
                                    data-lastname="${emp.lastName}"
                                    data-email="${emp.email}"
                                    data-dept="${emp.dept}"
                                    data-address="${emp.address}"
                                    data-salary="${emp.salary}"
                                    data-role="${emp.role}"
                                    data-gender="${emp.gender}"
                                    data-dob="${emp.dataOfBirth}">
                                View
                            </button>

                            <form action="${pageContext.request.contextPath}/employee/delete/${emp.email}"
                                  method="post" style="display:inline;">
                                <button class="btn btn-sm btn-outline-danger"
                                        onclick="return confirm('Are you sure?')">
                                    Delete
                                </button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>

                </tbody>

            </table>
        </div>
    </div>
</div>

<!-- ================= VIEW MODAL (ADDED ONLY) ================= -->
<div class="modal fade" id="viewEmployeeModal" tabindex="-1">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">

            <div class="modal-header">
                <h5 class="modal-title">Employee Details</h5>
                <button class="btn-close" data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body">
                <table class="table table-bordered">
                    <tr><th>First Name</th><td id="m_fn"></td></tr>
                    <tr><th>Last Name</th><td id="m_ln"></td></tr>
                    <tr><th>Email</th><td id="m_email"></td></tr>
                    <tr><th>Department</th><td id="m_dept"></td></tr>
                    <tr><th>Address</th><td id="m_address"></td></tr>
                    <tr><th>Salary</th><td id="m_salary"></td></tr>
                    <tr><th>Role</th><td id="m_role"></td></tr>
                    <tr><th>Gender</th><td id="m_gender"></td></tr>
                    <tr><th>Date of Birth</th><td id="m_dob"></td></tr>
                </table>
            </div>

        </div>
    </div>
</div>

<!-- Modal Script -->
<script>
    document.getElementById('viewEmployeeModal')
        .addEventListener('show.bs.modal', function (event) {

            const btn = event.relatedTarget;

            document.getElementById("m_fn").innerText = btn.getAttribute("data-firstname");
            document.getElementById("m_ln").innerText = btn.getAttribute("data-lastname");
            document.getElementById("m_email").innerText = btn.getAttribute("data-email");
            document.getElementById("m_dept").innerText = btn.getAttribute("data-dept");
            document.getElementById("m_address").innerText = btn.getAttribute("data-address");
            document.getElementById("m_salary").innerText = btn.getAttribute("data-salary");
            document.getElementById("m_role").innerText = btn.getAttribute("data-role");
            document.getElementById("m_gender").innerText = btn.getAttribute("data-gender");
            document.getElementById("m_dob").innerText = btn.getAttribute("data-dob");
        });
</script>

</body>
</html>
