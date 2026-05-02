package com.medicquick.dao;

import com.medicquick.model.Prescription;
import com.medicquick.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PrescriptionDAO {

    public int save(Prescription p) {
        String sql = "INSERT INTO prescriptions (user_id, order_id, file_path, original_filename, status) VALUES (?,?,?,?,'PENDING')";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, p.getUserId());
            if (p.getOrderId() != null) ps.setInt(2, p.getOrderId()); else ps.setNull(2, Types.INTEGER);
            ps.setString(3, p.getFilePath());
            ps.setString(4, p.getOriginalFilename());
            ps.executeUpdate();
            ResultSet keys = ps.getGeneratedKeys();
            if (keys.next()) return keys.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return -1;
    }

    public List<Prescription> findByUser(int userId) {
        List<Prescription> list = new ArrayList<>();
        String sql = "SELECT p.*, u.name AS user_name FROM prescriptions p JOIN users u ON p.user_id=u.id WHERE p.user_id=? ORDER BY p.uploaded_at DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Prescription> findAll() {
        List<Prescription> list = new ArrayList<>();
        String sql = "SELECT p.*, u.name AS user_name FROM prescriptions p JOIN users u ON p.user_id=u.id ORDER BY p.uploaded_at DESC";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean updateStatus(int id, String status, String notes) {
        String sql = "UPDATE prescriptions SET status=?, notes=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setString(2, notes);
            ps.setInt(3, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public Prescription findById(int id) {
        String sql = "SELECT p.*, u.name AS user_name FROM prescriptions p JOIN users u ON p.user_id=u.id WHERE p.id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    private Prescription mapRow(ResultSet rs) throws SQLException {
        Prescription p = new Prescription();
        p.setId(rs.getInt("id"));
        p.setUserId(rs.getInt("user_id"));
        int oid = rs.getInt("order_id");
        if (!rs.wasNull()) p.setOrderId(oid);
        p.setFilePath(rs.getString("file_path"));
        p.setOriginalFilename(rs.getString("original_filename"));
        p.setStatus(rs.getString("status"));
        p.setNotes(rs.getString("notes"));
        p.setUploadedAt(rs.getTimestamp("uploaded_at"));
        p.setUserName(rs.getString("user_name"));
        return p;
    }
}
