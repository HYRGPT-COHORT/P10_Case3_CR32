<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>

<title>My Tickets</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
background:#f5f6f8;
}

.ticket-card{
border-radius:10px;
box-shadow:0 2px 10px rgba(0,0,0,0.1);
margin-bottom:20px;
}

.ticket-header{
background:#0d6efd;
color:white;
padding:10px;
border-top-left-radius:10px;
border-top-right-radius:10px;
font-weight:600;
}

.section-title{
font-weight:600;
color:#0d6efd;
margin-top:10px;
}

.label{
font-weight:500;
color:#6c757d;
}

</style>

</head>

<body>

<div class="container mt-5">

<h3 class="mb-4">My Tickets</h3>

<div class="row">

<c:forEach var="ticket" items="${tickets}">

<div class="col-md-6">

<div class="card ticket-card">

<div class="ticket-header">

Flight Ticket
<span class="float-end">PNR: ${ticket.pnrNo}</span>

</div>

<div class="card-body">

<div class="section-title">Passenger Information</div>

<p>
<span class="label">Name:</span> ${ticket.passengerName}
</p>

<p>
<span class="label">Gender:</span> ${ticket.gender}
</p>

<p>
<span class="label">Age:</span> ${ticket.age}
</p>

<div class="section-title">Travel Information</div>

<p>
<span class="label">Journey Date:</span> ${ticket.journeyDate}
</p>

<p>
<span class="label">Seat Number:</span> ${ticket.seatNo}
</p>

<div class="section-title">Booking Details</div>

<p>
<span class="label">Booking ID:</span> ${ticket.bookingId}
</p>

<p>
<span class="label">Status:</span>
<span class="badge bg-success">${ticket.status}</span>
</p>

</div>

</div>

</div>

</c:forEach>

</div>

<a href="myBookings" class="btn btn-secondary mt-3">
Back to My Bookings
</a>

</div>

</body>
</html>