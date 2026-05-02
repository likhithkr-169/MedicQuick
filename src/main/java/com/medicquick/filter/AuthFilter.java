package com.medicquick.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebFilter(urlPatterns = {"/cart/*", "/order/*", "/prescription/*", "/profile/*"})
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest  req  = (HttpServletRequest)  request;
        HttpServletResponse resp = (HttpServletResponse) response;

        HttpSession session = req.getSession(false);
        boolean loggedIn    = session != null && session.getAttribute("user") != null;

        if (!loggedIn) {
            resp.sendRedirect(req.getContextPath() + "/login?redirect=" +
                    req.getRequestURI().replace(req.getContextPath(), ""));
        } else {
            chain.doFilter(request, response);
        }
    }
}
