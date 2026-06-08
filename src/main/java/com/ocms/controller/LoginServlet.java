package com.ocms.controller;

import com.ocms.dao.UserDAO;
import com.ocms.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            User user = userDAO.login(email, password);
            if (user == null) {
                request.setAttribute("error", "Invalid email, password, or role.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }

            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            if ("ADMIN".equals(user.getRole())) {
                response.sendRedirect("admin/dashboard");
            } else if ("STAFF".equals(user.getRole())) {
                response.sendRedirect("worker/dashboard");
            } else {
                response.sendRedirect("user/dashboard");
            }
        } catch (SQLException exception) {
            request.setAttribute("error", "Database connection failed.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }

    @Override
    public void init() throws ServletException {
        super.init();
        System.out.println("[LoginServlet] init - starting");
    }
}
