package com.deloitte.serviceImpl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.deloitte.dao.TicketDao;
import com.deloitte.model.Ticket;
import com.deloitte.service.TicketService;
@Service
public class TicketServiceImpl implements TicketService {

	@Autowired
	private TicketDao ticketDao;
	@Override
	public int saveTicket(Ticket ticket) {
		return ticketDao.saveTicket(ticket);
	}
	@Override
	public List<Ticket> getTicketsByBookingId(Long bookingId) {
		// TODO Auto-generated method stub
		return ticketDao.getTicketsByBookingId(bookingId);
	}
	@Override
	public int cancelTicket(Long pnrNo) {
		return ticketDao.cancelTicket(pnrNo);
	}
	

}
