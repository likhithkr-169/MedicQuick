package com.medicquick.model;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.List;

public class Order {
    private int id;
    private int userId;
    private BigDecimal totalAmount;
    private String status;
    private String shippingAddress;
    private String paymentMethod;
    private String notes;
    private Timestamp createdAt;
    private Timestamp updatedAt;
    private String userName;       // joined from users
    private List<OrderItem> items; // joined order items

    public Order() {}

    // Getters and Setters
    public int getId()                                { return id; }
    public void setId(int id)                         { this.id = id; }

    public int getUserId()                            { return userId; }
    public void setUserId(int userId)                 { this.userId = userId; }

    public BigDecimal getTotalAmount()                { return totalAmount; }
    public void setTotalAmount(BigDecimal amt)        { this.totalAmount = amt; }

    public String getStatus()                         { return status; }
    public void setStatus(String status)              { this.status = status; }

    public String getShippingAddress()                { return shippingAddress; }
    public void setShippingAddress(String addr)       { this.shippingAddress = addr; }

    public String getPaymentMethod()                  { return paymentMethod; }
    public void setPaymentMethod(String pm)           { this.paymentMethod = pm; }

    public String getNotes()                          { return notes; }
    public void setNotes(String notes)                { this.notes = notes; }

    public Timestamp getCreatedAt()                   { return createdAt; }
    public void setCreatedAt(Timestamp t)             { this.createdAt = t; }

    public Timestamp getUpdatedAt()                   { return updatedAt; }
    public void setUpdatedAt(Timestamp t)             { this.updatedAt = t; }

    public String getUserName()                       { return userName; }
    public void setUserName(String userName)          { this.userName = userName; }

    public List<OrderItem> getItems()                 { return items; }
    public void setItems(List<OrderItem> items)       { this.items = items; }
}
