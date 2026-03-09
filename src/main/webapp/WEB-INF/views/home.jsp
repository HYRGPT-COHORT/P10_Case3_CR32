<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Flight Reservation System</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
</head>
<body style="background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%); min-height: 100vh; font-family: 'Inter', sans-serif;">

<nav class="navbar navbar-light bg-white shadow-sm">
    <div class="container py-2">
        <a class="navbar-brand fw-bold text-primary" href="#" style="font-size: 1.5rem;">
            ✈️ Flight Reservation
        </a>
        <div>
            <a href="signup" class="btn text-white me-2 px-4" style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border: none; border-radius: 8px; font-weight: 500;">Signup</a>
            <a href="login" class="btn text-white px-4" style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border: none; border-radius: 8px; font-weight: 500;">Login</a>
        </div>
    </div>
</nav>

<div class="container mt-5 pt-4">
    <div class="card shadow-lg border-0 col-md-8 col-lg-7 mx-auto" style="border-radius: 20px;">
        <div class="card-header text-white text-center py-4 border-0" style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border-radius: 20px 20px 0 0;">
            <h2 class="mb-1 fw-bold">Find Your Perfect Flight</h2>
            <p class="mb-0" style="opacity: 0.9; font-size: 1rem;">Search from thousands of flights to your destination</p>
        </div>

        <div class="card-body p-5">

            <form:form action="searchFlights" method="post" modelAttribute="searchFlight">

                <div class="row g-4">

                    <div class="col-md-6">
                        <label class="form-label fw-semibold text-dark mb-2" style="font-size: 0.95rem;">Departure City</label>

                        <form:input path="source"
                               class="form-control form-control-lg border-2"
                               placeholder="From where?"
                               style="border-radius: 10px; padding: 12px 16px; font-size: 1rem;" />

                        <form:errors path="source" cssClass="text-danger"/>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label fw-semibold text-dark mb-2" style="font-size: 0.95rem;">Destination City</label>

                        <form:input path="destination"
                               class="form-control form-control-lg border-2"
                               placeholder="Where to?"
                               style="border-radius: 10px; padding: 12px 16px; font-size: 1rem;" />

                        <form:errors path="destination" cssClass="text-danger"/>
                    </div>

                    <div class="col-12 mt-4">
                        <button type="submit" class="btn btn-lg w-100 fw-semibold text-white"
                                style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border: none; border-radius: 10px; padding: 14px; font-size: 1.1rem;">
                            Search Flights
                        </button>
                    </div>

                </div>

            </form:form>

        </div>
    </div>
    
    <div class="text-center mt-4">
        <p class="text-white small" style="opacity: 0.8;">Secure • Fast • Reliable</p>
    </div>
</div>

</body>
</html>