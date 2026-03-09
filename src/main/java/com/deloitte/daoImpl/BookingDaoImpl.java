package com.deloitte.daoImpl;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import com.deloitte.dao.BookingDao;
import com.deloitte.model.Booking;

@Repository
public class BookingDaoImpl implements BookingDao {
	@Autowired
	private JdbcTemplate jdbcTemplate;
	@Override
	public int createBooking(Booking booking) {

	    String sql = "INSERT INTO booking (booking_date, journey_date, seats, total_price, status, flight_id, user_id) VALUES (?,?,?,?,?,?,?)";

	    KeyHolder keyHolder = new GeneratedKeyHolder();

	    jdbcTemplate.update(connection -> {

	        PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);

	        ps.setDate(1, new java.sql.Date(booking.getBookingDate().getTime()));
	        ps.setDate(2, new java.sql.Date(booking.getJourneyDate().getTime()));
	        ps.setInt(3, booking.getSeats());
	        ps.setDouble(4, booking.getTotalPrice());
	        ps.setString(5, booking.getStatus());
	        ps.setLong(6, booking.getFlightId());
	        ps.setLong(7, booking.getUserId());

	        return ps;
	    }, keyHolder);

	    return keyHolder.getKey().intValue();
	}
    @Override
    public List<Booking> getBookingsByUser(Long userId) {

    	String sql =
    	        "SELECT b.*, f.flight_number " +
    	        "FROM booking b " +
    	        " LEFT JOIN flight f ON b.flight_id = f.flight_id " +
    	        "WHERE b.user_id=?";

        return jdbcTemplate.query(sql, new Object[] { userId }, (rs, rowNum) -> {

            Booking booking = new Booking();

            booking.setBookingId(rs.getLong("booking_id"));
            booking.setBookingDate(rs.getDate("booking_date"));
            booking.setJourneyDate(rs.getDate("journey_date"));
            booking.setSeats(rs.getInt("seats"));
            booking.setTotalPrice(rs.getDouble("total_price"));
            booking.setStatus(rs.getString("status"));
            booking.setFlightId(rs.getLong("flight_id"));
            booking.setUserId(rs.getLong("user_id"));
            booking.setFlightNumber(rs.getString("flight_number"));
            return booking;
        });
    }
    @Override
    public Booking getBookingById(Long bookingId) {

        String sql = "SELECT * FROM booking WHERE booking_id=?";

        return jdbcTemplate.queryForObject(sql, new Object[]{bookingId}, (rs,rowNum)->{

            Booking booking = new Booking();
            booking.setBookingId(rs.getLong("booking_id"));
            booking.setBookingDate(rs.getDate("booking_date"));
            booking.setJourneyDate(rs.getDate("journey_date"));
            booking.setSeats(rs.getInt("seats"));
            booking.setTotalPrice(rs.getDouble("total_price"));
            booking.setStatus(rs.getString("status"));
            booking.setFlightId(rs.getLong("flight_id"));
            booking.setUserId(rs.getLong("user_id"));
           

            return booking;
        });
    }
    @Override
    public int updateBooking(Booking booking) {

        String sql = "UPDATE booking SET journey_date=?, seats=? WHERE booking_id=?";

        return jdbcTemplate.update(
                sql,
                booking.getJourneyDate(),
                booking.getSeats(),
                booking.getBookingId());
    }
    @Override
    public int cancelBooking(Long bookingId) {

        String sql = "UPDATE booking SET status='CANCELLED' WHERE booking_id=?";

        return jdbcTemplate.update(sql, bookingId);
    }


}