package com.webmvc.employee.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.webmvc.employee.dtos.EmployeeDTO;
import com.webmvc.employee.entity.Employee;
import com.webmvc.employee.repository.EmployeeRepository;

@Service 
public class EmployeeService {

	@Autowired
	private EmployeeRepository employeeRepository;
	

	
	public List<Employee>getAllEmployee(){
		
		return employeeRepository.getAllEmployee();
	}
	
	public Employee addEmployee(EmployeeDTO dto) {
		
		Employee emp = new Employee();
		emp.setAddress(dto.getAddress());
		emp.setDataOfBirth(dto.getDataOfBirth());
		emp.setDept(dto.getDept());
		emp.setEmail(dto.getEmail());
		emp.setFirstName(dto.getFirstName());
		emp.setGender(dto.getGender());
		emp.setGender(dto.getGender());
		emp.setLastName(dto.getLastName());
		emp.setRole(dto.getRole());
		emp.setSalary(dto.getSalary());
		return employeeRepository.addEmployee(emp);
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
	
	public void deleteEmployee(String email) {
		
		Employee employee= employeeRepository.findEmployeeByEmail(email);
		System.out.println("----------------------------------------------------------------------------------------------");
		employeeRepository.deleteEmployee(employee);
	}
}
