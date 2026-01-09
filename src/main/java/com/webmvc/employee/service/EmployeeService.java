package com.webmvc.employee.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.webmvc.employee.entity.Employee;
import com.webmvc.employee.repository.EmployeeRepository;

@Service 
public class EmployeeService {

	private EmployeeRepository employeeRepository;
	@Autowired
	public EmployeeService(EmployeeRepository employeeRepository) {
		super();
		this.employeeRepository = employeeRepository;
	}
	
	public List<Employee>getAllEmployee(){
		
		return employeeRepository.getAllEmployee();
	}
	
	public Employee addEmployee(Employee employee) {
		
		return employeeRepository.addEmployee(employee);
	}
	
	public Employee getEmployeeByEmail(String email) {
		
		return employeeRepository.findEmployeeByEmail(email);
	}
	public Employee updateEmployee(String email,Employee employee) {
		
		 Employee emp = employeeRepository.findEmployeeByEmail(email);
		 emp.setFirstName(employee.getFirstName());
		 emp.setLastName(employee.getLastName());
		 emp.setAddress(employee.getAddress());
		 emp.setDataOfBirth(employee.getDataOfBirth());
		 emp.setEmail(employee.getEmail());
		 emp.setDept(employee.getDept());
		 emp.setSalary(employee.getSalary());
		 emp.setRole(employee.getRole());
		 emp.setGender(employee.getGender());
		 
		return employeeRepository.addEmployee(employee);
	}
}
