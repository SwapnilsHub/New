package com.foodorder.model;

import java.time.LocalDate;

public class Employee {
    private Integer id;
    private String name;
    private String phone;
    private String address;
    private String department;
    private LocalDate dob;
    private LocalDate joiningDate;

    public Employee() {}

    public Employee(Integer id, String name, String phone, String address, String department, LocalDate dob, LocalDate joiningDate) {
        this.id = id;
        this.name = name;
        this.phone = phone;
        this.address = address;
        this.department = department;
        this.dob = dob;
        this.joiningDate = joiningDate;
    }

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
    public String getDepartment() { return department; }
    public void setDepartment(String department) { this.department = department; }
    public LocalDate getDob() { return dob; }
    public void setDob(LocalDate dob) { this.dob = dob; }
    public LocalDate getJoiningDate() { return joiningDate; }
    public void setJoiningDate(LocalDate joiningDate) { this.joiningDate = joiningDate; }

    @Override
    public String toString() {
        return String.format("#%d | %s | %s | %s | %s | DOB:%s | Join:%s",
                id, name, phone, address, department, dob, joiningDate);
    }
}
