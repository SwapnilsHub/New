package com.foodorder.servlet;

import com.foodorder.dao.FoodItemDao;
import com.foodorder.dao.OrderDao;
import com.foodorder.model.FoodItem;
import com.foodorder.model.Order;
import com.foodorder.model.OrderItem;
import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.JsonArray;
import com.google.gson.JsonObject;
import com.google.gson.JsonSerializer;
import com.google.gson.JsonElement;
import com.google.gson.JsonPrimitive;
import com.google.gson.JsonSerializationContext;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.PrintWriter;
import java.lang.reflect.Type;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class OrderServlet extends HttpServlet {
    private OrderDao orderDao = new OrderDao();
    private FoodItemDao foodItemDao = new FoodItemDao();
    private Gson gson;
    
    public OrderServlet() {
        // Configure Gson with custom date/time adapters
        gson = new GsonBuilder()
            .registerTypeAdapter(LocalDateTime.class, (JsonSerializer<LocalDateTime>) (src, typeOfSrc, context) -> 
                new JsonPrimitive(src.format(DateTimeFormatter.ISO_LOCAL_DATE_TIME)))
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
            if ("recent".equals(action)) {
                int limit = 10;
                String limitStr = req.getParameter("limit");
                if (limitStr != null && !limitStr.isEmpty()) {
                    limit = Integer.parseInt(limitStr);
                }
                List<Order> orders = orderDao.listRecent(limit);
                out.print(gson.toJson(orders));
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
            // Read JSON body
            StringBuilder sb = new StringBuilder();
            BufferedReader reader = req.getReader();
            String line;
            while ((line = reader.readLine()) != null) {
                sb.append(line);
            }
            
            JsonObject json = gson.fromJson(sb.toString(), JsonObject.class);
            
            Order order = new Order();
            order.setCustomerName(json.get("customerName").getAsString());
            order.setPhone(json.get("phone").getAsString());
            order.setAddress(json.get("address").getAsString());
            
            JsonArray itemsArray = json.getAsJsonArray("items");
            for (int i = 0; i < itemsArray.size(); i++) {
                JsonObject itemJson = itemsArray.get(i).getAsJsonObject();
                int foodItemId = itemJson.get("foodItemId").getAsInt();
                int quantity = itemJson.get("quantity").getAsInt();
                
                FoodItem foodItem = foodItemDao.findById(foodItemId);
                if (foodItem != null) {
                    OrderItem orderItem = new OrderItem();
                    orderItem.setFoodItemId(foodItemId);
                    orderItem.setFoodName(foodItem.getName());
                    orderItem.setQuantity(quantity);
                    orderItem.setUnitPrice(foodItem.getPrice());
                    order.getItems().add(orderItem);
                }
            }
            
            Order savedOrder = orderDao.create(order);
            sendSuccess(out, "Order placed successfully", savedOrder);
            
        } catch (SQLException e) {
            sendError(out, e.getMessage());
        } catch (Exception e) {
            sendError(out, "Invalid request: " + e.getMessage());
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
