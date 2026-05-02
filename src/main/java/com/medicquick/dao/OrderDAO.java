package com.medicquick.dao;

import com.medicquick.model.CartItem;
import com.medicquick.model.Order;
import com.medicquick.model.OrderItem;
import com.medicquick.util.DBConnection;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {

    private final MedicineDAO medicineDAO = new MedicineDAO();
    private final CartDAO     cartDAO     = new CartDAO();

    /**
     * Places an order atomically:
     * 1. Inserts order record
     * 2. Inserts order_items
     * 3. Decrements medicine stock
     * 4. Clears user's cart
     */
    public int placeOrder(int userId, String shippingAddress, String paymentMethod, String notes) {
        List<CartItem> cartItems = cartDAO.findByUser(userId);
        if (cartItems.isEmpty()) return -1;

        BigDecimal total = cartItems.stream()
                .map(CartItem::getSubtotal)
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        Connection con = null;
        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            // 1. Insert order
            int orderId;
            String orderSql = "INSERT INTO orders (user_id,total_amount,status,shipping_address,payment_method,notes) VALUES (?,?,'PENDING',?,?,?)";
            try (PreparedStatement ps = con.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS)) {
                ps.setInt(1, userId);
                ps.setBigDecimal(2, total);
                ps.setString(3, shippingAddress);
                ps.setString(4, paymentMethod);
                ps.setString(5, notes);
                ps.executeUpdate();
                ResultSet keys = ps.getGeneratedKeys();
                if (!keys.next()) { con.rollback(); return -1; }
                orderId = keys.getInt(1);
            }

            // 2. Insert order items and decrement stock
            String itemSql = "INSERT INTO order_items (order_id,medicine_id,quantity,price) VALUES (?,?,?,?)";
            try (PreparedStatement ps = con.prepareStatement(itemSql)) {
                for (CartItem ci : cartItems) {
                    // Check and decrement stock
                    if (!medicineDAO.decrementStock(con, ci.getMedicineId(), ci.getQuantity())) {
                        con.rollback();
                        return -2; // insufficient stock
                    }
                    ps.setInt(1, orderId);
                    ps.setInt(2, ci.getMedicineId());
                    ps.setInt(3, ci.getQuantity());
                    ps.setBigDecimal(4, ci.getMedicine().getPrice());
                    ps.addBatch();
                }
                ps.executeBatch();
            }

            // 3. Clear cart
            cartDAO.clearCart(con, userId);

            con.commit();
            return orderId;

        } catch (SQLException e) {
            e.printStackTrace();
            if (con != null) { try { con.rollback(); } catch (SQLException ex) { ex.printStackTrace(); } }
        } finally {
            if (con != null) { try { con.setAutoCommit(true); con.close(); } catch (SQLException ex) { ex.printStackTrace(); } }
        }
        return -1;
    }

    public Order findById(int orderId) {
        String sql = "SELECT o.*, u.name AS user_name FROM orders o JOIN users u ON o.user_id=u.id WHERE o.id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Order order = mapRow(rs);
                order.setItems(findItemsByOrderId(orderId));
                return order;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Order> findByUser(int userId) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, u.name AS user_name FROM orders o JOIN users u ON o.user_id=u.id WHERE o.user_id=? ORDER BY o.created_at DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) orders.add(mapRow(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

    public List<Order> findAll() {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, u.name AS user_name FROM orders o JOIN users u ON o.user_id=u.id ORDER BY o.created_at DESC";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) orders.add(mapRow(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

    public boolean updateStatus(int orderId, String status) {
        String sql = "UPDATE orders SET status=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, orderId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<OrderItem> findItemsByOrderId(int orderId) {
        List<OrderItem> items = new ArrayList<>();
        String sql = "SELECT oi.*, m.name AS medicine_name, m.image AS medicine_image " +
                     "FROM order_items oi JOIN medicines m ON oi.medicine_id=m.id WHERE oi.order_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                OrderItem item = new OrderItem();
                item.setId(rs.getInt("id"));
                item.setOrderId(rs.getInt("order_id"));
                item.setMedicineId(rs.getInt("medicine_id"));
                item.setQuantity(rs.getInt("quantity"));
                item.setPrice(rs.getBigDecimal("price"));
                item.setMedicineName(rs.getString("medicine_name"));
                item.setMedicineImage(rs.getString("medicine_image"));
                items.add(item);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return items;
    }

    public int countAll() {
        String sql = "SELECT COUNT(*) FROM orders";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public BigDecimal totalRevenue() {
        String sql = "SELECT COALESCE(SUM(total_amount),0) FROM orders WHERE status NOT IN ('CANCELLED','PENDING')";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getBigDecimal(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return BigDecimal.ZERO;
    }

    private Order mapRow(ResultSet rs) throws SQLException {
        Order o = new Order();
        o.setId(rs.getInt("id"));
        o.setUserId(rs.getInt("user_id"));
        o.setTotalAmount(rs.getBigDecimal("total_amount"));
        o.setStatus(rs.getString("status"));
        o.setShippingAddress(rs.getString("shipping_address"));
        o.setPaymentMethod(rs.getString("payment_method"));
        o.setNotes(rs.getString("notes"));
        o.setCreatedAt(rs.getTimestamp("created_at"));
        o.setUpdatedAt(rs.getTimestamp("updated_at"));
        o.setUserName(rs.getString("user_name"));
        return o;
    }
}
