package com.medicquick.model;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class Medicine {
    private int id;
    private String name;
    private String category;
    private String description;
    private String manufacturer;
    private BigDecimal price;
    private int stock;
    private String image;
    private boolean requiresPrescription;
    private boolean active;
    private Timestamp createdAt;
    private Timestamp updatedAt;

    public Medicine() {}

    public boolean isLowStock() {
        return this.stock > 0 && this.stock <= 10;
    }

    public boolean isOutOfStock() {
        return this.stock <= 0;
    }

    // Getters and Setters
    public int getId()                                       { return id; }
    public void setId(int id)                                { this.id = id; }

    public String getName()                                  { return name; }
    public void setName(String name)                         { this.name = name; }

    public String getCategory()                              { return category; }
    public void setCategory(String category)                 { this.category = category; }

    public String getDescription()                           { return description; }
    public void setDescription(String description)           { this.description = description; }

    public String getManufacturer()                          { return manufacturer; }
    public void setManufacturer(String manufacturer)         { this.manufacturer = manufacturer; }

    public BigDecimal getPrice()                             { return price; }
    public void setPrice(BigDecimal price)                   { this.price = price; }

    public int getStock()                                    { return stock; }
    public void setStock(int stock)                          { this.stock = stock; }

    public String getImage()                                 { return image; }
    public void setImage(String image)                       { this.image = image; }

    public boolean isRequiresPrescription()                  { return requiresPrescription; }
    public void setRequiresPrescription(boolean rp)          { this.requiresPrescription = rp; }

    public boolean isActive()                                { return active; }
    public void setActive(boolean active)                    { this.active = active; }

    public Timestamp getCreatedAt()                          { return createdAt; }
    public void setCreatedAt(Timestamp createdAt)            { this.createdAt = createdAt; }

    public Timestamp getUpdatedAt()                          { return updatedAt; }
    public void setUpdatedAt(Timestamp updatedAt)            { this.updatedAt = updatedAt; }
}
