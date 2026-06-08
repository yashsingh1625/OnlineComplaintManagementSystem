package com.ocms.controller;

import com.ocms.dao.ComplaintDAO;
import com.ocms.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/user/dashboard")
public class UserDashboardServlet extends HttpServlet {
    private final ComplaintDAO complaintDAO = new ComplaintDAO();

    @Override
    public void init() throws ServletException {
        super.init();
        System.out.println("[UserDashboardServlet] init - starting");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect("../login.jsp");
            return;
        }

        try {
            request.setAttribute("complaints", complaintDAO.findByUserId(user.getId()));
        } catch (SQLException exception) {
            request.setAttribute("error", "Unable to load complaints.");
        }

        request.getRequestDispatcher("/WEB-INF/views/user/dashboard.jsp").forward(request, response);
    }
}

