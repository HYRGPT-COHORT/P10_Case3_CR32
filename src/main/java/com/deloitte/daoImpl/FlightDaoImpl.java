package com.deloitte.daoImpl;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.deloitte.dao.FlightDao;
import com.deloitte.model.Flight;

@Repository
public class FlightDaoImpl implements FlightDao {

	@Autowired
	private JdbcTemplate jdbcTemplate;

	@Override
	public int addFlight(Flight flight) {
		String sql = "INSERT INTO flight(flight_number,source,destination,departure_time,arrival_time,capacity,price_per_seat) VALUES(?,?,?,?,?,?,?)";

		return jdbcTemplate.update(sql, flight.getFlightNumber(), flight.getSource(),
				flight.getDestination(), flight.getDepartureTime(), flight.getArrivalTime(), flight.getCapacity(),
				flight.getPricePerSeat());

	}
	@Override
	public List<Map<String, Object>> getFlightJourneyStatus() {

	    String sql =
	        "SELECT " +
	        "f.flight_number, " +
	        "b.journey_date, " +
	        "COUNT(t.pnr_no) AS totalPassengers, " +
	        "COUNT(DISTINCT b.booking_id) AS totalBookings, " +
	        "COUNT(t.pnr_no) * MAX(f.price_per_seat) AS totalRevenue, " +
	        "DATEDIFF(b.journey_date, CURDATE()) AS daysUntilJourney " +
	        "FROM booking b " +
	        "JOIN flight f ON b.flight_id = f.flight_id " +
	        "JOIN ticket t ON b.booking_id = t.booking_id " +
	         "WHERE b.status ='CONFIRMED'"+
	        "GROUP BY f.flight_id, f.flight_number, b.journey_date " +
	        "ORDER BY b.journey_date";

	    return jdbcTemplate.queryForList(sql);
	}

	@Override
	public List<Flight> getAllFlights() {
		String sql = "SELECT * FROM flight";

		return jdbcTemplate.query(sql, (rs, rowNum) -> {
			Flight f = new Flight();
			f.setFlightId(rs.getLong("flight_id"));
			f.setFlightNumber(rs.getString("flight_number"));
			f.setSource(rs.getString("source"));
			f.setDestination(rs.getString("destination"));
			f.setDepartureTime(rs.getString("departure_time"));
			f.setArrivalTime(rs.getString("arrival_time"));
			f.setCapacity(rs.getInt("capacity"));
			f.setPricePerSeat(rs.getDouble("price_per_seat"));
			return f;

		});

	}
	
	

	@Override
	public List<Flight> searchFlights(String source, String destination) {
		String sql = "SELECT * FROM flight WHERE source=? AND destination=?";
		return jdbcTemplate.query(sql, new Object[] { source, destination }, (rs, rowNum) -> {
			Flight f = new Flight();
			f.setFlightId(rs.getLong("flight_id"));
			f.setFlightNumber(rs.getString("flight_number"));
			f.setSource(rs.getString("source"));
			f.setDestination(rs.getString("destination"));
			f.setDepartureTime(rs.getString("departure_time"));
			f.setArrivalTime(rs.getString("arrival_time"));
			f.setCapacity(rs.getInt("capacity"));
			f.setPricePerSeat(rs.getDouble("price_per_seat"));
			return f;
		});

	}

	@Override
	public Flight getFlightById(Long flightId) {
		String sql = "SELECT * FROM flight WHERE flight_id=?";

		return jdbcTemplate.queryForObject(sql, new Object[] { flightId }, (rs, rowNum) -> {
			Flight f = new Flight();
			f.setFlightId(rs.getLong("flight_id"));
			f.setFlightNumber(rs.getString("flight_number"));
			f.setSource(rs.getString("source"));
			f.setDestination(rs.getString("destination"));
			f.setDepartureTime(rs.getString("departure_time"));
			f.setArrivalTime(rs.getString("arrival_time"));
			f.setCapacity(rs.getInt("capacity"));
			f.setPricePerSeat(rs.getDouble("price_per_seat"));
			return f;

		});

	}

	@Override
	public int updateCapacity(Long flightId, int capacity) {
		String sql = "UPDATE flight SET capacity=? WHERE flight_id=?";
		return jdbcTemplate.update(sql, capacity, flightId);

	}
	@Override
	public boolean flightNumberExists(String flightNumber) {
		
		String sql = "SELECT COUNT(*) FROM flight WHERE flight_number=?";

	    Integer count = jdbcTemplate.queryForObject(
	            sql,
	            Integer.class,
	            flightNumber
	    );

	    return count != null && count > 0;
	}

}
