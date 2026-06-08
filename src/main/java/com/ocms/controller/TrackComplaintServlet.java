package com.ocms.controller;

import com.ocms.dao.ComplaintDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/track")
public class TrackComplaintServlet extends HttpServlet {
    private final ComplaintDAO complaintDAO = new ComplaintDAO();

    @Override
    public void init() throws ServletException {
        super.init();
        System.out.println("[TrackComplaintServlet] init - starting");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String code = request.getParameter("code");
        if (code != null && !code.isBlank()) {
            try {
                request.setAttribute("complaint", complaintDAO.findByCode(code.trim()));
            } catch (SQLException exception) {
                request.setAttribute("error", "Unable to track complaint.");
            }
        }
        request.getRequestDispatcher("/WEB-INF/views/user/track-complaint.jsp").forward(request, response);
    }
}

