package com.foodorder.dao;

import com.foodorder.model.FoodItem;
import com.foodorder.util.Database;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FoodItemDao {
    public List<FoodItem> listAll() throws SQLException {
        List<FoodItem> list = new ArrayList<>();
        try (Connection c = Database.getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM food_items ORDER BY id")) {
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(map(rs));
            }
        }
        return list;
    }

    public FoodItem findById(int id) throws SQLException {
        try (Connection c = Database.getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM food_items WHERE id=?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return map(rs);
            }
        }
        return null;
    }

    private FoodItem map(ResultSet rs) throws SQLException {
        FoodItem f = new FoodItem();
        f.setId(rs.getInt("id"));
        f.setName(rs.getString("name"));
        if (hasColumn(rs, "description")) {
            f.setDescription(rs.getString("description"));
        }
        if (hasColumn(rs, "price")) {
            f.setPrice(rs.getBigDecimal("price"));
        }
        if (hasColumn(rs, "category")) {
            f.setCategory(rs.getString("category"));
        }
        if (hasColumn(rs, "tag")) {
            f.setTag(rs.getString("tag"));
        }
        if (hasColumn(rs, "image_url")) {
            f.setImageUrl(rs.getString("image_url"));
        }
        return f;
    }

    private boolean hasColumn(ResultSet rs, String column) {
        try {
            rs.findColumn(column);
            return true;
        } catch (SQLException e) {
            return false;
        }
    }

    public FoodItem add(FoodItem item) throws SQLException {
        try (Connection c = Database.getConnection()) {
            DatabaseMetaData meta = c.getMetaData();
            List<String> available = new ArrayList<>();
            try (ResultSet cols = meta.getColumns(null, null, "food_items", null)) {
                while (cols.next()) {
                    available.add(cols.getString("COLUMN_NAME").toLowerCase());
                }
            }
            List<String> fields = new ArrayList<>();
            List<Object> values = new ArrayList<>();
            if (available.contains("name")) { fields.add("name"); values.add(item.getName()); }
            if (available.contains("description")) { fields.add("description"); values.add(item.getDescription()); }
            if (available.contains("price")) { fields.add("price"); values.add(item.getPrice()); }
            if (available.contains("category")) { fields.add("category"); values.add(item.getCategory()); }
            if (available.contains("tag")) { fields.add("tag"); values.add(item.getTag()); }
            if (available.contains("image_url")) { fields.add("image_url"); values.add(item.getImageUrl()); }

            if (fields.isEmpty()) throw new SQLException("No insertable columns in food_items");

            String placeholders = String.join(", ", java.util.Collections.nCopies(fields.size(), "?"));
            String sql = "INSERT INTO food_items (" + String.join(", ", fields) + ") VALUES (" + placeholders + ")";
            try (PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
                for (int i = 0; i < values.size(); i++) {
                    ps.setObject(i + 1, values.get(i));
                }
                ps.executeUpdate();
                try (ResultSet keys = ps.getGeneratedKeys()) {
                    if (keys.next()) item.setId(keys.getInt(1));
                }
            }
            return item;
        }
    }
}
