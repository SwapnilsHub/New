package com.foodorder.servlet;

import com.foodorder.dao.EmployeeDao;
import com.foodorder.model.Employee;
import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.JsonSerializer;
import com.google.gson.JsonPrimitive;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class EmployeeServlet extends HttpServlet {
    private EmployeeDao employeeDao = new EmployeeDao();
    private Gson gson;
    
    public EmployeeServlet() {
        // Configure Gson with custom date adapter
        gson = new GsonBuilder()
            .registerTypeAdapter(LocalDate.class, (JsonSerializer<LocalDate>) (src, typeOfSrc, context) -> 
                new JsonPrimitive(src.format(DateTimeFormatter.ISO_LOCAL_DATE)))
            .create();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");
        PrintWriter out = resp.getWriter();

        try {
            if ("list".equals(action)) {
                List<Employee> employees = employeeDao.findAll();
                out.print(gson.toJson(employees));
            } else if ("search".equals(action)) {
                String searchType = req.getParameter("searchType");
                if ("id".equals(searchType)) {
                    int id = Integer.parseInt(req.getParameter("id"));
                    Employee emp = employeeDao.findById(id);
                    out.print(gson.toJson(emp));
                } else if ("name".equals(searchType)) {
                    String name = req.getParameter("name");
                    List<Employee> employees = employeeDao.findByName(name);
                    out.print(gson.toJson(employees));
                }
            } else {
                sendError(out, "Invalid action");
            }
        } catch (SQLException e) {
            sendError(out, e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");
        PrintWriter out = resp.getWriter();

        try {
            String action = req.getParameter("action");
            
            // Debug logging
            System.out.println("POST action parameter: " + action);
            
            if (action == null || action.isEmpty()) {
                sendError(out, "Action parameter is missing");
                return;
            }
            
            if ("add".equals(action)) {
                Employee emp = new Employee();
                emp.setName(req.getParameter("name"));
                emp.setPhone(req.getParameter("phone"));
                emp.setAddress(req.getParameter("address"));
                emp.setDepartment(req.getParameter("department"));
                
                String dobStr = req.getParameter("dob");
                String joinDateStr = req.getParameter("joiningDate");
                emp.setDob(dobStr != null && !dobStr.isEmpty() ? LocalDate.parse(dobStr) : null);
                emp.setJoiningDate(joinDateStr != null && !joinDateStr.isEmpty() ? LocalDate.parse(joinDateStr) : null);
                
                Employee saved = employeeDao.add(emp);
                sendSuccess(out, "Employee added successfully", saved);
            } else if ("delete".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                boolean deleted = employeeDao.deleteById(id);
                if (deleted) {
                    sendSuccess(out, "Employee deleted successfully", null);
                } else {
                    sendError(out, "Employee not found");
                }
            } else {
                sendError(out, "Invalid action: " + action);
            }
        } catch (SQLException e) {
            sendError(out, "Database error: " + e.getMessage());
        } catch (Exception e) {
            sendError(out, "Error: " + e.getMessage());
            e.printStackTrace();
        }
    }

    private void sendSuccess(PrintWriter out, String message, Object data) {
        Map<String, Object> response = new HashMap<>();
        response.put("success", true);
        response.put("message", message);
        response.put("data", data);
        out.print(gson.toJson(response));
    }

    private void sendError(PrintWriter out, String message) {
        Map<String, Object> response = new HashMap<>();
        response.put("success", false);
        response.put("message", message);
        out.print(gson.toJson(response));
    }
}
