package com.deloitte.controller;

import java.util.Date;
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

@Controller
public class BookingController {

	private static final Logger logger= LoggerFactory.getLogger(BookingController.class);
    @Autowired
    private BookingService bookingService;

    @Autowired
    private FlightService flightService;

    @GetMapping("/bookFlight")
    public String showBookingForm(@RequestParam Long flightId,
                                  Model model,
                                  HttpSession session) {

        Long userId = (Long) session.getAttribute("userId");
        

        // If user not logged in
        if (userId == null) {

            session.setAttribute("pendingFlightId", flightId);

            return "redirect:/login";
        }

        Flight flight = flightService.getFlightById(flightId);

        model.addAttribute("flight", flight);
        model.addAttribute("booking", new Booking());

        return "users/bookingForm";
    }

    // Save booking
    @PostMapping("/saveBooking")
    public String saveBooking(@Valid @ModelAttribute("booking") Booking booking,BindingResult result, HttpSession session, Model model) {

    	
    	//Handle validation errors
        if (result.hasErrors()) {

            Flight flight = flightService.getFlightById(booking.getFlightId());
            model.addAttribute("flight", flight);

            return "users/bookingForm";
        }

        //Check seat availability
        Flight flight = flightService.getFlightById(booking.getFlightId());

        if (flight.getCapacity() < booking.getSeats()) {

            model.addAttribute("seatError",
                    "Only " + flight.getCapacity() + " seats available.");

            model.addAttribute("flight", flight);

            return "users/bookingForm";
        }
        Long userId = (Long) session.getAttribute("userId");

        booking.setUserId(userId);
        booking.setBookingDate(new Date());
        booking.setStatus("CONFIRMED");
        long bookingId = Long.valueOf(bookingService.createBooking(booking));
        logger.info("Booking created succesfully with id:{}",bookingId);
     // Reduce flight capacity after booking
        int remainingSeats = flight.getCapacity() - booking.getSeats();

        flightService.updateCapacity(flight.getFlightId(), remainingSeats);

     // store passenger info in session
     session.setAttribute("bookingId", bookingId);
     session.setAttribute("totalPassengers", booking.getSeats());
     session.setAttribute("currentPassenger", 1);

     return "redirect:/addPassenger";
    }

    // My bookings
    @GetMapping("/myBookings")
    public String viewBookings(HttpSession session, Model model) {

        Long userId = (Long) session.getAttribute("userId");

        List<Booking> bookings = bookingService.getBookingsByUser(userId);

        model.addAttribute("bookings", bookings);

        return "users/myBookings";
    }
    //passenger controller
    @GetMapping("/addPassenger")
    public String showPassengerForm(HttpSession session, Model model) {

        Long bookingId = (Long) session.getAttribute("bookingId");
        Integer currentPassenger = (Integer) session.getAttribute("currentPassenger");
        Integer totalPassengers = (Integer) session.getAttribute("totalPassengers");

        int remaining = totalPassengers - currentPassenger;

        model.addAttribute("bookingId", bookingId);
        model.addAttribute("currentPassenger", currentPassenger);
        model.addAttribute("remainingPassengers", remaining);
        model.addAttribute("ticket", new Ticket());

        return "users/addPassenger";
    }
    @GetMapping("/cancelBooking")
    public String cancelBooking(@RequestParam Long bookingId) {

        Booking booking = bookingService.getBookingById(bookingId);

        Flight flight = flightService.getFlightById(booking.getFlightId());

        // restore seats
        int updatedCapacity = flight.getCapacity() + booking.getSeats();

        flightService.updateCapacity(flight.getFlightId(), updatedCapacity);

        bookingService.cancelBooking(bookingId);

        logger.info("Booking cancelled and seats restored for bookingId: {}", bookingId);

        return "redirect:/myBookings";
    }

    @GetMapping("/editBooking")
    public String showEditBooking(@RequestParam Long bookingId, Model model) {

        Booking booking = bookingService.getBookingById(bookingId);

        model.addAttribute("booking", booking);

        return "users/editBooking";
    }

    @PostMapping("/updateBooking")
    public String updateBooking(@ModelAttribute Booking booking) {

        bookingService.updateBooking(booking);

        return "redirect:/myBookings";
    }
} 
