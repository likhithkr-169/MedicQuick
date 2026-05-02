package com.medicquick.controller;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

import com.medicquick.dao.CartDAO;
import com.medicquick.dao.MedicineDAO;
import com.medicquick.model.CartItem;
import com.medicquick.model.Medicine;
import com.medicquick.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart/*")
public class CartServlet extends HttpServlet {

    private final CartDAO     cartDAO     = new CartDAO();
    private final MedicineDAO medicineDAO = new MedicineDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        User user = getUser(req);
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        List<CartItem> items = cartDAO.findByUser(user.getId());

        BigDecimal subtotal = items.stream().map(CartItem::getSubtotal).reduce(BigDecimal.ZERO, BigDecimal::add);
        BigDecimal shipping  = subtotal.compareTo(BigDecimal.ZERO) > 0 ? new BigDecimal("50.00") : BigDecimal.ZERO;
        BigDecimal total     = subtotal.add(shipping);

        req.setAttribute("cartItems", items);
        req.setAttribute("subtotal",  subtotal);
        req.setAttribute("shipping",  shipping);
        req.setAttribute("total",     total);
        req.setAttribute("cartCount", cartDAO.countItems(user.getId()));
        req.getRequestDispatcher("/WEB-INF/jsp/cart.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action     = req.getParameter("action");
        String midStr     = req.getParameter("medicineId");
        boolean isAjax    = "XMLHttpRequest".equals(req.getHeader("X-Requested-With"));
        User user         = getUser(req);

        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        if (midStr == null || !midStr.matches("\\d+")) {
            sendResponse(resp, isAjax, false, "Invalid request", 0, req);
            return;
        }
        int medicineId = Integer.parseInt(midStr);

        switch (action != null ? action : "") {
            case "add" -> {
                String qtyStr = req.getParameter("quantity");
                int qty = (qtyStr != null && qtyStr.matches("\\d+")) ? Integer.parseInt(qtyStr) : 1;
                Medicine m = medicineDAO.findById(medicineId);
                if (m == null || !m.isActive() || m.isOutOfStock()) {
                    sendResponse(resp, isAjax, false, "Medicine not available", cartDAO.countItems(user.getId()), req);
                    return;
                }
                cartDAO.addOrUpdate(user.getId(), medicineId, qty);
                sendResponse(resp, isAjax, true, "Added to cart!", cartDAO.countItems(user.getId()), req);
            }
            case "update" -> {
                String qtyStr = req.getParameter("quantity");
                int qty = (qtyStr != null && qtyStr.matches("\\d+")) ? Integer.parseInt(qtyStr) : 0;
                cartDAO.updateQuantity(user.getId(), medicineId, qty);
                sendResponse(resp, isAjax, true, "Cart updated", cartDAO.countItems(user.getId()), req);
            }
            case "remove" -> {
                cartDAO.remove(user.getId(), medicineId);
                sendResponse(resp, isAjax, true, "Item removed", cartDAO.countItems(user.getId()), req);
            }
            default -> sendResponse(resp, isAjax, false, "Unknown action", 0, req);
        }
    }

    private void sendResponse(HttpServletResponse resp, boolean isAjax,
                              boolean success, String message, int cartCount,
                              HttpServletRequest req) throws IOException {
        if (isAjax) {
            resp.setContentType("application/json");
            resp.setCharacterEncoding("UTF-8");
            resp.getWriter().write(String.format(
                "{\"success\":%b,\"message\":\"%s\",\"cartCount\":%d}",
                success, message, cartCount));
        } else {
            if (!success) req.getSession().setAttribute("error", message);
            else          req.getSession().setAttribute("success", message);
            try { resp.sendRedirect(req.getContextPath() + "/cart"); }
            catch (IOException e) { e.printStackTrace(); }
        }
    }

    private User getUser(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        return (session != null) ? (User) session.getAttribute("user") : null;
    }
}
