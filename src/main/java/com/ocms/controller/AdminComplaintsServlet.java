package com.ocms.controller;

import com.ocms.dao.ComplaintDAO;
import com.ocms.dao.OrganizationDAO;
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

public class AdminComplaintsServlet extends HttpServlet {
    private final ComplaintDAO complaintDAO = new ComplaintDAO();
    private final OrganizationDAO organizationDAO = new OrganizationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        System.out.println("[AdminComplaintsServlet] SESSION USER = " + user);
        System.out.println("[AdminComplaintsServlet] ROLE = " + (user != null ? user.getRole() : "null"));
        
        if (user == null || user.getRole() == null || !"ADMIN".equalsIgnoreCase(user.getRole().trim())) {
            System.out.println("[AdminComplaintsServlet] AUTH FAILED - Redirecting to login");
            response.sendRedirect("../login.jsp");
            return;
        }
        System.out.println("[AdminComplaintsServlet] AUTH SUCCESS - Loading complaints");

        try {
            String searchQuery = request.getParameter("q");
            String status = request.getParameter("status");
            String priority = request.getParameter("priority");
            String organizationId = request.getParameter("organizationId");

            List<Complaint> complaints = complaintDAO.findAll(status, organizationId);
            List<Complaint> filteredComplaints = new ArrayList<>();
            String normalizedQuery = searchQuery == null ? "" : searchQuery.trim().toLowerCase();

            for (Complaint complaint : complaints) {
                if (priority != null && !priority.isBlank() && !priority.equals(complaint.getPriority())) {
                    continue;
                }
                if (!normalizedQuery.isBlank()) {
                    boolean matches = complaint.getComplaintCode().toLowerCase().contains(normalizedQuery)
                            || complaint.getTitle().toLowerCase().contains(normalizedQuery)
                            || complaint.getUserName().toLowerCase().contains(normalizedQuery)
                            || complaint.getOrganizationName().toLowerCase().contains(normalizedQuery);
                    if (!matches) {
                        continue;
                    }
                }
                filteredComplaints.add(complaint);
            }

            request.setAttribute("complaints", filteredComplaints);
            request.setAttribute("organizations", organizationDAO.findAll());
            request.setAttribute("searchQuery", searchQuery == null ? "" : searchQuery);
            request.setAttribute("selectedStatus", status == null ? "" : status);
            request.setAttribute("selectedPriority", priority == null ? "" : priority);
            request.setAttribute("selectedOrganizationId", organizationId == null ? "" : organizationId);

            int page = 1;
            try { page = Integer.parseInt(request.getParameter("page")); } catch (Exception ignored) {}
            int pageSize = 20;
            request.setAttribute("page", page);
            request.setAttribute("pageSize", pageSize);
            request.setAttribute("totalCount", filteredComplaints.size());

        } catch (SQLException exception) {
            request.setAttribute("error", "Could not load complaints.");
        }

        request.getRequestDispatcher("/WEB-INF/views/admin/complaints.jsp").forward(request, response);
    }

    @Override
    public void init() throws ServletException {
        super.init();
        System.out.println("[AdminComplaintsServlet] init - starting");
    }
}
