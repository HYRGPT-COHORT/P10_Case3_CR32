<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>

<!DOCTYPE html>
<html>
<head>
<title>Add Flight</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>

<body
	style="font-family: Inter, system-ui, -apple-system, 'Segoe UI', Roboto, Arial, sans-serif; min-height: 100vh; background: linear-gradient(135deg, rgba(102, 126, 234, .18), rgba(118, 75, 162, .14)), #f8f9fa;">

	<div class="container py-5">
		<div class="row justify-content-center">
			<div class="col-12 col-md-8 col-lg-6">

				<div class="mb-3">
					<div class="d-flex align-items-center justify-content-between">
						<div>
							<h3 class="mb-1"
								style="font-weight: 700; letter-spacing: .2px; color: #111827;">
								Add New Flight</h3>
							<div style="font-size: .95rem; color: #4b5563;">Enter
								flight details</div>
						</div>

						<a href="${pageContext.request.contextPath}/admindashboard"
							class="text-decoration-none me-2"
							style="font-weight: 700; color: #ffffff; padding: .55rem .90rem; border-radius: 999px; display: inline-block; background: linear-gradient(135deg, #667eea, #764ba2);">
							Admin Dashboard </a> <a
							href="${pageContext.request.contextPath}/viewFlights"
							class="text-decoration-none"
							style="font-weight: 700; color: #ffffff; padding: .55rem .90rem; border-radius: 999px; display: inline-block; background: linear-gradient(135deg, #667eea, #764ba2);">
							View Flights </a>
					</div>
				</div>

				<div class="card border-0"
					style="border-radius: 16px; box-shadow: 0 16px 40px rgba(0, 0, 0, .20);">
					<div class="card-body p-4 p-md-5">
						<c:if test="${not empty flightError}">
							<div class="alert alert-danger">${flightError}</div>
						</c:if>
						<form:form action="${pageContext.request.contextPath}/saveFlight"
							method="post" modelAttribute="flight">

							<div class="mb-3">
								<label class="form-label" style="font-weight: 600;">Flight
									Number</label>
								<form:input path="flightNumber" class="form-control"
									style="border-radius:12px; padding:.65rem .85rem;"
									placeholder="Enter flight number" />
								<form:errors path="flightNumber" cssClass="text-danger" />
							</div>

							<div class="row">
								<div class="col-md-6 mb-3">
									<label class="form-label" style="font-weight: 600;">Source</label>
									<form:input path="source" class="form-control"
										style="border-radius:12px; padding:.65rem .85rem;"
										placeholder="Enter source" />
									<form:errors path="source" cssClass="text-danger" />
								</div>
								<div class="col-md-6 mb-3">
									<label class="form-label" style="font-weight: 600;">Destination</label>
									<form:input path="destination" class="form-control"
										style="border-radius:12px; padding:.65rem .85rem;"
										placeholder="Enter destination" />
									<form:errors path="destination" cssClass="text-danger" />
								</div>
							</div>

							<div class="row">
								<div class="col-md-6 mb-3">
									<label class="form-label" style="font-weight: 600;">Departure
										Time</label>
									<form:input path="departureTime" type="time"
										class="form-control"
										style="border-radius: 12px; padding: .65rem .85rem;" />

									<form:errors path="departureTime" cssClass="text-danger" />

								</div>
								<div class="col-md-6 mb-3">
									<label class="form-label" style="font-weight: 600;">Arrival
										Time</label>
									<form:input path="arrivalTime" type="time" class="form-control"
										style="border-radius: 12px; padding: .65rem .85rem;" />

									<form:errors path="arrivalTime" cssClass="text-danger" />

								</div>
							</div>

							<div class="row">
								<div class="col-md-6 mb-3">
									<label class="form-label" style="font-weight: 600;">Capacity</label>
									<form:input path="capacity" type="number" class="form-control"
										style="border-radius: 12px; padding: .65rem .85rem;"
										placeholder="Enter capacity" />

									<form:errors path="capacity" cssClass="text-danger" />
								</div>
								<div class="col-md-6 mb-3">
									<label class="form-label" style="font-weight: 600;">Price
										Per Seat</label>
									<form:input path="pricePerSeat" type="number"
										class="form-control"
										style="border-radius: 12px; padding: .65rem .85rem;"
										placeholder="Enter price" step="0.01" />

									<form:errors path="pricePerSeat" cssClass="text-danger" />
								</div>
							</div>

							<button type="submit" class="btn w-100"
								style="border-radius: 12px; padding: .75rem 1rem; font-weight: 700; color: #fff; background: linear-gradient(135deg, #667eea, #764ba2); border: 0;">
								Add Flight</button>

						</form:form>

					</div>
				</div>

				<div class="text-center mt-3"
					style="color: rgba(255, 255, 255, .9); font-size: .9rem;"></div>

			</div>
		</div>
	</div>
</body>
</html>
