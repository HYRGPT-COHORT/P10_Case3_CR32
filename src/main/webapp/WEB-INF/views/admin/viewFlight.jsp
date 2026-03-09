<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html>
<head>

<title>Flight Journey Status</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
background:#f4f6f9;
}

.header-bar{
background:#343a40;
color:white;
padding:10px 20px;
}

.header-bar a{
color:white;
text-decoration:none;
margin-right:20px;
}

.page-title{
font-weight:600;
}

.date-box{
background:#d1ecf1;
padding:10px;
border-radius:5px;
margin-bottom:20px;
}

.badge-passenger{
background:#0d6efd;
color:white;
padding:4px 8px;
border-radius:5px;
}

.badge-booking{
background:#6c757d;
color:white;
padding:4px 8px;
border-radius:5px;
}

.revenue{
color:green;
font-weight:600;
}

</style>

</head>

<body>

<!-- Top Navigation -->

<div class="header-bar">

<strong>Flight Reservation</strong>

<span style="margin-left:40px;">
<a href="home">Home</a>
<a href="admindashboard">Dashboard</a>
<a href="addFlight">Add Flight</a>
</span>

</div>


<div class="container mt-4">

<div class="d-flex justify-content-between align-items-center mb-3">

<h4 class="page-title">✈ Flight Journey Status</h4>

<a href="admindashboard" class="btn btn-secondary btn-sm">
← Back to Dashboard
</a>

</div>


<!-- Current Date -->

<div class="date-box">

<strong>Current Date :</strong>

<fmt:formatDate value="<%= new java.util.Date() %>" pattern="yyyy-MM-dd"/>

</div>


<!-- Tabs -->

<ul class="nav nav-tabs">

<li class="nav-item">
<a class="nav-link active" data-bs-toggle="tab" href="#upcoming">
Upcoming Journeys
</a>
</li>

<li class="nav-item">
<a class="nav-link" data-bs-toggle="tab" href="#completed">
Completed Journeys
</a>
</li>

</ul>


<div class="tab-content mt-3">


<!-- UPCOMING JOURNEYS -->

<div id="upcoming" class="tab-pane fade show active">

<table class="table table-bordered table-striped text-center">

<thead class="table-primary">

<tr>

<th>Flight Number</th>
<th>Journey Date</th>
<th>Total Passengers</th>
<th>Total Bookings</th>
<th>Total Revenue</th>
<th>Days Until Journey</th>

</tr>

</thead>

<tbody>

<c:if test="${empty upcomingFlights}">
<tr>
<td colspan="6" class="text-center">No journeys available</td>
</tr>
</c:if>

<c:forEach var="flight" items="${upcomingFlights}">

<tr>

<td><span class="badge bg-info">${flight.flight_number}</span></td>

<td>${flight.journey_date}</td>

<td>
<span class="badge-passenger">
${flight.totalPassengers}
</span>
</td>

<td>
<span class="badge-booking">
${flight.totalBookings}
</span>
</td>

<td class="revenue">
₹${flight.totalRevenue}
</td>

<td>${flight.daysUntilJourney} days</td>

</tr>

</c:forEach>

</tbody>

</table>

</div>



<!-- COMPLETED JOURNEYS -->

<div id="completed" class="tab-pane fade">

<table class="table table-bordered table-striped text-center">

<thead class="table-secondary">

<tr>

<th>Flight Number</th>
<th>Journey Date</th>
<th>Total Passengers</th>
<th>Total Bookings</th>
<th>Total Revenue</th>
<th>Status</th>

</tr>

</thead>

<tbody>
<c:if test="${empty completedFlights}">
<tr>
<td colspan="6" class="text-center">No journeys available</td>
</tr>
</c:if>

<c:forEach var="flight" items="${completedFlights}">

<tr>

<td><span class="badge bg-info">${flight.flight_number}</span></td>

<td>${flight.journey_date}</td>

<td>${flight.totalPassengers}</td>

<td>${flight.totalBookings}</td>

<td class="revenue">₹${flight.totalRevenue}</td>

<td>
<span class="badge bg-success">Completed</span>
</td>

</tr>

</c:forEach>

</tbody>

</table>

</div>


</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>