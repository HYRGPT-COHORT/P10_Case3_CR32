package com.deloitte.controller;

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

import com.deloitte.model.User;
import com.deloitte.service.UserService;

@Controller
public class UserController {

	private static final Logger logger = LoggerFactory.getLogger(UserController.class);

	@Autowired
	private UserService userService;

	@GetMapping("/signup")
	public String showSignup(Model model) {
		logger.info("Opening signup page");
		model.addAttribute("user", new User());
		return "signup";
	}

	@PostMapping("/register")
	public String register(@Valid @ModelAttribute("user") User user, BindingResult result, Model model) {

		logger.info("User registration attempt for email:{}", user.getEmail());
		
		if (result.hasErrors()) {
			return "signup";
		}
			userService.register(user);
			logger.info("user registered sucessfully:{}", user.getEmail());
			model.addAttribute("msg", "Registration successful. Please login.");
			return "login";

		
	}

	@GetMapping("/login")
	public String showLogin(@RequestParam(required = false) Long flightId, HttpSession session, Model model) {

		logger.info("Opening login page");
		model.addAttribute("user", new User());

		if (flightId != null) {
			session.setAttribute("pendingFlightId", flightId);
		}

		return "login";
	}

	@PostMapping("/doLogin")
	public String login(@Valid @ModelAttribute("user") User formUser, BindingResult result, Model model,
			HttpSession session) {

		if (result.hasErrors()) {
			return "login";
		}

		User user = userService.login(formUser.getEmail(), formUser.getPassword());

		if (user != null) {
			logger.info("login successfull for userId:{}", user.getUserId());

			session.setAttribute("userId", user.getUserId());

			Long flightId = (Long) session.getAttribute("pendingFlightId");

			if (flightId != null) {

				session.removeAttribute("pendingFlightId");

				return "redirect:/bookFlight?flightId=" + flightId;
			}

			if ("Admin".equals(user.getRole())) {
				return "redirect:/admindashboard";
			}

			return "redirect:/userdashboard";
		}
		logger.warn("Invalid login attempt for email:{}", formUser.getEmail());

		model.addAttribute("error", "Invalid Credentials");
		return "login";
	}

	@GetMapping("/userdashboard")
	public String showUserDashboard() {
		logger.info("User Dashboard opened");
		return "users/userdashboard";
	}

	@GetMapping("/admindashboard")
	public String ShowAdminDashboard() {
		logger.info("Admin dashboard opened");
		return "admin/admindashboard";
	}

	@GetMapping("/logout")
	public String logout(HttpSession session) {
		logger.info("User logged out");
		session.invalidate(); // destroy session

		return "redirect:/login";
	}
}
