package com.medicquick.model;

import java.sql.Timestamp;

public class Prescription {
    private int id;
    private int userId;
    private Integer orderId;
    private String filePath;
    private String originalFilename;
    private String status;
    private String notes;
    private Timestamp uploadedAt;
    private String userName; // joined

    public Prescription() {}

    // Getters and Setters
    public int getId()                                { return id; }
    public void setId(int id)                         { this.id = id; }

    public int getUserId()                            { return userId; }
    public void setUserId(int userId)                 { this.userId = userId; }

    public Integer getOrderId()                       { return orderId; }
    public void setOrderId(Integer orderId)           { this.orderId = orderId; }

    public String getFilePath()                       { return filePath; }
    public void setFilePath(String filePath)          { this.filePath = filePath; }

    public String getOriginalFilename()               { return originalFilename; }
    public void setOriginalFilename(String fn)        { this.originalFilename = fn; }

    public String getStatus()                         { return status; }
    public void setStatus(String status)              { this.status = status; }

    public String getNotes()                          { return notes; }
    public void setNotes(String notes)                { this.notes = notes; }

    public Timestamp getUploadedAt()                  { return uploadedAt; }
    public void setUploadedAt(Timestamp t)            { this.uploadedAt = t; }

    public String getUserName()                       { return userName; }
    public void setUserName(String userName)          { this.userName = userName; }
}
