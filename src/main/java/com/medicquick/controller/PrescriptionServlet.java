package com.medicquick.controller;

import com.medicquick.dao.CartDAO;
import com.medicquick.dao.PrescriptionDAO;
import com.medicquick.model.Prescription;
import com.medicquick.model.User;
import com.medicquick.util.FileUploadUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/prescription/*")
@MultipartConfig(
    maxFileSize       = 5 * 1024 * 1024,   // 5 MB per file
    maxRequestSize    = 6 * 1024 * 1024,   // 6 MB per request
    fileSizeThreshold = 1024 * 1024        // 1 MB before writing to disk
)
public class PrescriptionServlet extends HttpServlet {

    private final PrescriptionDAO prescriptionDAO = new PrescriptionDAO();
    private final CartDAO         cartDAO         = new CartDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        User user = getUser(req);
        List<Prescription> prescriptions = prescriptionDAO.findByUser(user.getId());
        req.setAttribute("prescriptions", prescriptions);
        req.setAttribute("cartCount",     cartDAO.countItems(user.getId()));
        req.getRequestDispatcher("/WEB-INF/jsp/prescription.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        User user = getUser(req);

        Part filePart = req.getPart("prescriptionFile");
        String orderIdStr = req.getParameter("orderId");

        String uploadDir = getServletContext().getRealPath("/") + "uploads/prescriptions/";
        String savedFile;
        try {
            savedFile = FileUploadUtil.savePrescription(filePart, uploadDir);
        } catch (IOException e) {
            req.getSession().setAttribute("error", "Upload failed: " + e.getMessage());
            resp.sendRedirect(req.getContextPath() + "/prescription/upload");
            return;
        }

        Prescription p = new Prescription();
        p.setUserId(user.getId());
        p.setFilePath(savedFile);
        p.setOriginalFilename(FileUploadUtil.getFileName(filePart));
        if (orderIdStr != null && orderIdStr.matches("\\d+")) {
            p.setOrderId(Integer.parseInt(orderIdStr));
        }

        int id = prescriptionDAO.save(p);
        if (id > 0) {
            req.getSession().setAttribute("success", "Prescription uploaded successfully! We'll review it shortly.");
        } else {
            req.getSession().setAttribute("error", "Failed to save prescription. Please try again.");
        }
        resp.sendRedirect(req.getContextPath() + "/prescription/list");
    }

    private User getUser(HttpServletRequest req) {
        return (User) req.getSession(false).getAttribute("user");
    }
}
