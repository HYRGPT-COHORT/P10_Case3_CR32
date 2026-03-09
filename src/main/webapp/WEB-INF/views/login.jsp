<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login - Flight Reservation</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap"
	rel="stylesheet">

<style type="text/css">
.errors {
	color: #dc3545;
	font-size: 0.9rem;
	margin-top: 6px;
}
</style>
</head>

<body
	style="background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%); min-height: 100vh; font-family: 'Inter', sans-serif;">

	<nav class="navbar navbar-light bg-white shadow-sm">
		<div class="container py-2">
			<div class="d-flex justify-content-between w-100 align-items-center">
				<a class="navbar-brand fw-bold text-primary" href="home"
					style="font-size: 1.5rem;"> ✈️ Flight Reservation </a> <a
					href="home" class="btn btn-sm text-white"
					style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border: none;">
					Home </a> </a>
			</div>
		</div>
	</nav>

	<div class="container mt-5 pt-4">
		<div class="card shadow-lg border-0 col-md-5 mx-auto"
			style="border-radius: 20px;">
			<div class="card-header text-white text-center py-4 border-0"
				style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border-radius: 20px 20px 0 0;">
				<h3 class="mb-1 fw-bold">Welcome Back</h3>
				<p class="mb-0 small" style="opacity: 0.9;">Login to continue
					your journey</p>
			</div>

			<div class="card-body p-5">

				<form:form action="${pageContext.request.contextPath}/doLogin"
					method="post" modelAttribute="user" novalidate="novalidate">
					<div class="mb-4">
						<label class="form-label fw-semibold text-dark mb-2"
							style="font-size: 0.95rem;">Email Address</label>

						<form:input path="email" type="text"
							cssClass="form-control form-control-lg border-2"
							placeholder="Enter your email" required="required"
							style="border-radius: 10px; padding: 12px 16px; font-size: 1rem;" />

						<form:errors path="email" cssClass="errors" />
					</div>

					<div class="mb-4">
						<label class="form-label fw-semibold text-dark mb-2"
							style="font-size: 0.95rem;">Password</label>

						<form:password path="password"
							cssClass="form-control form-control-lg border-2"
							placeholder="Enter your password" required="required"
							style="border-radius: 10px; padding: 12px 16px; font-size: 1rem;" />

						<form:errors path="password" cssClass="errors" />
					</div>

					<button type="submit"
						class="btn btn-lg w-100 mb-3 fw-semibold text-white"
						style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border: none; border-radius: 10px; padding: 14px; font-size: 1.1rem;">
						Login</button>
				</form:form>

				<!-- Error Message Display -->
				<div class="text-center mb-3">
					<span class="text-danger fw-semibold" style="font-size: 0.95rem;">${error}</span>
				</div>

				<div class="text-center mt-4 pt-3"
					style="border-top: 1px solid #e9ecef;">
					<p class="text-muted mb-0" style="font-size: 0.95rem;">
						Don't have an account? <a href="signup"
							class="text-decoration-none fw-semibold" style="color: #667eea;">Create
							new account</a>
					</p>
				</div>

			</div>
		</div>

		<div class="text-center mt-4"></div>
	</div>

</body>
</html>
