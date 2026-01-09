package com.webmvc.employee.repository;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.mongodb.core.MongoTemplate;
import org.springframework.data.mongodb.core.query.Criteria;
import org.springframework.data.mongodb.core.query.Query;
import org.springframework.stereotype.Repository;

import com.webmvc.employee.entity.Employee;

@Repository
public class EmployeeRepository {

	@Autowired
	private MongoTemplate mongoTemplate;
	
	public List<Employee>getAllEmployee(){
		
		List<Employee> employees = mongoTemplate.findAll(Employee.class);
		return employees;
	}
	
	public Employee addEmployee(Employee employee) {
		
		return mongoTemplate.save(employee);
		
	}
	
	public Employee findEmployeeByEmail(String email) {

	    Query query = new Query();
	    query.addCriteria(Criteria.where("email").is(email));

	    return mongoTemplate.findOne(query, Employee.class);
	}
	public void deleteEmployee(Employee employee) {
	
		mongoTemplate.remove(employee);
	}
}
