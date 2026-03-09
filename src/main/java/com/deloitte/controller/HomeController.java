package com.deloitte.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.deloitte.dto.SearchFlightDto;
@Controller
public class HomeController {
	@GetMapping("/")
	public String home(Model model) {
		model.addAttribute("searchFlight", new SearchFlightDto());
		return "home";
	}
	@GetMapping("/home")
	public String homePage(Model model) {
		model.addAttribute("searchFlight", new SearchFlightDto());
		return "home";
	}
}
