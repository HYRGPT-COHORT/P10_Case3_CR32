<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<title>My Bookings</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: #f5f6f8;
}

.page-title {
	font-weight: 700;
}

.status-booked {
	background: #28a745;
	color: white;
	padding: 4px 10px;
	border-radius: 5px;
	font-size: 12px;
}

.status-cancelled {
	background: #6c757d;
	color: white;
	padding: 4px 10px;
	border-radius: 5px;
	font-size: 12px;
}
</style>

</head>

<body>

	<div class="container mt-5">

		<h3 class="page-title mb-4">My Bookings</h3>

		<table class="table table-bordered table-striped text-center">

			<thead class="table-dark">
				<tr>
					<th>Booking ID</th>
					<th>Flight Number</th>
					<th>Journey Date</th>
					<th>Status</th>
					<th>Action</th>
					<th>Cancel</th>
				</tr>
			</thead>

			<tbody>
			
				<c:if test="${empty bookings}">
					<tr>
						<td colspan="6" class="text-center">No booking available</td>
					</tr>
				</c:if>

				<c:forEach var="booking" items="${bookings}">
					<tr>

						<td>${booking.bookingId}</td>
						<td>${booking.flightNumber}</td>
						<td>${booking.journeyDate}</td>

						<td><c:choose>
								<c:when test="${booking.status == 'CONFIRMED'}">
									<span class="status-booked">BOOKED</span>
								</c:when>
								<c:otherwise>
									<span class="status-cancelled">CANCELLED</span>
								</c:otherwise>
							</c:choose></td>

						<td><a href="viewTickets?bookingId=${booking.bookingId}"
							class="btn btn-info btn-sm"> View Tickets </a></td>

						<td><c:choose>
								<c:when test="${booking.status == 'CONFIRMED'}">
									<a href="cancelBooking?bookingId=${booking.bookingId}"
										class="btn btn-danger btn-sm"> Cancel </a>
								</c:when>
								<c:otherwise>
									<button class="btn btn-secondary btn-sm" disabled>
										Cancel</button>
								</c:otherwise>
							</c:choose></td>

					</tr>
				</c:forEach>

			</tbody>

		</table>

		<div class="text-center mt-4">
			<a href="userdashboard" class="btn btn-secondary"> Back to
				Dashboard </a>
		</div>

	</div>

</body>
</html>