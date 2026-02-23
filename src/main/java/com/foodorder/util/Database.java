package com.foodorder.util;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.sql.*;
import java.util.Properties;

public class Database {
    private static final String PROPS_PATH = "/application.properties";
    private static final String SCHEMA_PATH = "/schema.sql";
    private static Properties props = new Properties();

    public static void init() {
        loadProps();
        ensureDatabase();
        runSchema();
    }

    public static Connection getConnection() throws SQLException {
        String host = props.getProperty("host", "localhost");
        String port = props.getProperty("port", "3306");
        String db = props.getProperty("database", "food_order_db");
        String user = props.getProperty("username", "root");
        String pass = props.getProperty("password", "");
        String useSSL = props.getProperty("useSSL", "false");
        String tz = props.getProperty("serverTimezone", "UTC");
        String allowPKR = props.getProperty("allowPublicKeyRetrieval", "true");
        String url = String.format("jdbc:mysql://%s:%s/%s?useSSL=%s&serverTimezone=%s&allowPublicKeyRetrieval=%s", 
                                   host, port, db, useSSL, tz, allowPKR);
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            System.err.println("\n[CRITICAL ERROR] MySQL JDBC Driver not found!");
            System.err.println("Please ensure mysql-connector-j-*.jar is in the lib/ folder.");
            System.err.println("Download from: https://dev.mysql.com/downloads/connector/j/");
            System.err.println("\nRun command: java -cp \"lib\\mysql-connector-j-9.5.0.jar;target\\food-order-console.jar\" com.foodorder.app.Main\n");
            throw new SQLException("MySQL JDBC Driver not found - see instructions above", e);
        }
        return DriverManager.getConnection(url, user, pass);
    }

    private static void loadProps() {
        try (InputStream in = Database.class.getResourceAsStream(PROPS_PATH)) {
            if (in != null) {
                props.load(in);
            }
        } catch (IOException ignored) {}
        // environment overrides
        overrideFromEnv("DB_HOST", "host");
        overrideFromEnv("DB_PORT", "port");
        overrideFromEnv("DB_NAME", "database");
        overrideFromEnv("DB_USER", "username");
        overrideFromEnv("DB_PASS", "password");
    }

    private static void overrideFromEnv(String envKey, String propKey) {
        String v = System.getenv(envKey);
        if (v != null && !v.isEmpty()) props.setProperty(propKey, v);
    }

    private static void ensureDatabase() {
        String host = props.getProperty("host", "localhost");
        String port = props.getProperty("port", "3306");
        String db = props.getProperty("database", "food_order_db");
        String user = props.getProperty("username", "root");
        String pass = props.getProperty("password", "");
        String useSSL = props.getProperty("useSSL", "false");
        String tz = props.getProperty("serverTimezone", "UTC");
        String allowPKR = props.getProperty("allowPublicKeyRetrieval", "true");
        String url = String.format("jdbc:mysql://%s:%s/?useSSL=%s&serverTimezone=%s&allowPublicKeyRetrieval=%s", 
                                   host, port, useSSL, tz, allowPKR);
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection c = DriverManager.getConnection(url, user, pass);
                 Statement st = c.createStatement()) {
                st.executeUpdate("CREATE DATABASE IF NOT EXISTS " + db);
            }
        } catch (Exception e) {
            System.out.println("[WARN] Could not ensure database exists: " + e.getMessage());
        }
    }

    private static void runSchema() {
        try (Connection c = getConnection()) {
            String sql = readResource(SCHEMA_PATH);
            for (String stmt : sql.split(";")) {
                String s = stmt.trim();
                if (s.isEmpty()) continue;
                try (Statement st = c.createStatement()) {
                    st.execute(s);
                }
            }
        } catch (Exception e) {
            System.out.println("[WARN] Schema init failed: " + e.getMessage());
        }
    }

    private static String readResource(String path) throws IOException {
        try (InputStream in = Database.class.getResourceAsStream(path)) {
            if (in == null) throw new FileNotFoundException(path);
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            byte[] buf = new byte[4096];
            int r;
            while ((r = in.read(buf)) != -1) bos.write(buf, 0, r);
            return bos.toString(StandardCharsets.UTF_8);
        }
    }
}
