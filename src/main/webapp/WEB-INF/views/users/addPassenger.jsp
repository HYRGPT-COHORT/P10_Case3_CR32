<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>

<!DOCTYPE html>
<html>
<head>

<title>Add Passenger</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
background:#f4f6f9;
}

.passenger-card{
max-width:600px;
margin:60px auto;
border-radius:10px;
box-shadow:0 2px 10px rgba(0,0,0,0.1);
}

.card-header{
font-weight:600;
font-size:20px;
}

.remaining{
font-size:14px;
color:#6c757d;
}

.btn-primary{
width:100%;
padding:10px;
}

</style>

</head>

<body>

<div class="card passenger-card">

<div class="card-header">

Add Passenger ${currentPassenger}

<div class="remaining">
Remaining passengers: ${remainingPassengers}
</div>

</div>

<div class="card-body">

<form:form action="${pageContext.request.contextPath}/savePassenger"
method="post"
modelAttribute="ticket">
<input type ="hidden" name = "bookingId" value ="${bookingId }">

<!-- Passenger Name -->

<div class="mb-3">

<label class="form-label">Passenger Name *</label>

<form:input path="passengerName"
cssClass="form-control"
placeholder="Enter full name"/>

<form:errors path="passengerName" cssClass="text-danger"/>

</div>

<!-- Age -->

<div class="mb-3">

<label class="form-label">Age *</label>

<form:input path="age"
type="number"
cssClass="form-control"/>

<form:errors path="age" cssClass="text-danger"/>

</div>

<!-- Gender -->

<div class="mb-3">

<label class="form-label">Gender *</label>

<form:select path="gender" cssClass="form-control">

<form:option value="" label="Select Gender"/>

<form:option value="Male" label="Male"/>

<form:option value="Female" label="Female"/>

</form:select>

<form:errors path="gender" cssClass="text-danger"/>

</div>

<button type="submit" class="btn btn-primary">
Add Passenger & Continue
</button>

</form:form>

</div>

</div>

</body>
</html>