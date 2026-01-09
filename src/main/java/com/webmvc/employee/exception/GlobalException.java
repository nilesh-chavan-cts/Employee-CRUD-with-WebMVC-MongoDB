package com.webmvc.employee.exception;

import java.net.BindException;

import org.springframework.ui.Model;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.servlet.NoHandlerFoundException;


@ControllerAdvice
public class GlobalException {

	@ExceptionHandler(NoHandlerFoundException.class)
	public String handleException(NoHandlerFoundException e, Model model) {

	    model.addAttribute("errorCode", 404);
	    model.addAttribute("errorMessage", e.getMessage());
	    model.addAttribute("timestamp", java.time.LocalDateTime.now());

	    return "error";
	}

	@ExceptionHandler(MethodArgumentNotValidException.class)
	public String exceptionHandling(MethodArgumentNotValidException e,Model model) {
		
		model.addAttribute("errorCode",400);
		model.addAttribute("errorMessage",e.getMessage());
		model.addAttribute("timestamp",java.time.LocalDate.now());
		return "error";
	}
	
	@ExceptionHandler(BindException.class)
	public String exceptionHandling(BindException e,Model model) {
		
		model.addAttribute("errorCode",405);
		model.addAttribute("errorMessage",e.getMessage());
		model.addAttribute("timestamp", java.time.LocalDate.now());
		return "error";
	}
	
	@ExceptionHandler(Exception.class)
	public String exceptionHander(Exception e , Model model) {
		
		model.addAttribute("errorCode",001);
		model.addAttribute("errorMessage","Oops ! Server is Busy :( ");
		model.addAttribute("timestamp", java.time.LocalDate.now());
		return "error";
	}
}

