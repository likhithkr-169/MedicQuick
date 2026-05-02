package com.medicquick.dao;

import com.medicquick.model.CartItem;
import com.medicquick.model.Medicine;
import com.medicquick.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CartDAO {

    public List<CartItem> findByUser(int userId) {
        List<CartItem> items = new ArrayList<>();
        String sql = "SELECT c.*, m.name, m.price, m.stock, m.image, m.requires_prescription, m.category " +
                     "FROM cart c JOIN medicines m ON c.medicine_id = m.id WHERE c.user_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                CartItem ci = new CartItem();
                ci.setId(rs.getInt("id"));
                ci.setUserId(rs.getInt("user_id"));
                ci.setMedicineId(rs.getInt("medicine_id"));
                ci.setQuantity(rs.getInt("quantity"));

                Medicine m = new Medicine();
                m.setId(rs.getInt("medicine_id"));
                m.setName(rs.getString("name"));
                m.setPrice(rs.getBigDecimal("price"));
                m.setStock(rs.getInt("stock"));
                m.setImage(rs.getString("image"));
                m.setRequiresPrescription(rs.getBoolean("requires_prescription"));
                m.setCategory(rs.getString("category"));
                ci.setMedicine(m);

                items.add(ci);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return items;
    }

    public boolean addOrUpdate(int userId, int medicineId, int quantity) {
        String sql = "INSERT INTO cart (user_id, medicine_id, quantity) VALUES (?,?,?) " +
                     "ON DUPLICATE KEY UPDATE quantity = quantity + ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, medicineId);
            ps.setInt(3, quantity);
            ps.setInt(4, quantity);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updateQuantity(int userId, int medicineId, int quantity) {
        if (quantity <= 0) return remove(userId, medicineId);
        String sql = "UPDATE cart SET quantity=? WHERE user_id=? AND medicine_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, quantity);
            ps.setInt(2, userId);
            ps.setInt(3, medicineId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean remove(int userId, int medicineId) {
        String sql = "DELETE FROM cart WHERE user_id=? AND medicine_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, medicineId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean clearCart(Connection con, int userId) throws SQLException {
        String sql = "DELETE FROM cart WHERE user_id=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, userId);
        return ps.executeUpdate() >= 0;
    }

    public int countItems(int userId) {
        String sql = "SELECT COALESCE(SUM(quantity),0) FROM cart WHERE user_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}
