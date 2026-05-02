package com.medicquick.dao;

import com.medicquick.model.Medicine;
import com.medicquick.util.DBConnection;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MedicineDAO {

    private static final int PAGE_SIZE = 12;

    public List<Medicine> findAll(int page) {
        List<Medicine> list = new ArrayList<>();
        String sql = "SELECT * FROM medicines WHERE active=1 ORDER BY name LIMIT ? OFFSET ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, PAGE_SIZE);
            ps.setInt(2, (page - 1) * PAGE_SIZE);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Medicine> findAllAdmin() {
        List<Medicine> list = new ArrayList<>();
        String sql = "SELECT * FROM medicines ORDER BY created_at DESC";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Medicine> findByCategory(String category, int page) {
        List<Medicine> list = new ArrayList<>();
        String sql = "SELECT * FROM medicines WHERE active=1 AND category=? ORDER BY name LIMIT ? OFFSET ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, category);
            ps.setInt(2, PAGE_SIZE);
            ps.setInt(3, (page - 1) * PAGE_SIZE);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Medicine> search(String keyword, int page) {
        List<Medicine> list = new ArrayList<>();
        String sql = "SELECT * FROM medicines WHERE active=1 AND (name LIKE ? OR category LIKE ? OR description LIKE ?) ORDER BY name LIMIT ? OFFSET ?";
        String kw  = "%" + keyword + "%";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, kw);
            ps.setString(2, kw);
            ps.setString(3, kw);
            ps.setInt(4, PAGE_SIZE);
            ps.setInt(5, (page - 1) * PAGE_SIZE);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<String> searchSuggestions(String keyword) {
        List<String> suggestions = new ArrayList<>();
        String sql = "SELECT name FROM medicines WHERE active=1 AND name LIKE ? LIMIT 8";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, "%" + keyword + "%");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) suggestions.add(rs.getString("name"));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return suggestions;
    }

    public Medicine findById(int id) {
        String sql = "SELECT * FROM medicines WHERE id=?";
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

    public boolean insert(Medicine m) {
        String sql = "INSERT INTO medicines (name,category,description,manufacturer,price,stock,image,requires_prescription) VALUES (?,?,?,?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, m.getName());
            ps.setString(2, m.getCategory());
            ps.setString(3, m.getDescription());
            ps.setString(4, m.getManufacturer());
            ps.setBigDecimal(5, m.getPrice());
            ps.setInt(6, m.getStock());
            ps.setString(7, m.getImage());
            ps.setBoolean(8, m.isRequiresPrescription());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean update(Medicine m) {
        String sql = "UPDATE medicines SET name=?,category=?,description=?,manufacturer=?,price=?,stock=?,requires_prescription=?" +
                     (m.getImage() != null ? ",image=?" : "") + " WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            int i = 1;
            ps.setString(i++, m.getName());
            ps.setString(i++, m.getCategory());
            ps.setString(i++, m.getDescription());
            ps.setString(i++, m.getManufacturer());
            ps.setBigDecimal(i++, m.getPrice());
            ps.setInt(i++, m.getStock());
            ps.setBoolean(i++, m.isRequiresPrescription());
            if (m.getImage() != null) ps.setString(i++, m.getImage());
            ps.setInt(i, m.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean delete(int id) {
        String sql = "UPDATE medicines SET active=0 WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean decrementStock(Connection con, int medicineId, int qty) throws SQLException {
        String sql = "UPDATE medicines SET stock = stock - ? WHERE id = ? AND stock >= ?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, qty);
        ps.setInt(2, medicineId);
        ps.setInt(3, qty);
        return ps.executeUpdate() > 0;
    }

    public int countAll() {
        String sql = "SELECT COUNT(*) FROM medicines WHERE active=1";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int countByFilter(String category, String keyword) {
        StringBuilder sql = new StringBuilder("SELECT COUNT(*) FROM medicines WHERE active=1");
        List<String> params = new ArrayList<>();
        if (category != null && !category.isEmpty()) { sql.append(" AND category=?"); params.add(category); }
        if (keyword   != null && !keyword.isEmpty())  { sql.append(" AND (name LIKE ? OR category LIKE ?)"); String kw = "%" + keyword + "%"; params.add(kw); params.add(kw); }
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) ps.setString(i + 1, params.get(i));
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public List<String> getDistinctCategories() {
        List<String> cats = new ArrayList<>();
        String sql = "SELECT DISTINCT category FROM medicines WHERE active=1 ORDER BY category";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) cats.add(rs.getString("category"));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return cats;
    }

    public List<Medicine> findLowStock() {
        List<Medicine> list = new ArrayList<>();
        String sql = "SELECT * FROM medicines WHERE active=1 AND stock <= 10 ORDER BY stock ASC";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    private Medicine mapRow(ResultSet rs) throws SQLException {
        Medicine m = new Medicine();
        m.setId(rs.getInt("id"));
        m.setName(rs.getString("name"));
        m.setCategory(rs.getString("category"));
        m.setDescription(rs.getString("description"));
        m.setManufacturer(rs.getString("manufacturer"));
        m.setPrice(rs.getBigDecimal("price"));
        m.setStock(rs.getInt("stock"));
        m.setImage(rs.getString("image"));
        m.setRequiresPrescription(rs.getBoolean("requires_prescription"));
        m.setActive(rs.getBoolean("active"));
        m.setCreatedAt(rs.getTimestamp("created_at"));
        m.setUpdatedAt(rs.getTimestamp("updated_at"));
        return m;
    }

    public static int getPageSize() { return PAGE_SIZE; }
}
