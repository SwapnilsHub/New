package com.foodorder.dao;

import com.foodorder.model.Employee;
import com.foodorder.util.Database;

import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class EmployeeDao {
    public Employee add(Employee e) throws SQLException {
        String sql = "INSERT INTO employees(name, phone, address, department, dob, joining_date) VALUES (?,?,?,?,?,?)";
        try (Connection c = Database.getConnection();
             PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, e.getName());
            ps.setString(2, e.getPhone());
            ps.setString(3, e.getAddress());
            ps.setString(4, e.getDepartment());
            ps.setDate(5, e.getDob() != null ? Date.valueOf(e.getDob()) : null);
            ps.setDate(6, e.getJoiningDate() != null ? Date.valueOf(e.getJoiningDate()) : null);
            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) e.setId(rs.getInt(1));
            }
        }
        return e;
    }

    public boolean deleteById(int id) throws SQLException {
        try (Connection c = Database.getConnection();
             PreparedStatement ps = c.prepareStatement("DELETE FROM employees WHERE id=?")) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    public Employee findById(int id) throws SQLException {
        try (Connection c = Database.getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM employees WHERE id=?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return map(rs);
            }
        }
        return null;
    }

    public List<Employee> findByName(String name) throws SQLException {
        List<Employee> list = new ArrayList<>();
        try (Connection c = Database.getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM employees WHERE name LIKE ?")) {
            ps.setString(1, "%" + name + "%");
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(map(rs));
            }
        }
        return list;
    }

    public List<Employee> findAll() throws SQLException {
        List<Employee> list = new ArrayList<>();
        try (Connection c = Database.getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM employees ORDER BY id")) {
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(map(rs));
            }
        }
        return list;
    }

    private Employee map(ResultSet rs) throws SQLException {
        Employee e = new Employee();
        e.setId(rs.getInt("id"));
        e.setName(rs.getString("name"));
        e.setPhone(rs.getString("phone"));
        e.setAddress(rs.getString("address"));
        e.setDepartment(rs.getString("department"));
        Date d1 = rs.getDate("dob");
        Date d2 = rs.getDate("joining_date");
        e.setDob(d1 != null ? d1.toLocalDate() : null);
        e.setJoiningDate(d2 != null ? d2.toLocalDate() : null);
        return e;
    }
}
