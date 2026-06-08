package com.ocms.controller;

import com.ocms.dao.ComplaintDAO;
import com.ocms.dao.UserDAO;
import com.ocms.model.Complaint;
import com.ocms.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

public class ComplaintDetailsServlet extends HttpServlet {
    private final ComplaintDAO complaintDAO = new ComplaintDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        System.out.println("[ComplaintDetailsServlet] SESSION USER = " + user);
        System.out.println("[ComplaintDetailsServlet] ROLE = " + (user != null ? user.getRole() : "null"));
        
        if (user == null || user.getRole() == null || !"ADMIN".equalsIgnoreCase(user.getRole().trim())) {
            System.out.println("[ComplaintDetailsServlet] AUTH FAILED - Redirecting to login");
            response.sendRedirect("../../login.jsp");
            return;
        }
        System.out.println("[ComplaintDetailsServlet] AUTH SUCCESS - Loading complaint details");

        String idParam = request.getParameter("id");
        if (idParam == null) {
            response.sendRedirect(request.getContextPath() + "/admin/complaints");
            return;
        }

        try {
            int id = Integer.parseInt(idParam);
            Complaint complaint = complaintDAO.findById(id);
            if (complaint == null) {
                response.sendRedirect(request.getContextPath() + "/admin/complaints");
                return;
            }
            request.setAttribute("complaint", complaint);
            request.setAttribute("staffUsers", userDAO.findStaffUsers());
        } catch (NumberFormatException | SQLException e) {
            response.sendRedirect(request.getContextPath() + "/admin/complaints");
            return;
        }

        request.getRequestDispatcher("/WEB-INF/views/admin/complaint-details.jsp").forward(request, response);
    }

    @Override
    public void init() throws ServletException {
        super.init();
        System.out.println("[ComplaintDetailsServlet] init - starting");
    }
}
