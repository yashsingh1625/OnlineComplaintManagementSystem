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

@WebServlet("/worker/dashboard")
public class WorkerDashboardServlet extends HttpServlet {

    private final ComplaintDAO complaintDAO = new ComplaintDAO();

    @Override
    public void init() throws ServletException {
        super.init();
        System.out.println("[WorkerDashboardServlet] init - starting");
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");

        if (user == null || !"STAFF".equals(user.getRole())) {
            response.sendRedirect("../login.jsp");
            return;
        }

        try {
            request.setAttribute("user", user);
            request.setAttribute(
                    "complaints",
                    complaintDAO.findAssignedTo(user.getId())
            );
        } catch (SQLException exception) {
            request.setAttribute("user", user);
            request.setAttribute(
                    "error",
                    "Assigned complaints could not be loaded."
            );
        }

        request.getRequestDispatcher(
                "/WEB-INF/views/worker/dashboard.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");

        if (user == null || !"STAFF".equals(user.getRole())) {
            response.sendRedirect("../login.jsp");
            return;
        }

        int complaintId =
                Integer.parseInt(request.getParameter("complaintId"));

        String status =
                request.getParameter("status");

        String resolutionNote =
                request.getParameter("resolutionNote");

        try {
            complaintDAO.updateWorkerAction(
                    complaintId,
                    user.getId(),
                    status,
                    resolutionNote
            );

            response.sendRedirect("dashboard?updated=true");

        } catch (SQLException exception) {

            request.setAttribute(
                    "error",
                    "Complaint update failed."
            );

            doGet(request, response);
        }
    }
}