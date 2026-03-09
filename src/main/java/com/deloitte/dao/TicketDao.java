package com.deloitte.dao;

import java.util.List;

import com.deloitte.model.Ticket;

public interface TicketDao {
   int saveTicket(Ticket ticket);
   List<Ticket> getTicketsByBookingId(Long bookingId);
   int cancelTicketByBookingId(Long bookingId);
   int cancelTicket(Long pnrNo);
}
