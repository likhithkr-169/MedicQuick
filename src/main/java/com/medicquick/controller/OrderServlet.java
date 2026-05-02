package com.medicquick.controller;

import com.medicquick.dao.CartDAO;
import com.medicquick.dao.OrderDAO;
import com.medicquick.model.Order;
import com.medicquick.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/order/*")
public class OrderServlet extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();
    private final CartDAO  cartDAO  = new CartDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getPathInfo();
        User user   = getUser(req);

        if ("/checkout".equals(path)) {
            if (cartDAO.countItems(user.getId()) == 0) {
                resp.sendRedirect(req.getContextPath() + "/cart");
                return;
            }
            req.setAttribute("cartCount", cartDAO.countItems(user.getId()));
            req.getRequestDispatcher("/WEB-INF/jsp/checkout.jsp").forward(req, resp);

        } else if ("/history".equals(path)) {
            List<Order> orders = orderDAO.findByUser(user.getId());
            req.setAttribute("orders",    orders);
            req.setAttribute("cartCount", cartDAO.countItems(user.getId()));
            req.getRequestDispatcher("/WEB-INF/jsp/order-history.jsp").forward(req, resp);

        } else if ("/detail".equals(path)) {
            String idStr = req.getParameter("id");
            if (idStr == null || !idStr.matches("\\d+")) {
                resp.sendRedirect(req.getContextPath() + "/order/history");
                return;
            }
            Order order = orderDAO.findById(Integer.parseInt(idStr));
            if (order == null || (order.getUserId() != user.getId() && !user.isAdmin())) {
                resp.sendRedirect(req.getContextPath() + "/order/history");
                return;
            }
            req.setAttribute("order",     order);
            req.setAttribute("cartCount", cartDAO.countItems(user.getId()));
            req.getRequestDispatcher("/WEB-INF/jsp/order-detail.jsp").forward(req, resp);

        } else {
            resp.sendRedirect(req.getContextPath() + "/order/history");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getPathInfo();
        User user   = getUser(req);

        if ("/place".equals(path)) {
            String address  = req.getParameter("shippingAddress");
            String payment  = req.getParameter("paymentMethod");
            String notes    = req.getParameter("notes");

            if (address == null || address.isBlank()) {
                req.getSession().setAttribute("error", "Shipping address is required.");
                resp.sendRedirect(req.getContextPath() + "/order/checkout");
                return;
            }

            int orderId = orderDAO.placeOrder(user.getId(), address.trim(), payment, notes);

            if (orderId > 0) {
                req.getSession().setAttribute("success",
                    "Order #" + orderId + " placed successfully! We'll process it shortly.");
                resp.sendRedirect(req.getContextPath() + "/order/detail?id=" + orderId);
            } else if (orderId == -2) {
                req.getSession().setAttribute("error", "Insufficient stock for one or more items.");
                resp.sendRedirect(req.getContextPath() + "/cart");
            } else {
                req.getSession().setAttribute("error", "Failed to place order. Please try again.");
                resp.sendRedirect(req.getContextPath() + "/order/checkout");
            }
        }
    }

    private User getUser(HttpServletRequest req) {
        return (User) req.getSession(false).getAttribute("user");
    }
}
