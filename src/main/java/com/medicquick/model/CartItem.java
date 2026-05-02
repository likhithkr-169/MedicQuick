package com.medicquick.model;

import java.math.BigDecimal;

public class CartItem {
    private int id;
    private int userId;
    private int medicineId;
    private int quantity;
    private Medicine medicine; // joined

    public CartItem() {}

    public BigDecimal getSubtotal() {
        if (medicine != null && medicine.getPrice() != null) {
            return medicine.getPrice().multiply(BigDecimal.valueOf(quantity));
        }
        return BigDecimal.ZERO;
    }

    // Getters and Setters
    public int getId()                       { return id; }
    public void setId(int id)                { this.id = id; }

    public int getUserId()                   { return userId; }
    public void setUserId(int userId)        { this.userId = userId; }

    public int getMedicineId()               { return medicineId; }
    public void setMedicineId(int mid)       { this.medicineId = mid; }

    public int getQuantity()                 { return quantity; }
    public void setQuantity(int quantity)    { this.quantity = quantity; }

    public Medicine getMedicine()            { return medicine; }
    public void setMedicine(Medicine m)      { this.medicine = m; }
}
