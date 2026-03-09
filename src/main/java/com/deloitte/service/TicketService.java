package com.deloitte.service;

import java.util.List;

import com.deloitte.model.Ticket;

public interface TicketService {
  int saveTicket(Ticket ticket);
  List<Ticket> getTicketsByBookingId(Long bookingId);
  int cancelTicket(Long pnrNo);
}
