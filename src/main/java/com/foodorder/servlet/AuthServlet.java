package com.foodorder.servlet;

import com.google.gson.Gson;
import com.foodorder.util.Database;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.Map;

public class AuthServlet extends HttpServlet {
    private Gson gson = new Gson();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");
        PrintWriter out = resp.getWriter();

        String action = req.getParameter("action");

        try {
            if ("login".equals(action)) {
                handleLogin(req, resp, out);
            } else if ("signup".equals(action)) {
                handleSignup(req, resp, out);
            } else if ("logout".equals(action)) {
                handleLogout(req, resp, out);
            } else {
                sendError(out, "Invalid action");
            }
        } catch (Exception e) {
            sendError(out, "Error: " + e.getMessage());
        }
    }

    private void handleLogin(HttpServletRequest req, HttpServletResponse resp, PrintWriter out) {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if (email == null || password == null || email.isEmpty() || password.isEmpty()) {
            sendError(out, "Email and password are required");
            return;
        }
        try (java.sql.Connection c = Database.getConnection();
             java.sql.PreparedStatement ps = c.prepareStatement("SELECT name, password_hash FROM users WHERE email=?")) {
            ps.setString(1, email);
            try (java.sql.ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String hash = rs.getString("password_hash");
                    if (hash.equalsIgnoreCase(hashPassword(password))) {
                        HttpSession session = req.getSession();
                        session.setAttribute("userEmail", email);
                        session.setAttribute("userName", rs.getString("name"));
                        session.setAttribute("isLoggedIn", true);
                        sendSuccess(out, "Login successful! Welcome back.", null);
                        return;
                    }
                }
            }
            sendError(out, "Invalid email or password");
        } catch (java.sql.SQLException e) {
            sendError(out, "Database error: " + e.getMessage());
        }
    }

    private void handleSignup(HttpServletRequest req, HttpServletResponse resp, PrintWriter out) {
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if (name == null || email == null || password == null || 
            name.isEmpty() || email.isEmpty() || password.isEmpty()) {
            sendError(out, "All fields are required");
            return;
        }

        try (java.sql.Connection c = Database.getConnection()) {
            try (java.sql.PreparedStatement ps1 = c.prepareStatement("SELECT id FROM users WHERE email=?")) {
                ps1.setString(1, email);
                try (java.sql.ResultSet rs = ps1.executeQuery()) {
                    if (rs.next()) {
                        sendError(out, "Email already registered");
                        return;
                    }
                }
            }
            try (java.sql.PreparedStatement ps2 = c.prepareStatement("INSERT INTO users(name, email, password_hash) VALUES (?,?,?)")) {
                ps2.setString(1, name);
                ps2.setString(2, email);
                ps2.setString(3, hashPassword(password));
                ps2.executeUpdate();
            }
            HttpSession session = req.getSession();
            session.setAttribute("userEmail", email);
            session.setAttribute("userName", name);
            session.setAttribute("isLoggedIn", true);
            sendSuccess(out, "Account created successfully! Welcome to FoodExpress.", null);
        } catch (java.sql.SQLException e) {
            sendError(out, "Database error: " + e.getMessage());
        }
    }

    private void handleLogout(HttpServletRequest req, HttpServletResponse resp, PrintWriter out) {
        HttpSession session = req.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        sendSuccess(out, "Logged out successfully", null);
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

    private String hashPassword(String pwd) {
        try {
            java.security.MessageDigest md = java.security.MessageDigest.getInstance("SHA-256");
            byte[] digest = md.digest(pwd.getBytes(java.nio.charset.StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder();
            for (byte b : digest) sb.append(String.format("%02x", b));
            return sb.toString();
        } catch (Exception e) {
            return pwd;
        }
    }
}
