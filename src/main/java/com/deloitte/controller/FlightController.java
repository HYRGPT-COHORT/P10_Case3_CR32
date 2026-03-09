package com.deloitte.controller;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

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

import com.deloitte.dto.SearchFlightDto;
import com.deloitte.model.Flight;
import com.deloitte.service.FlightService;

@Controller
public class FlightController {

	private static final Logger logger = LoggerFactory.getLogger(FlightController.class);

	@Autowired
	private FlightService flightService;

	@GetMapping("/addFlight")
	public String showAddFlightPage(Model model) {
		logger.info("Opening Add Flight page");
		model.addAttribute("flight", new Flight());
		return "admin/addFlight";
	}

	@PostMapping("/saveFlight")
	public String addFlight(@Valid @ModelAttribute("flight") Flight flight, BindingResult result, Model model) {
		if (result.hasErrors()) {
			return "admin/addFlight";
		}

		// Check unique flight number
		if (flightService.flightNumberExists(flight.getFlightNumber())) {

			model.addAttribute("flightError", "Flight number already exists");

			return "admin/addFlight";
		}
		flightService.addFlight(flight);
		logger.info("flight added successfully:{}", flight.getFlightNumber());
		return "redirect:/viewFlights";
	}

	@GetMapping("/viewFlights")
	public String viewFlights(Model model) {

		List<Map<String, Object>> flights = flightService.getFlightJourneyStatus();

		List<Map<String, Object>> upcomingFlights = new ArrayList<>();
		List<Map<String, Object>> completedFlights = new ArrayList<>();

		for (Map<String, Object> flight : flights) {

			Integer days = ((Number) flight.get("daysUntilJourney")).intValue();

			if (days >= 0) {
				upcomingFlights.add(flight);
			} else {
				completedFlights.add(flight);
			}
		}

		model.addAttribute("upcomingFlights", upcomingFlights);
		model.addAttribute("completedFlights", completedFlights);

		return "admin/viewFlight";
	}

	@GetMapping("/searchFlights")
	public String searchFlights(@RequestParam String source, @RequestParam String destination, Model model) {

		logger.info("Searching flights from {} to {}", source, destination);
		List<Flight> flights = flightService.searchFlights(source, destination);
		model.addAttribute("flights", flights);

		return "users/searchFlights";
	}

	@PostMapping("/searchFlights")
	public String searchFlights(@Valid @ModelAttribute("searchFlight") SearchFlightDto searchFlight,
			BindingResult result, Model model) {

		if (result.hasErrors()) {
			return "home";
		}

		List<Flight> flights = flightService.searchFlights(searchFlight.getSource(), searchFlight.getDestination());

		model.addAttribute("flights", flights);

		return "users/searchFlights";
	}
}
