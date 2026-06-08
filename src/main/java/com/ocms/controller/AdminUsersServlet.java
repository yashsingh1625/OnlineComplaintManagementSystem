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
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class AdminUsersServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();
    private final ComplaintDAO complaintDAO = new ComplaintDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        System.out.println("[AdminUsersServlet] SESSION USER = " + user);
        System.out.println("[AdminUsersServlet] ROLE = " + (user != null ? user.getRole() : "null"));
        
        if (user == null || user.getRole() == null || !"ADMIN".equalsIgnoreCase(user.getRole().trim())) {
            System.out.println("[AdminUsersServlet] AUTH FAILED - Redirecting to login");
            response.sendRedirect("../login.jsp");
            return;
        }
        System.out.println("[AdminUsersServlet] AUTH SUCCESS - Loading users");

        try {
            String searchQuery = request.getParameter("q");
            List<User> allUsers = userDAO.findAllUsers();
            List<Complaint> complaints = complaintDAO.findAll(null, null);

            Map<Integer, Integer> complaintCounts = new HashMap<>();
            for (Complaint complaint : complaints) {
                complaintCounts.merge(complaint.getUserId(), 1, Integer::sum);
            }

            List<User> filteredUsers = new ArrayList<>();
            String normalizedQuery = searchQuery == null ? "" : searchQuery.trim().toLowerCase();
            for (User account : allUsers) {
                if (normalizedQuery.isBlank()
                        || account.getName().toLowerCase().contains(normalizedQuery)
                        || account.getEmail().toLowerCase().contains(normalizedQuery)
                        || account.getRole().toLowerCase().contains(normalizedQuery)) {
                    filteredUsers.add(account);
                }
            }

            request.setAttribute("allUsers", filteredUsers);
            request.setAttribute("complaintCounts", complaintCounts);
            request.setAttribute("searchQuery", searchQuery == null ? "" : searchQuery);

            int page = 1;
            try { page = Integer.parseInt(request.getParameter("page")); } catch (Exception ignored) {}
            int pageSize = 20;
            request.setAttribute("page", page);
            request.setAttribute("pageSize", pageSize);
            request.setAttribute("totalCount", filteredUsers.size());

        } catch (SQLException exception) {
            request.setAttribute("error", "Could not load users.");
        }

        request.getRequestDispatcher("/WEB-INF/views/admin/users.jsp").forward(request, response);
    }

    @Override
    public void init() throws ServletException {
        super.init();
        System.out.println("[AdminUsersServlet] init - starting");
    }
}
