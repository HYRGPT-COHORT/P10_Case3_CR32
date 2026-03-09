<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"  prefix="fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1"/>
<title>Available Flights</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
:root{
--brand1:#667eea;
--brand2:#764ba2;
--ink:#111827;
--muted:#4b5563;
--cardShadow:0 16px 40px rgba(0,0,0,.10);
--radius:14px;
}

body{
font-family:Inter,system-ui,-apple-system,"Segoe UI",Roboto,Arial,sans-serif;
background:linear-gradient(135deg, rgba(102,126,234,.16), rgba(118,75,162,.12)), #f8fafc;
min-height:100vh;
color:var(--ink);
}

.app-nav{
background:#1f232b;
}

.brand{
font-weight:800;
letter-spacing:.2px;
}

.card-soft{
border:0;
border-radius:var(--radius);
box-shadow:var(--cardShadow);
overflow:hidden;
background:#fff;
}

.badge-pill{
display:inline-block;
padding:.35rem .75rem;
border-radius:999px;
font-weight:700;
font-size:.82rem;
background:rgba(102,126,234,.12);
color:#3f3cf1;
}

.btn-brand{
border:0;
color:#fff !important;
font-weight:700;
background:linear-gradient(135deg,var(--brand1),var(--brand2));
}

.btn-brand:hover{
filter:brightness(.96);
}

.route-chip{
display:inline-flex;
align-items:center;
gap:.5rem;
padding:.45rem .85rem;
border-radius:999px;
background:rgba(102,126,234,.10);
color:var(--muted);
font-size:.92rem;
white-space:nowrap;
}

.route-arrow{
color:var(--brand2);
font-weight:900;
}

.table-head{
background:linear-gradient(135deg,var(--brand1),var(--brand2));
color:#fff;
}

.price{
font-weight:800;
color:var(--brand2);
}

.form-label-col{
min-width:86px;
font-weight:700;
color:var(--muted);
margin:0;
}

a.link-brand{
color:var(--brand2);
text-decoration:none;
font-weight:700;
}

a.link-brand:hover{
text-decoration:underline;
}
</style>
</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark app-nav">
<div class="container py-2" style="max-width:1100px;">
<a class="navbar-brand brand" href="<c:url value='/'/>">Flight Reservation</a>

<div class="ms-auto d-flex gap-2">
<a class="btn btn-sm btn-brand px-3" href="<c:url value='/home'/>">Home</a>
<a class="btn btn-sm btn-brand px-3" href="<c:url value='/login'/>">Login</a>
<a class="btn btn-sm btn-brand px-3" href="<c:url value='/signup'/>">Sign Up</a>
</div>
</div>
</nav>

<div class="container py-4" style="max-width:1100px;">

<div class="row g-4 mb-4">

<div class="col-12 col-lg-7">
<div class="card-soft">
<div class="p-4">

<div class="d-flex align-items-center justify-content-between mb-3">
<span class="badge-pill">Search Flights</span>
</div>

<form action="<c:url value='/searchFlights'/>" method="get">

<div class="row g-2 align-items-center mb-3">
<div class="col-auto">
<label class="form-label-col" for="source">From</label>
</div>
<div class="col">
<input id="source" class="form-control" name="source"
value="<c:out value='${param.source}'/>"
placeholder="Enter departure city" required/>
</div>
</div>

<div class="row g-2 align-items-center mb-3">
<div class="col-auto">
<label class="form-label-col" for="destination">To</label>
</div>
<div class="col">
<input id="destination" class="form-control" name="destination"
value="<c:out value='${param.destination}'/>"
placeholder="Enter destination city" required/>
</div>
</div>

<button class="btn btn-brand w-100 py-2" type="submit">
Search Flights
</button>

</form>

</div>
</div>
</div>

<div class="col-12 col-lg-5">
<div class="card-soft">
<div class="p-4">

<div class="d-flex align-items-center justify-content-between mb-2">
<span class="badge-pill">User Actions</span>
</div>

<c:choose>

<c:when test="${empty sessionScope.userId}">
<p class="mb-3" style="color:var(--muted);">
You are not logged in. Login to book your tickets.
</p>

<div class="d-grid gap-2">
<a class="btn btn-brand py-2" href="<c:url value='/login'/>">Login</a>
<a class="btn btn-brand py-2" href="<c:url value='/signup'/>">Sign Up</a>
</div>
</c:when>

<c:otherwise>
<p class="mb-0" style="color:var(--muted);">
You are logged in. You can book flights below.
</p>
</c:otherwise>

</c:choose>

</div>
</div>
</div>

</div>

<div class="d-flex flex-column flex-md-row align-items-start align-items-md-center justify-content-between gap-2 mb-3">

<div>
<h2 class="mb-0" style="font-weight:800; color:var(--ink);">
Available Flights
</h2>

<div style="color:var(--muted); font-size:.95rem;">
Matching your search
</div>
</div>

<c:if test="${not empty param.source and not empty param.destination}">
<div class="route-chip">
<span>Route:</span>
<strong class="text-dark"><c:out value="${param.source}"/></strong>
<span class="route-arrow">→</span>
<strong class="text-dark"><c:out value="${param.destination}"/></strong>
</div>
</c:if>

</div>

<div class="card-soft">

<div class="table-responsive">

<table class="table align-middle mb-0 text-center">

<thead class="table-head">

<tr>
<th class="py-3 ps-3 text-start">Flight Number</th>
<th class="py-3">Source</th>
<th class="py-3">Destination</th>
<th class="py-3">Departure</th>
<th class="py-3">Arrival</th>
<th class="py-3">Price</th>
<th class="py-3 pe-3">Action</th>
</tr>

</thead>

<tbody>

<c:if test="${empty flights}">
<tr>
<td colspan="7" class="text-center py-4" style="color:#6b7280;">
No flights found for the selected route.
</td>
</tr>
</c:if>

<c:forEach var="flight" items="${flights}">

<tr>

<td class="ps-3 text-start" style="font-weight:700;">
<c:out value="${flight.flightNumber}"/>
</td>

<td><c:out value="${flight.source}"/></td>

<td><c:out value="${flight.destination}"/></td>

<td><c:out value="${flight.departureTime}"/></td>

<td><c:out value="${flight.arrivalTime}"/></td>

<td class="price">
<fmt:formatNumber value="${flight.pricePerSeat}" type="currency"/>
</td>

<td class="pe-3">

<c:url var="bookUrl" value="/bookFlight">
<c:param name="flightId" value="${flight.flightId}" />
</c:url>

<a href="${bookUrl}" class="btn btn-sm btn-brand px-3">
Book Now
</a>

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