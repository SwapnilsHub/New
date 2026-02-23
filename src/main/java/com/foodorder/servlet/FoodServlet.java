package com.foodorder.servlet;

import com.foodorder.dao.FoodItemDao;
import com.foodorder.model.FoodItem;
import com.google.gson.Gson;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class FoodServlet extends HttpServlet {
    private FoodItemDao foodItemDao = new FoodItemDao();
    private Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");
        PrintWriter out = resp.getWriter();

        try {
            List<FoodItem> items = foodItemDao.listAll();
            out.print(gson.toJson(items));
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
            String name = req.getParameter("name");
            if (name == null || name.trim().isEmpty()) { sendError(out, "Name is required"); return; }

            FoodItem item = new FoodItem();
            item.setName(name.trim());
            item.setDescription(req.getParameter("description"));
            String priceStr = req.getParameter("price");
            if (priceStr != null && !priceStr.isEmpty()) {
                try {
                    item.setPrice(new java.math.BigDecimal(priceStr));
                } catch (NumberFormatException e) {
                    sendError(out, "Invalid price");
                    return;
                }
            }
            item.setCategory(req.getParameter("category"));
            item.setTag(req.getParameter("tag"));
            item.setImageUrl(req.getParameter("imageUrl"));

            FoodItem saved = foodItemDao.add(item);
            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("message", "Item added successfully");
            response.put("data", saved);
            out.print(gson.toJson(response));
        } catch (SQLException e) {
            Map<String, Object> response = new HashMap<>();
            response.put("success", false);
            response.put("message", e.getMessage());
            out.print(gson.toJson(response));
        }
    }

    private void sendError(PrintWriter out, String message) {
        Map<String, Object> response = new HashMap<>();
        response.put("success", false);
        response.put("message", message);
        out.print(gson.toJson(response));
    }
}
