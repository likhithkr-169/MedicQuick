package com.medicquick.controller;

import java.io.IOException;
import java.util.List;

import com.medicquick.dao.CartDAO;
import com.medicquick.dao.MedicineDAO;
import com.medicquick.model.Medicine;
import com.medicquick.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet({"/home", "/search/suggest"})
public class HomeServlet extends HttpServlet {

    private final MedicineDAO medicineDAO = new MedicineDAO();
    private final CartDAO     cartDAO     = new CartDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Search suggestions API
        if (req.getServletPath().equals("/search/suggest")) {
            String q = req.getParameter("q");
            if (q == null || q.length() < 2) {
                resp.setContentType("application/json");
                resp.getWriter().write("[]");
                return;
            }
            List<String> suggestions = medicineDAO.searchSuggestions(q.trim());
            StringBuilder json = new StringBuilder("[");
            for (int i = 0; i < suggestions.size(); i++) {
                if (i > 0) json.append(",");
                json.append("\"").append(suggestions.get(i).replace("\"", "\\\"")).append("\"");
            }
            json.append("]");
            resp.setContentType("application/json");
            resp.setCharacterEncoding("UTF-8");
            resp.getWriter().write(json.toString());
            return;
        }

        String category = req.getParameter("category");
        String keyword  = req.getParameter("q");
        String pageStr  = req.getParameter("page");
        int page        = (pageStr != null && pageStr.matches("\\d+")) ? Integer.parseInt(pageStr) : 1;
        if (page < 1) page = 1;

        List<Medicine> medicines;
        int totalCount;

        if (keyword != null && !keyword.isBlank()) {
            medicines  = medicineDAO.search(keyword.trim(), page);
            totalCount = medicineDAO.countByFilter(null, keyword.trim());
        } else if (category != null && !category.isBlank()) {
            medicines  = medicineDAO.findByCategory(category.trim(), page);
            totalCount = medicineDAO.countByFilter(category.trim(), null);
        } else {
            medicines  = medicineDAO.findAll(page);
            totalCount = medicineDAO.countAll();
        }

        int totalPages = (int) Math.ceil((double) totalCount / MedicineDAO.getPageSize());

        req.setAttribute("medicines",   medicines);
        req.setAttribute("categories",  medicineDAO.getDistinctCategories());
        req.setAttribute("currentPage", page);
        req.setAttribute("totalPages",  totalPages);
        req.setAttribute("totalCount",  totalCount);
        req.setAttribute("category",    category);
        req.setAttribute("keyword",     keyword);

        // Cart item count for badge
        HttpSession session = req.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;
        if (user != null) req.setAttribute("cartCount", cartDAO.countItems(user.getId()));

        req.getRequestDispatcher("/WEB-INF/jsp/home.jsp").forward(req, resp);
    }
}
