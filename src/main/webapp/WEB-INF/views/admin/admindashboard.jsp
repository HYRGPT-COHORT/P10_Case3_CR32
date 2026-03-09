<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard - Flight Reservation</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
</head>
<body style="background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%); min-height: 100vh; font-family: 'Inter', sans-serif;">

<nav class="navbar navbar-light bg-white shadow-sm">
    <div class="container py-2">
        <a class="navbar-brand fw-bold text-primary" href="index.jsp" style="font-size: 1.5rem;">
            ✈️ Flight Reservation
        </a>
        <div class="d-flex align-items-center">
            <span class="badge me-3 px-3 py-2" style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); font-size: 0.95rem; font-weight: 600; border-radius: 25px;">
                Admin Panel
            </span>
            <a href="${pageContext.request.contextPath}/logout"class="btn text-white fw-semibold" style="background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%); border: none; border-radius: 10px; padding: 10px 25px;">
                Logout
            </a>
        </div>
    </div>
</nav>

<div class="container mt-5 pt-4">
    <!-- Welcome Header -->
    <div class="text-center mb-5">
        <h2 class="fw-bold text-dark mb-2">Admin Dashboard</h2>
        <p class="text-muted" style="font-size: 1.1rem;">Manage flights and reservations</p>
    </div>

    <!-- Dashboard Cards -->
    <div class="row g-4">
        <!-- Add New Flight Card -->
        <div class="col-md-6">
            <div class="card shadow-lg border-0" style="border-radius: 20px;">
                <div class="card-body p-5 text-center">
                    <div class="mb-4" style="font-size: 4rem;">➕</div>
                    <h4 class="fw-bold mb-3">Add New Flight</h4>
                    <p class="text-muted mb-4">Create and schedule new flights</p>
                    <a href="addFlight" class="btn w-100 text-white fw-semibold" 
                       style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border: none; border-radius: 15px; padding: 20px; font-size: 1.2rem;">
                        Add New Flight
                    </a>
                </div>
            </div>
        </div>

        <!-- View Flights Card -->
        <div class="col-md-6">
            <div class="card shadow-lg border-0" style="border-radius: 20px;">
                <div class="card-body p-5 text-center">
                    <div class="mb-4" style="font-size: 4rem;">✈️</div>
                    <h4 class="fw-bold mb-3">View Flights</h4>
                    <p class="text-muted mb-4">Manage all scheduled flights</p>
                    <a href="viewFlights" class="btn w-100 text-white fw-semibold" 
                       style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border: none; border-radius: 15px; padding: 20px; font-size: 1.2rem;">
                        View Flights
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>
