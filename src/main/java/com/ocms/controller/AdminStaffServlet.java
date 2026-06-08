package com.ocms.controller;

import com.ocms.dao.ComplaintDAO;
import com.ocms.dao.OrganizationDAO;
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
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class AdminStaffServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();
    private final OrganizationDAO organizationDAO = new OrganizationDAO();
    private final ComplaintDAO complaintDAO = new ComplaintDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        System.out.println("[AdminStaffServlet] SESSION USER = " + user);
        System.out.println("[AdminStaffServlet] ROLE = " + (user != null ? user.getRole() : "null"));
        
        if (user == null || user.getRole() == null || !"ADMIN".equalsIgnoreCase(user.getRole().trim())) {
            System.out.println("[AdminStaffServlet] AUTH FAILED - Redirecting to login");
            response.sendRedirect("../login.jsp");
            return;
        }
        System.out.println("[AdminStaffServlet] AUTH SUCCESS - Loading staff");

        try {
            String searchQuery = request.getParameter("q");
            List<User> staff = userDAO.findStaffUsers();
            List<Complaint> complaints = complaintDAO.findAll(null, null);

            Map<Integer, Integer> assignedCounts = new HashMap<>();
            for (Complaint complaint : complaints) {
                if (complaint.getAssignedTo() > 0) {
                    assignedCounts.merge(complaint.getAssignedTo(), 1, Integer::sum);
                }
            }

            List<User> filteredStaff = new ArrayList<>();
            String normalizedQuery = searchQuery == null ? "" : searchQuery.trim().toLowerCase();
            for (User staffMember : staff) {
                if (normalizedQuery.isBlank()
                        || staffMember.getName().toLowerCase().contains(normalizedQuery)
                        || staffMember.getEmail().toLowerCase().contains(normalizedQuery)
                        || String.valueOf(staffMember.getOrganizationId()).contains(normalizedQuery)) {
                    filteredStaff.add(staffMember);
                }
            }

            request.setAttribute("staffUsers", filteredStaff);
            request.setAttribute("assignedCounts", assignedCounts);
            request.setAttribute("searchQuery", searchQuery == null ? "" : searchQuery);
            request.setAttribute("organizations", organizationDAO.findAll());

            int page = 1;
            try { page = Integer.parseInt(request.getParameter("page")); } catch (Exception ignored) {}
            int pageSize = 20;
            request.setAttribute("page", page);
            request.setAttribute("pageSize", pageSize);
            request.setAttribute("totalCount", filteredStaff.size());
        } catch (SQLException exception) {
            request.setAttribute("error", "Could not load staff.");
        }

        request.getRequestDispatcher("/WEB-INF/views/admin/staff.jsp").forward(request, response);
    }

    @Override
    public void init() throws ServletException {
        super.init();
        System.out.println("[AdminStaffServlet] init - starting");
    }
}
