package com.medicquick.controller.admin;

import com.medicquick.dao.OrderDAO;
import com.medicquick.dao.PrescriptionDAO;
import com.medicquick.model.Order;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/order/*")
public class AdminOrderServlet extends HttpServlet {

    private final OrderDAO        orderDAO        = new OrderDAO();
    private final PrescriptionDAO prescriptionDAO = new PrescriptionDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getPathInfo();

        if ("/list".equals(path) || path == null) {
            String statusFilter = req.getParameter("status");
            List<Order> orders  = orderDAO.findAll();
            if (statusFilter != null && !statusFilter.isBlank()) {
                orders = orders.stream().filter(o -> o.getStatus().equals(statusFilter)).toList();
            }
            req.setAttribute("orders",       orders);
            req.setAttribute("statusFilter", statusFilter);
            req.getRequestDispatcher("/WEB-INF/jsp/admin/orders.jsp").forward(req, resp);

        } else if ("/detail".equals(path)) {
            String idStr = req.getParameter("id");
            if (idStr == null || !idStr.matches("\\d+")) { resp.sendRedirect(req.getContextPath() + "/admin/order/list"); return; }
            Order order = orderDAO.findById(Integer.parseInt(idStr));
            if (order == null) { resp.sendRedirect(req.getContextPath() + "/admin/order/list"); return; }
            req.setAttribute("order",         order);
            req.setAttribute("prescriptions", prescriptionDAO.findAll().stream()
                    .filter(p -> p.getOrderId() != null && p.getOrderId() == order.getId()).toList());
            req.getRequestDispatcher("/WEB-INF/jsp/admin/order-detail.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getPathInfo();

        if ("/updateStatus".equals(path)) {
            String idStr  = req.getParameter("id");
            String status = req.getParameter("status");
            if (idStr != null && idStr.matches("\\d+") && status != null) {
                boolean ok = orderDAO.updateStatus(Integer.parseInt(idStr), status);
                req.getSession().setAttribute(ok ? "success" : "error",
                    ok ? "Order status updated." : "Failed to update status.");
            }
            resp.sendRedirect(req.getContextPath() + "/admin/order/detail?id=" + req.getParameter("id"));
        }
    }
}
