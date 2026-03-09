<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>

<!DOCTYPE html>

<html>
<head>

<title>Book Flight</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
background:#f4f6f9;
font-family: Arial;
}

.booking-card{
max-width:520px;
margin:60px auto;
border-radius:8px;
box-shadow:0 2px 12px rgba(0,0,0,0.1);
}

.flight-banner{
background:#d9edf7;
padding:12px;
border-radius:6px;
font-weight:600;
margin-bottom:15px;
}

.btn-primary{
width:100%;
}

.btn-secondary{
width:100%;
margin-top:10px;
}

</style>

</head>

<body>

<div class="card booking-card">

<div class="card-header">
<h4>Book Flight</h4>
</div>

<div class="card-body">

<!-- Flight Number Banner -->

<div class="flight-banner">

Flight Number: ${flight.flightNumber}

</div>
<c:if test="${not empty seatError}">
<div class="alert alert-danger">
${seatError}
</div>
</c:if>

<form:form action="${pageContext.request.contextPath}/saveBooking"
method="post"
modelAttribute="booking">

<form:hidden path="flightId" value="${flight.flightId}" />

<!-- Journey Date -->

<div class="mb-3">

<label class="form-label">Journey Date *</label>

<form:input path="journeyDate"
id="journeyDate"
type="date"
cssClass="form-control"/>

<form:errors path="journeyDate" cssClass="text-danger"/>

</div>

<!-- Number of Passengers -->

<div class="mb-3">

<label class="form-label">Number of Passengers *</label>

<form:input path="seats"
type="number"
cssClass="form-control"
required="true"/>

<small class="text-muted">Maximum 10 passengers allowed</small>

<form:errors path="seats" cssClass="text-danger"/>

</div>

<!-- Buttons -->

<button type="submit" class="btn btn-primary">
Book Now
</button>

<a href="${pageContext.request.contextPath}/userdashboard"
class="btn btn-secondary">
Back to Dashboard </a>

</form:form>

</div>

</div>

<!-- Disable past dates for Journey Date -->
<script>
 
  (function () {
    var el = document.getElementById('journeyDate');
    if (!el) return;

    var now = new Date();
    now.setHours(0, 0, 0, 0); // today (local)
    var yyyy = now.getFullYear();
    var mm = String(now.getMonth() + 1).padStart(2, '0');
    var dd = String(now.getDate()).padStart(2, '0');

    el.min = yyyy + '-' + mm + '-' + dd; // allow today and future only
  })();
</script>

</body>

</html>
