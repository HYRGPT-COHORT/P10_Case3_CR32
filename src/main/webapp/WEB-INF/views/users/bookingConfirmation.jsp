<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Booking Confirmation</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
background:#f4f6f9;
}

.confirm-card{
max-width:600px;
margin:80px auto;
border-radius:10px;
box-shadow:0 4px 12px rgba(0,0,0,0.15);
overflow:hidden;
}

.confirm-header{
background:#28a745;
color:white;
padding:12px;
text-align:center;
font-weight:600;
font-size:18px;
}

.flight-icon{
font-size:40px;
color:#28a745;
}

.booking-id{
background:#e9f2fb;
padding:10px;
border-radius:6px;
font-weight:600;
color:#0d6efd;
}

.next-steps{
background:#f8f9fa;
padding:15px;
border-radius:6px;
font-size:14px;
}

.btn-area{
margin-top:20px;
}

</style>

</head>

<body>

<div class="card confirm-card">

<div class="confirm-header">
✔ Booking Confirmed!
</div>

<div class="card-body text-center">

<div class="flight-icon">
✈
</div>

<h5 class="mt-3">
Congratulations! Your flight is booked!
</h5>

<br>

<div class="booking-id">
Booking ID: ${bookingId}
</div>

<br>

<div class="row text-center mt-3">

<div class="col">
✔ Secured
<br>
<small>Your booking is protected</small>
</div>

<div class="col">
✉ Email Sent
<br>
<small>Confirmation details sent</small>
</div>

<div class="col">
📅 Ready
<br>
<small>Check-in 24hrs before</small>
</div>

</div>

<br>

<div class="next-steps text-start">

<strong>Next Steps:</strong>

<ul>
<li>Save your booking ID for future reference</li>
<li>Check your email for detailed itinerary</li>
<li>Arrive at airport 2 hours before departure</li>
<li>Complete online check-in 24 hours before flight</li>
</ul>

</div>

<div class="btn-area">

<a href="userdashboard" class="btn btn-success">
Go to Dashboard
</a>

<a href="javascript:window.print()" class="btn btn-outline-primary">
Print Confirmation
</a>

</div>

</div>

</div>

</body>
</html>