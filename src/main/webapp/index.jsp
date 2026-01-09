<%@ page contentType="text/html;charset=UTF-8" %>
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

	                <button class="btn btn-outline-secondary px-4">
	                    ✏️ Edit Employee
	                </button>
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
	                    <!-- Sample Row -->
	                    <tr>
	                        <td>1</td>
	                        <td>John</td>
	                        <td>Doe</td>
	                        <td>john.doe@email.com</td>
	                        <td>IT</td>
	                        <td>New York</td>
	                        <td>$60,000</td>
	                        <td>Developer</td>
	                        <td>Male</td>
	                        <td>1995-06-15</td>
	                        <td>
	                            <button class="btn btn-sm btn-outline-primary">View</button>
	                            <button class="btn btn-sm btn-outline-warning">Edit</button>
	                            <button class="btn btn-sm btn-outline-danger">Delete</button>
	                        </td>
	                    </tr>

	                    <!-- More rows will come from backend later -->

	                </tbody>

	            </table>
	        </div>

	    </div>
	</div>

</body>
</html>

