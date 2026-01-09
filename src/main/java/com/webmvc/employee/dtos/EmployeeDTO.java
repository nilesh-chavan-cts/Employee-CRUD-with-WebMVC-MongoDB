package com.webmvc.employee.dtos;

import java.time.LocalDate;

import javax.validation.constraints.Email;
import javax.validation.constraints.Min;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;

import org.springframework.format.annotation.DateTimeFormat;

public class EmployeeDTO {

	 @NotBlank(message = "First name can't be blank")
	    private String firstName;

	    @NotBlank(message = "Last name can't be blank")
	    private String lastName;

	    @NotBlank(message = "Email can't be blank")
	    @Email(message = "Invalid email format")
	    private String email;

	    @NotBlank(message = "Department can't be blank")
	    private String dept;

	    @NotBlank(message = "Address can't be blank")
	    private String address;

	    @NotNull(message = "Salary is required")
	    @Min(value = 15000, message = "Salary must be at least 15000")
	    private Double salary;   // 🔴 FIXED

	    @NotBlank(message = "Role can't be blank")
	    private String role;

	    @NotBlank(message = "Gender can't be blank")
	    private String gender;

	    @NotNull(message = "Date of birth is required")
	    @DateTimeFormat(pattern = "yyyy-MM-dd")
	    private LocalDate dataOfBirth;
	    
	    
		public String getFirstName() {
			return firstName;
		}

		public void setFirstName(String firstName) {
			this.firstName = firstName;
		}

		public String getLastName() {
			return lastName;
		}

		public void setLastName(String lastName) {
			this.lastName = lastName;
		}

		public String getEmail() {
			return email;
		}

		public void setEmail(String email) {
			this.email = email;
		}

		public String getDept() {
			return dept;
		}

		public void setDept(String dept) {
			this.dept = dept;
		}

		public String getAddress() {
			return address;
		}

		public void setAddress(String address) {
			this.address = address;
		}

		public Double getSalary() {
			return salary;
		}

		public void setSalary(Double salary) {
			this.salary = salary;
		}

		public String getRole() {
			return role;
		}

		public void setRole(String role) {
			this.role = role;
		}

		public String getGender() {
			return gender;
		}

		public void setGender(String gender) {
			this.gender = gender;
		}

		public LocalDate getDataOfBirth() {
			return dataOfBirth;
		}

		public void setDataOfBirth(LocalDate dataOfBirth) {
			this.dataOfBirth = dataOfBirth;
		}

		@Override
		public String toString() {
			return "EmployeeDTO [firstName=" + firstName + ", lastName=" + lastName + ", email=" + email + ", dept="
					+ dept + ", address=" + address + ", salary=" + salary + ", role=" + role + ", gender=" + gender
					+ ", dataOfBirth=" + dataOfBirth + "]";
		}

		
	

}
