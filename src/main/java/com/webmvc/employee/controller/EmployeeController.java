package com.webmvc.employee.controller;

import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.webmvc.employee.dtos.EmployeeDTO;
import com.webmvc.employee.entity.Employee;
import com.webmvc.employee.service.EmployeeService;

@Controller
public class EmployeeController {

    private final EmployeeService employeeService;
    private static String email;
    @Autowired
    public EmployeeController(EmployeeService employeeService) {
        this.employeeService = employeeService;
    }

    @GetMapping("/register-employee")
    public String getRegisterPage(Model model) {
    	
        model.addAttribute("employeeData", new EmployeeDTO());
        return "register_employee";
    }

    @PostMapping("/employee-save")
    public String submitRegisterPage(@Valid @ModelAttribute("employeeData") EmployeeDTO employee,BindingResult result,Model model) {

    	if( result.hasErrors()) {
    		return "register_employee";
    	}
    	employeeService.addEmployee(employee);
    	model.addAttribute("employeeList", employeeService.getAllEmployee());
    	
    	
        return "employeeDashBoard";
    }
    
    @GetMapping("/dashboard")
    public String getIndex(Model model) {
    	
    	model.addAttribute("employeeList", employeeService.getAllEmployee());
    	return "employeeDashBoard";
    }
    
    @GetMapping("/employee/load")
    public String updateEmployeePage(@RequestParam("email") String email,Model model) {
    	
    	this.email = email;
        Employee employee = employeeService.getEmployeeByEmail(email);
        model.addAttribute("employeeData", employee);
        return "updateEmployee";
    }
    @PostMapping("/employee/update")
    public String updateEmployee(@ModelAttribute("employeeData") Employee emp,Model model) {
    	
    	employeeService.updateEmployee(this.email, emp);
    	model.addAttribute("employeeList", employeeService.getAllEmployee());
    	return "employeeDashBoard";
    }
    
    @PostMapping("/employee/delete/{email}")
    public String deleteEmployee(@PathVariable String email) {
    	System.out.println("Email"+email);
        employeeService.deleteEmployee(email);
        return "redirect:/dashboard";
    }


}
