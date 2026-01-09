package com.webmvc.employee.aop;

import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.annotation.After;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Before;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;

import com.webmvc.employee.config.LoggerConfig;

@Aspect
@Component

public class appLogger {

	
	Logger log = LoggerFactory.getLogger(LoggerConfig.class);
	@Before("execution(* com.webmvc.employee..*(..))")
	public void beforeMessage(JoinPoint joinPoint) {
		log.info("Application : Before method going to start"+joinPoint.getClass().getName());
	}
	
	@After("execution(* com.webmvc.employee..*(..))")
	public void afterMessage(JoinPoint joinPoint) {
		log.info("Application : after method going to execute"+joinPoint.getClass().getName());
	}
}
