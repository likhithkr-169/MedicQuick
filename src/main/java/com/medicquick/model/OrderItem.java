package com.medicquick.model;

import java.math.BigDecimal;

public class OrderItem {
    private int id;
    private int orderId;
    private int medicineId;
    private int quantity;
    private BigDecimal price;
    private String medicineName; // joined
    private String medicineImage;

    public OrderItem() {}

    public BigDecimal getSubtotal() {
        if (price != null) {
            return price.multiply(BigDecimal.valueOf(quantity));
        }
        return BigDecimal.ZERO;
    }

    // Getters and Setters
    public int getId()                            { return id; }
    public void setId(int id)                     { this.id = id; }

    public int getOrderId()                       { return orderId; }
    public void setOrderId(int orderId)           { this.orderId = orderId; }

    public int getMedicineId()                    { return medicineId; }
    public void setMedicineId(int mid)            { this.medicineId = mid; }

    public int getQuantity()                      { return quantity; }
    public void setQuantity(int quantity)         { this.quantity = quantity; }

    public BigDecimal getPrice()                  { return price; }
    public void setPrice(BigDecimal price)        { this.price = price; }

    public String getMedicineName()               { return medicineName; }
    public void setMedicineName(String name)      { this.medicineName = name; }

    public String getMedicineImage()              { return medicineImage; }
    public void setMedicineImage(String img)      { this.medicineImage = img; }
}
