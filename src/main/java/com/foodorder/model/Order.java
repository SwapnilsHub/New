package com.foodorder.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class Order {
    private Integer id;
    private String customerName;
    private String phone;
    private String address;
    private LocalDateTime orderDate;
    private List<OrderItem> items = new ArrayList<>();

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }
    public String getCustomerName() { return customerName; }
    public void setCustomerName(String customerName) { this.customerName = customerName; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
    public LocalDateTime getOrderDate() { return orderDate; }
    public void setOrderDate(LocalDateTime orderDate) { this.orderDate = orderDate; }
    public List<OrderItem> getItems() { return items; }

    public BigDecimal total() {
        BigDecimal t = BigDecimal.ZERO;
        for (OrderItem i : items) {
            t = t.add(i.getUnitPrice().multiply(BigDecimal.valueOf(i.getQuantity())));
        }
        return t;
    }

    @Override
    public String toString() {
        return String.format("Order #%d | %s | %s | %s | %s | Total Rs.%s",
                id, customerName, phone, address, orderDate, total());
    }
}
