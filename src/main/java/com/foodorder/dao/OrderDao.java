package com.foodorder.dao;

import com.foodorder.model.Order;
import com.foodorder.model.OrderItem;
import com.foodorder.util.Database;

import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class OrderDao {
    public Order create(Order order) throws SQLException {
        String sql = "INSERT INTO orders(customer_name, phone, address) VALUES (?,?,?)";
        try (Connection c = Database.getConnection();
             PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, order.getCustomerName());
            ps.setString(2, order.getPhone());
            ps.setString(3, order.getAddress());
            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) order.setId(rs.getInt(1));
            }
        }
        // insert items
        String itemSql = "INSERT INTO order_items(order_id, food_item_id, quantity, unit_price) VALUES (?,?,?,?)";
        try (Connection c = Database.getConnection();
             PreparedStatement ps = c.prepareStatement(itemSql)) {
            for (OrderItem i : order.getItems()) {
                ps.setInt(1, order.getId());
                ps.setInt(2, i.getFoodItemId());
                ps.setInt(3, i.getQuantity());
                ps.setBigDecimal(4, i.getUnitPrice());
                ps.addBatch();
            }
            ps.executeBatch();
        }
        return order;
    }

    public List<Order> listRecent(int limit) throws SQLException {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM orders ORDER BY order_date DESC LIMIT ?";
        try (Connection c = Database.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Order o = new Order();
                    o.setId(rs.getInt("id"));
                    o.setCustomerName(rs.getString("customer_name"));
                    o.setPhone(rs.getString("phone"));
                    o.setAddress(rs.getString("address"));
                    Timestamp ts = rs.getTimestamp("order_date");
                    o.setOrderDate(ts != null ? ts.toLocalDateTime() : null);
                    o.getItems().addAll(loadItems(o.getId()));
                    list.add(o);
                }
            }
        }
        return list;
    }

    private List<OrderItem> loadItems(int orderId) throws SQLException {
        List<OrderItem> items = new ArrayList<>();
        String sql = "SELECT oi.*, fi.name AS food_name FROM order_items oi JOIN food_items fi ON fi.id=oi.food_item_id WHERE order_id=?";
        try (Connection c = Database.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderItem i = new OrderItem();
                    i.setId(rs.getInt("id"));
                    i.setOrderId(rs.getInt("order_id"));
                    i.setFoodItemId(rs.getInt("food_item_id"));
                    i.setQuantity(rs.getInt("quantity"));
                    i.setUnitPrice(rs.getBigDecimal("unit_price"));
                    i.setFoodName(rs.getString("food_name"));
                    items.add(i);
                }
            }
        }
        return items;
    }
}
