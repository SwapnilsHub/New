package com.foodorder.app;

import com.foodorder.dao.EmployeeDao;
import com.foodorder.dao.FoodItemDao;
import com.foodorder.dao.OrderDao;
import com.foodorder.model.Employee;
import com.foodorder.model.FoodItem;
import com.foodorder.model.Order;
import com.foodorder.model.OrderItem;
import com.foodorder.util.Database;

import java.math.BigDecimal;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.*;

public class Main {
    private static final Scanner scanner = new Scanner(System.in);
    private static final EmployeeDao employeeDao = new EmployeeDao();
    private static final FoodItemDao foodItemDao = new FoodItemDao();
    private static final OrderDao orderDao = new OrderDao();

    public static void main(String[] args) {
        System.out.println("Food Order Management System (Console, JDBC + MySQL)\n");
        Database.init();
        while (true) {
            printMenu();
            String choice = prompt("Select option:");
            try {
                switch (choice) {
                    case "1":
                        orderFood();
                        break;
                    case "2":
                        addEmployee();
                        break;
                    case "3":
                        viewLastOrders();
                        break;
                    case "4":
                        viewAllEmployees();
                        break;
                    case "5":
                        searchEmployee();
                        break;
                    case "6":
                        removeEmployee();
                        break;
                    case "0":
                        System.out.println("Goodbye!");
                        return;
                    default:
                        System.out.println("Invalid option\n");
                }
            } catch (Exception ex) {
                System.out.println("[ERROR] " + ex.getMessage());
            }
        }
    }

    private static void printMenu() {
        System.out.println("1. Order Food");
        System.out.println("2. Add Employee Records");
        System.out.println("3. View last orders");
        System.out.println("4. View all employee records");
        System.out.println("5. Search employee by ID or Name");
        System.out.println("6. Remove Employee records");
        System.out.println("0. Exit\n");
    }

    private static void orderFood() throws SQLException {
        List<FoodItem> items = foodItemDao.listAll();
        if (items.isEmpty()) {
            System.out.println("No food items available.");
            return;
        }
        System.out.println("Available Food Items:");
        for (FoodItem f : items) {
            System.out.println(f);
        }
        Order order = new Order();
        order.setCustomerName(prompt("Customer Name:"));
        order.setPhone(prompt("Phone:"));
        order.setAddress(prompt("Address:"));
        System.out.println("Enter item IDs and quantities. Type 'done' to finish.");
        while (true) {
            String idStr = prompt("Item ID (or 'done'):");
            if (idStr.equalsIgnoreCase("done")) break;
            int id = parseInt(idStr, -1);
            FoodItem f = foodItemDao.findById(id);
            if (f == null) {
                System.out.println("Invalid item ID");
                continue;
            }
            int qty = parseInt(prompt("Quantity:"), 1);
            OrderItem oi = new OrderItem();
            oi.setFoodItemId(f.getId());
            oi.setFoodName(f.getName());
            oi.setUnitPrice(f.getPrice());
            oi.setQuantity(qty);
            order.getItems().add(oi);
        }
        if (order.getItems().isEmpty()) {
            System.out.println("No items selected.");
            return;
        }
        Order created = orderDao.create(order);
        System.out.println("Order placed successfully: " + created);
        for (OrderItem oi : created.getItems()) {
            System.out.println("  - " + oi);
        }
        System.out.println("Total: Rs." + created.total());
    }

    private static void addEmployee() throws SQLException {
        Employee e = new Employee();
        e.setName(prompt("Name:"));
        e.setPhone(prompt("Phone:"));
        e.setAddress(prompt("Address:"));
        e.setDepartment(prompt("Department:"));
        e.setDob(parseDate(prompt("Date of Birth (YYYY-MM-DD):")));
        e.setJoiningDate(parseDate(prompt("Joining Date (YYYY-MM-DD):")));
        employeeDao.add(e);
        System.out.println("Employee added: " + e);
    }

    private static void viewLastOrders() throws SQLException {
        int limit = parseInt(prompt("How many recent orders to view? (default 10):"), 10);
        for (Order o : orderDao.listRecent(limit)) {
            System.out.println(o);
            for (OrderItem i : o.getItems()) {
                System.out.println("  - " + i);
            }
        }
    }

    private static void viewAllEmployees() throws SQLException {
        for (Employee e : employeeDao.findAll()) {
            System.out.println(e);
        }
    }

    private static void searchEmployee() throws SQLException {
        String mode = prompt("Search by (1) ID or (2) Name:");
        if ("1".equals(mode)) {
            int id = parseInt(prompt("Employee ID:"), -1);
            Employee e = employeeDao.findById(id);
            if (e == null) System.out.println("Not found"); else System.out.println(e);
        } else if ("2".equals(mode)) {
            String name = prompt("Name contains:");
            List<Employee> list = employeeDao.findByName(name);
            if (list.isEmpty()) System.out.println("No matches");
            for (Employee e : list) System.out.println(e);
        } else {
            System.out.println("Invalid option");
        }
    }

    private static void removeEmployee() throws SQLException {
        int id = parseInt(prompt("Employee ID to remove:"), -1);
        boolean ok = employeeDao.deleteById(id);
        System.out.println(ok ? "Removed." : "Not found.");
    }

    private static String prompt(String label) {
        System.out.print(label + " ");
        return scanner.nextLine().trim();
    }

    private static int parseInt(String s, int def) {
        try { return Integer.parseInt(s); } catch (Exception e) { return def; }
    }

    private static LocalDate parseDate(String s) {
        try { return (s == null || s.isEmpty()) ? null : LocalDate.parse(s); } catch (Exception e) { return null; }
    }
}
