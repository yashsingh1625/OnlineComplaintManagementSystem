package com.ocms.controller;

import com.ocms.dao.UserDAO;
import com.ocms.dao.OrganizationDAO;
import com.ocms.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();
    private final OrganizationDAO organizationDAO = new OrganizationDAO();

    @Override
    public void init() throws ServletException {
        super.init();
        System.out.println("[RegisterServlet] init - starting");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        loadOrganizations(request);
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = new User();
        user.setOrganizationId(Integer.parseInt(request.getParameter("organizationId")));
        user.setName(request.getParameter("name"));
        user.setEmail(request.getParameter("email"));
        user.setPassword(request.getParameter("password"));
        user.setRole("USER");

        try {
            if (userDAO.register(user)) {
                response.sendRedirect("login.jsp?registered=true");
                return;
            }
            loadOrganizations(request);
            request.setAttribute("error", "Registration failed. Please try again.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        } catch (SQLException exception) {
            loadOrganizations(request);
            request.setAttribute("error", "Email already exists or database is not connected.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }

    private void loadOrganizations(HttpServletRequest request) {
        try {
            request.setAttribute("organizations", organizationDAO.findAll());
        } catch (SQLException exception) {
            request.setAttribute("organizationsError", "Organizations could not be loaded.");
        }
    }
}
