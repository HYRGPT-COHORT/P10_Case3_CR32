package com.deloitte.exception;

import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

import com.deloitte.dto.SearchFlightDto;
import com.deloitte.model.User;

@ControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(EmailNotExistsException.class)
    public String handleEmailException(EmailNotExistsException ex, Model model) {

        model.addAttribute("error", ex.getMessage());
        model.addAttribute("user",new User());

        return "login";
    }
    
    @ExceptionHandler(RuntimeException.class)
    public String handleRuntimeException(RuntimeException ex, Model model) {
    	model.addAttribute("error", ex.getMessage());
        model.addAttribute("user",new User());
        return "signup";
    	
    }



}
