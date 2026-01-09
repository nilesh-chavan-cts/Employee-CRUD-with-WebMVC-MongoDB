<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<body>

	<jsp:include page="/WEB-INF/views/header.jsp" />

	<div class="container-fluid mt-4 px-4">

	    <!-- Top Bar -->
	    <div class="bg-white shadow rounded-lg p-4 mb-4">
	        <div class="row g-3 align-items-center">

	            <!-- Search Input -->
	            <div class="col-lg-6 col-md-12">
	                <input type="text"
	                       class="form-control"
	                       placeholder="Search employee by name, email, department...">
	            </div>

	            <!-- Action Buttons -->
	            <div class="col-lg-6 col-md-12 d-flex gap-2 flex-wrap justify-content-lg-end">
	                <button class="btn btn-primary px-4">
	                    🔍 Search
	                </button>

					<a href="${pageContext.request.contextPath}/register-employee"
					   class="btn btn-success px-4">
					   ➕ Add Employee
					</a>

					<a href="${pageContext.request.contextPath}/employee/load?email=${emp.email}" class="btn btn-outline-secondary px-4">

	               
	                    ✏️ Edit Employee
	               </a>
	            </div>

	        </div>
	    </div>

	    <!-- Employee Table -->
	    <div class="bg-white shadow rounded-lg p-4">

	        <h5 class="mb-3 font-semibold text-gray-700">
	            Employee List
	        </h5>

	        <!-- Responsive Table Wrapper -->
	        <div class="table-responsive">

	            <table class="table table-bordered table-hover align-middle text-center">

	                <thead class="table-light">
	                    <tr class="text-sm uppercase text-gray-600">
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
					            <a href="${pageContext.request.contextPath}/employee/view/${emp.id}"
					               class="btn btn-sm btn-outline-primary">
					                View
					            </a>

					            <a href="${pageContext.request.contextPath}/employee/edit/${emp.email}"
					               class="btn btn-sm btn-outline-warning">
					                Edit
					            </a>

								<form action="${pageContext.request.contextPath}/employee/delete/${emp.email}" method="post">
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

</body>
</html>

