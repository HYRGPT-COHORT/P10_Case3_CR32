package com.deloitte.daoImpl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.deloitte.dao.TicketDao;
import com.deloitte.model.Ticket;
@Repository
public class TicketDaoImpl implements TicketDao {
 @Autowired
 private JdbcTemplate jdbcTemplate;
	@Override
	public int saveTicket(Ticket ticket) {
		String sql = "INSERT INTO ticket(passenger_name,gender,age,journey_date,seat_no,booking_id,status) VALUES(?,?,?,?,?,?,?)";

        return jdbcTemplate.update(
                sql,
                ticket.getPassengerName(),
                ticket.getGender(),
                ticket.getAge(),
                ticket.getJourneyDate(),
                ticket.getSeatNo(),
                ticket.getBookingId(),
                ticket.getStatus()
        );
	}
	@Override
	public List<Ticket> getTicketsByBookingId(Long bookingId) {

	    String sql = "SELECT * FROM ticket WHERE booking_id=?";

	    return jdbcTemplate.query(sql, new Object[]{bookingId}, (rs,rowNum)->{

	        Ticket ticket = new Ticket();

	        ticket.setPnrNo(rs.getLong("pnr_no"));
	        ticket.setPassengerName(rs.getString("passenger_name"));
	        ticket.setGender(rs.getString("gender"));
	        ticket.setAge(rs.getInt("age"));
	        ticket.setSeatNo(rs.getString("seat_no"));
	        ticket.setJourneyDate(rs.getDate("journey_date"));
	        ticket.setBookingId(rs.getLong("booking_id"));
	        ticket.setStatus(rs.getString("status"));

	        return ticket;
	    });
	}
	@Override
	public int cancelTicketByBookingId(Long bookingId) {
		String sql = "UPDATE ticket SET status='CANCELLED' WHERE booking_id=?";

	    return jdbcTemplate.update(sql, bookingId);
		
	}
	@Override
	public int cancelTicket(Long pnrNo) {
		String sql = "UPDATE ticket SET status='CANCELLED' WHERE pnr_no=?";

	    return jdbcTemplate.update(sql, pnrNo);
		
	}

}
