package com.ocms.controller;

import com.ocms.dao.ComplaintDAO;
import com.ocms.dao.OrganizationDAO;
import com.ocms.model.Complaint;
import com.ocms.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.time.format.DateTimeFormatter;
import java.time.LocalDateTime;

@WebServlet("/user/submit-complaint")
public class SubmitComplaintServlet extends HttpServlet {
    private final ComplaintDAO complaintDAO = new ComplaintDAO();
    private final OrganizationDAO organizationDAO = new OrganizationDAO();

    @Override
    public void init() throws ServletException {
        super.init();
        System.out.println("[SubmitComplaintServlet] init - starting");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (request.getSession().getAttribute("user") == null) {
            response.sendRedirect("../login.jsp");
            return;
        }
        loadFormData(request);
        request.getRequestDispatcher("/WEB-INF/views/user/submit-complaint.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect("../login.jsp");
            return;
        }

        Complaint complaint = new Complaint();
        complaint.setComplaintCode("CMP" + LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss")));
        complaint.setUserId(user.getId());
        complaint.setOrganizationId(Integer.parseInt(request.getParameter("organizationId")));
        complaint.setCategoryId(Integer.parseInt(request.getParameter("categoryId")));
        complaint.setTitle(request.getParameter("title"));
        complaint.setDescription(request.getParameter("description"));
        complaint.setLocation(request.getParameter("location"));
        complaint.setContactMethod(request.getParameter("contactMethod"));
        complaint.setPriority(request.getParameter("priority"));

        try {
            complaintDAO.createComplaint(complaint);
            response.sendRedirect("dashboard?created=" + complaint.getComplaintCode());
        } catch (SQLException exception) {
            loadFormData(request);
            request.setAttribute("error", "Complaint could not be submitted.");
            request.getRequestDispatcher("/WEB-INF/views/user/submit-complaint.jsp").forward(request, response);
        }
    }

    private void loadFormData(HttpServletRequest request) {
        try {
            request.setAttribute("organizations", organizationDAO.findAll());
            request.setAttribute("categories", organizationDAO.findCategories());
        } catch (SQLException exception) {
            request.setAttribute("error", "Complaint form data could not be loaded.");
        }
    }
}
