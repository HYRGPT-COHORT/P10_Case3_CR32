package com.deloitte.controller;

import java.util.List;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.deloitte.model.Booking;
import com.deloitte.model.Flight;
import com.deloitte.model.Ticket;
import com.deloitte.service.BookingService;
import com.deloitte.service.FlightService;
import com.deloitte.service.TicketService;

@Controller
public class TicketController {
	private static final Logger logger= LoggerFactory.getLogger(TicketController.class);
	  @Autowired
	    private TicketService ticketService;
	  @Autowired
	  private FlightService flightService;
	  @Autowired
	  private BookingService bookingService;
	  
	  @GetMapping("/cancelTicket")
	  public String cancelTicket(@RequestParam Long pnrNo,
	                             @RequestParam Long bookingId) {

	      ticketService.cancelTicket(pnrNo);

	      Booking booking = bookingService.getBookingById(bookingId);

	      Flight flight = flightService.getFlightById(booking.getFlightId());

	      int updatedCapacity = flight.getCapacity() + booking.getSeats();

	      flightService.updateCapacity(flight.getFlightId(), updatedCapacity);

	      logger.info("Ticket cancelled and seats restored");

	      return "redirect:/viewTickets?bookingId=" + bookingId;
	  }

	  @PostMapping("/savePassenger")
	  public String savePassenger(@Valid @ModelAttribute("ticket")Ticket ticket,BindingResult result,
	                              HttpSession session,Model model) {
		  if(result.hasErrors()){

			    model.addAttribute("bookingId", session.getAttribute("bookingId"));
			    model.addAttribute("currentPassenger", session.getAttribute("currentPassenger"));

			    Integer total = (Integer) session.getAttribute("totalPassengers");
			    Integer current = (Integer) session.getAttribute("currentPassenger");

			    model.addAttribute("remainingPassengers", total - current);

			    return "users/addPassenger";
			}

	      Long bookingId = (Long) session.getAttribute("bookingId");

	      Integer currentPassenger = (Integer) session.getAttribute("currentPassenger");
	      Integer totalPassengers = (Integer) session.getAttribute("totalPassengers");

	      ticket.setBookingId(bookingId);
	      ticket.setStatus("CONFIRMED");

	      // Set seat number automatically
	      ticket.setSeatNo("A" + currentPassenger);

	      // Set journey date (today or booking journey date)
	      ticket.setJourneyDate(new java.util.Date());

	      ticketService.saveTicket(ticket);

	      logger.info("Passenger ticket saved for bookingIds: {}",bookingId);
	      currentPassenger++;

	      if(currentPassenger <= totalPassengers){

	          session.setAttribute("currentPassenger", currentPassenger);

	          return "redirect:/addPassenger";
	      }
	      logger.info("All passenger added for bookingId: {}",bookingId);

	      return "users/bookingConfirmation";
	  }
	  @GetMapping("/viewTickets")
	  public String viewTickets(@RequestParam Long bookingId, Model model) {

	      List<Ticket> tickets = ticketService.getTicketsByBookingId(bookingId);

	      model.addAttribute("tickets", tickets);

	      return "users/viewTickets";
	  }
}
