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
import java.util.ArrayList;
import java.util.List;

public class AdminDashboardServlet extends HttpServlet {
    private final ComplaintDAO complaintDAO = new ComplaintDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        System.out.println("[AdminDashboardServlet] SESSION USER = " + user);
        System.out.println("[AdminDashboardServlet] ROLE = " + (user != null ? user.getRole() : "null"));
        
        if (user == null || user.getRole() == null || !"ADMIN".equalsIgnoreCase(user.getRole().trim())) {
            System.out.println("[AdminDashboardServlet] AUTH FAILED - Redirecting to login");
            response.sendRedirect("../login.jsp");
            return;
        }
        System.out.println("[AdminDashboardServlet] AUTH SUCCESS - Loading dashboard");

        try {
            List<Complaint> complaints = complaintDAO.findAll(null, null);
            List<Complaint> recentComplaints = new ArrayList<>();
            for (int i = 0; i < Math.min(5, complaints.size()); i++) {
                recentComplaints.add(complaints.get(i));
            }

            request.setAttribute("recentComplaints", recentComplaints);
            request.setAttribute("userCount", userDAO.countByRole("USER"));
            request.setAttribute("staffCount", userDAO.countByRole("STAFF"));
            request.setAttribute("submittedCount", complaintDAO.countByStatus("SUBMITTED"));
            request.setAttribute("progressCount", complaintDAO.countByStatus("IN_PROGRESS"));
            request.setAttribute("resolvedCount", complaintDAO.countByStatus("RESOLVED"));
            request.setAttribute("rejectedCount", complaintDAO.countByStatus("REJECTED"));
        } catch (SQLException exception) {
            request.setAttribute("error", "Admin data could not be loaded.");
        }

        request.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        System.out.println("[AdminDashboardServlet-POST] SESSION USER = " + user);
        System.out.println("[AdminDashboardServlet-POST] ROLE = " + (user != null ? user.getRole() : "null"));
        
        if (user == null || user.getRole() == null || !"ADMIN".equalsIgnoreCase(user.getRole().trim())) {
            System.out.println("[AdminDashboardServlet-POST] AUTH FAILED - Redirecting to login");
            response.sendRedirect("../login.jsp");
            return;
        }
        System.out.println("[AdminDashboardServlet-POST] AUTH SUCCESS - Processing complaint update");
        int complaintId = Integer.parseInt(request.getParameter("complaintId"));
        int assignedTo = Integer.parseInt(request.getParameter("assignedTo"));
        String status = request.getParameter("status");
        String adminRemark = request.getParameter("adminRemark");
        String resolutionNote = request.getParameter("resolutionNote");

        try {
            complaintDAO.updateAdminAction(complaintId, status, assignedTo, adminRemark, resolutionNote);
            response.sendRedirect("dashboard?updated=true");
        } catch (SQLException exception) {
            request.setAttribute("error", "Complaint update failed.");
            doGet(request, response);
        }
    }

    @Override
    public void init() throws ServletException {
        super.init();
        System.out.println("[AdminDashboardServlet] init - starting");
    }
}
