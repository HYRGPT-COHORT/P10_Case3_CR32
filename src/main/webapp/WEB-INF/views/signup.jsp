<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Signup - Flight Reservation</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
</head>

<body style="background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%); min-height: 100vh; font-family: 'Inter', sans-serif;">

<nav class="navbar navbar-light bg-white shadow-sm">
    <div class="container py-2">
        <div class="d-flex justify-content-between w-100 align-items-center">
    <a class="navbar-brand fw-bold text-primary" href="home" style="font-size: 1.5rem;">
        ✈️ Flight Reservation
    </a>

   <a href="home"
class="btn btn-sm text-white"
style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border:none;">
Home
</a>
</div>
    </div>
</nav>

<div class="container mt-5 pt-4">
    <div class="card shadow-lg border-0 col-md-5 mx-auto" style="border-radius: 20px;">
        <div class="card-header text-white text-center py-4 border-0" style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border-radius: 20px 20px 0 0;">
            <h3 class="mb-1 fw-bold">Create Account</h3>
            <p class="mb-0 small" style="opacity: 0.9;">Join us and start your journey</p>
        </div>

        <div class="card-body p-5">
        <div class="card-body p-5">

<c:if test="${not empty error}">
    <div class="alert alert-danger">
        ${error}
    </div>
</c:if>



            <form:form action="register" modelAttribute="user" method="post">

                <!-- Global / form-level errors -->
                <form:errors path="" element="div" cssClass="alert alert-danger mb-4" />

                <div class="mb-4">
                    <label class="form-label fw-semibold text-dark mb-2" style="font-size: 0.95rem;">Email Address</label>

                    <form:input
                        path="email"
                        type="email"
                        class="form-control form-control-lg border-2"
                        cssErrorClass="form-control form-control-lg border-2 is-invalid"
                        placeholder="Enter your email"
                        style="border-radius: 10px; padding: 12px 16px; font-size: 1rem;" />

                    <!-- Field-level error -->
                    <form:errors path="email" element="div" cssClass="invalid-feedback d-block" />
                </div>

                <div class="mb-4">
                    <label class="form-label fw-semibold text-dark mb-2" style="font-size: 0.95rem;">Password</label>

                    <form:password
                        path="password"
                        class="form-control form-control-lg border-2"
                        cssErrorClass="form-control form-control-lg border-2 is-invalid"
                        placeholder="Create a strong password"
                        style="border-radius: 10px; padding: 12px 16px; font-size: 1rem;" />

                    <!-- Field-level error -->
                    <form:errors path="password" element="div" cssClass="invalid-feedback d-block" />
                </div>

                <button type="submit" class="btn btn-lg w-100 mb-3 fw-semibold text-white"
                        style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border: none; border-radius: 10px; padding: 14px; font-size: 1.1rem;">
                    Create Account
                </button>

            </form:form>

            <div class="text-center mt-4 pt-3" style="border-top: 1px solid #e9ecef;">
                <p class="text-muted mb-0" style="font-size: 0.95rem;">
                    Already have an account?
                    <a href="login" class="text-decoration-none fw-semibold" style="color: #667eea;">Login here</a>
                </p>
            </div>
        </div>
    </div>

    <div class="text-center mt-4">
        <p class="text-white small" style="opacity: 0.8;">Secure • Fast • Reliable</p>
    </div>
</div>

</body>
</html>

