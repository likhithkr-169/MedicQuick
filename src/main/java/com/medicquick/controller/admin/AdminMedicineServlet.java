package com.medicquick.controller.admin;

import com.medicquick.dao.MedicineDAO;
import com.medicquick.model.Medicine;
import com.medicquick.util.FileUploadUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/admin/medicine/*")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024)
public class AdminMedicineServlet extends HttpServlet {

    private final MedicineDAO medicineDAO = new MedicineDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getPathInfo();

        if ("/list".equals(path) || path == null) {
            req.setAttribute("medicines", medicineDAO.findAllAdmin());
            req.getRequestDispatcher("/WEB-INF/jsp/admin/medicines.jsp").forward(req, resp);

        } else if ("/add".equals(path)) {
            req.setAttribute("categories", medicineDAO.getDistinctCategories());
            req.getRequestDispatcher("/WEB-INF/jsp/admin/add-medicine.jsp").forward(req, resp);

        } else if ("/edit".equals(path)) {
            String idStr = req.getParameter("id");
            if (idStr == null || !idStr.matches("\\d+")) { resp.sendRedirect(req.getContextPath() + "/admin/medicine/list"); return; }
            Medicine m = medicineDAO.findById(Integer.parseInt(idStr));
            if (m == null) { resp.sendRedirect(req.getContextPath() + "/admin/medicine/list"); return; }
            req.setAttribute("medicine",   m);
            req.setAttribute("categories", medicineDAO.getDistinctCategories());
            req.getRequestDispatcher("/WEB-INF/jsp/admin/edit-medicine.jsp").forward(req, resp);

        } else if ("/delete".equals(path)) {
            String idStr = req.getParameter("id");
            if (idStr != null && idStr.matches("\\d+")) {
                medicineDAO.delete(Integer.parseInt(idStr));
                req.getSession().setAttribute("success", "Medicine deleted successfully.");
            }
            resp.sendRedirect(req.getContextPath() + "/admin/medicine/list");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getPathInfo();

        if ("/save".equals(path)) {
            Medicine m = buildFromRequest(req);
            Part imagePart = req.getPart("image");
            String uploadDir = getServletContext().getRealPath("/") + "uploads/medicines/";
            try {
                String imageName = FileUploadUtil.saveMedicineImage(imagePart, uploadDir);
                if (imageName != null) m.setImage(imageName);
            } catch (IOException e) {
                req.getSession().setAttribute("error", "Image upload failed: " + e.getMessage());
                resp.sendRedirect(req.getContextPath() + "/admin/medicine/add");
                return;
            }

            boolean ok = medicineDAO.insert(m);
            req.getSession().setAttribute(ok ? "success" : "error",
                ok ? "Medicine added successfully." : "Failed to add medicine.");
            resp.sendRedirect(req.getContextPath() + "/admin/medicine/list");

        } else if ("/update".equals(path)) {
            String idStr = req.getParameter("id");
            if (idStr == null || !idStr.matches("\\d+")) { resp.sendRedirect(req.getContextPath() + "/admin/medicine/list"); return; }

            Medicine m = buildFromRequest(req);
            m.setId(Integer.parseInt(idStr));

            Part imagePart = req.getPart("image");
            String uploadDir = getServletContext().getRealPath("/") + "uploads/medicines/";
            try {
                String imageName = FileUploadUtil.saveMedicineImage(imagePart, uploadDir);
                if (imageName != null) m.setImage(imageName);
            } catch (IOException e) {
                req.getSession().setAttribute("error", "Image upload failed: " + e.getMessage());
                resp.sendRedirect(req.getContextPath() + "/admin/medicine/edit?id=" + idStr);
                return;
            }

            boolean ok = medicineDAO.update(m);
            req.getSession().setAttribute(ok ? "success" : "error",
                ok ? "Medicine updated successfully." : "Failed to update medicine.");
            resp.sendRedirect(req.getContextPath() + "/admin/medicine/list");
        }
    }

    private Medicine buildFromRequest(HttpServletRequest req) {
        Medicine m = new Medicine();
        m.setName(req.getParameter("name"));
        m.setCategory(req.getParameter("category").isBlank()
                ? req.getParameter("newCategory") : req.getParameter("category"));
        m.setDescription(req.getParameter("description"));
        m.setManufacturer(req.getParameter("manufacturer"));
        String priceStr = req.getParameter("price");
        m.setPrice(priceStr != null && !priceStr.isBlank() ? new BigDecimal(priceStr) : BigDecimal.ZERO);
        String stockStr = req.getParameter("stock");
        m.setStock(stockStr != null && stockStr.matches("\\d+") ? Integer.parseInt(stockStr) : 0);
        m.setRequiresPrescription("on".equals(req.getParameter("requiresPrescription")));
        m.setImage("default-medicine.png");
        return m;
    }
}
