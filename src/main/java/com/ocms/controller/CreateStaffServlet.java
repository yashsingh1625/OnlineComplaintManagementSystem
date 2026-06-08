package com.ocms.controller;

import com.ocms.dao.UserDAO;
import com.ocms.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/admin/create-staff")
public class CreateStaffServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User currentUser = (User) request.getSession().getAttribute("user");
        System.out.println("[CreateStaffServlet] SESSION USER = " + currentUser);
        System.out.println("[CreateStaffServlet] ROLE = " + (currentUser != null ? currentUser.getRole() : "null"));
        
        if (currentUser == null || currentUser.getRole() == null || !"ADMIN".equalsIgnoreCase(currentUser.getRole().trim())) {
            System.out.println("[CreateStaffServlet] AUTH FAILED - Redirecting to login");
            response.sendRedirect("../login.jsp");
            return;
        }
        System.out.println("[CreateStaffServlet] AUTH SUCCESS - Creating staff");

        User user = new User();
        try {
            user.setOrganizationId(Integer.parseInt(request.getParameter("organizationId")));
            user.setName(request.getParameter("name"));
            user.setEmail(request.getParameter("email"));
            user.setPassword(request.getParameter("password"));
            user.setRole("STAFF");

            if (userDAO.register(user)) {
                response.sendRedirect(request.getContextPath() + "/admin/staff?staffCreated=true");
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/staff?staffError=true");
            }
        } catch (SQLException | NumberFormatException exception) {
            response.sendRedirect(request.getContextPath() + "/admin/staff?staffError=true");
        }
        }

        @Override
        public void init() throws ServletException {
            super.init();
            System.out.println("[CreateStaffServlet] init - starting");
        }
    }

