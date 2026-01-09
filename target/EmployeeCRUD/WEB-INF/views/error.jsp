
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Error Page</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow-lg">
        <div class="card-header bg-danger text-white">
            <h4>Error ${errorCode}</h4>
        </div>
        <div class="card-body">
            <p><strong>Message:</strong> ${errorMessage}</p>
            <p><strong>Timestamp:</strong> ${timestamp}</p>
            <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-primary">
                Go to Dashboard
            </a>
        </div>
    </div>
</div>

</body>
</html>
