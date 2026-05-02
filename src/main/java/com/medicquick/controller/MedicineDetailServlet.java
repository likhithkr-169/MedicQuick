package com.medicquick.controller;

import com.medicquick.dao.MedicineDAO;
import com.medicquick.model.Medicine;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/medicine/detail")
public class MedicineDetailServlet extends HttpServlet {

    private final MedicineDAO medicineDAO = new MedicineDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String idStr = req.getParameter("id");
        if (idStr == null || !idStr.matches("\\d+")) {
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }
        Medicine medicine = medicineDAO.findById(Integer.parseInt(idStr));
        if (medicine == null || !medicine.isActive()) {
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }
        req.setAttribute("medicine", medicine);
        req.getRequestDispatcher("/WEB-INF/jsp/product.jsp").forward(req, resp);
    }
}
