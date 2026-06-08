<%@ page import="com.ocms.model.Complaint" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    Complaint complaint = (Complaint) request.getAttribute("complaint");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Track Complaint - OCMS</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <main class="form-page">
        <section class="auth-form">
            <h1>Track Complaint</h1>
            <form action="<%= request.getContextPath() %>/track" method="get">
                <input type="text" name="code" placeholder="Enter complaint tracking ID" required>
                <button type="submit">Track</button>
            </form>
            <% if (complaint != null) { %>
                <div class="result-box">
                    <h2><%= complaint.getTitle() %></h2>
                    <p><strong>Status:</strong> <span class="badge status-<%= complaint.getStatus() %>"><%= complaint.getStatus() %></span></p>
                    <p><strong>Priority:</strong> <span class="priority priority-<%= complaint.getPriority() %>"><%= complaint.getPriority() %></span></p>
                    <p><strong>Organization:</strong> <%= complaint.getOrganizationName() %></p>
                    <p><strong>Category:</strong> <%= complaint.getCategory() %></p>
                    <p><strong>Assigned To:</strong> <%= complaint.getAssignedToName() == null ? "Not assigned yet" : complaint.getAssignedToName() %></p>
                    <% if (complaint.getAdminRemark() != null) { %>
                        <p><strong>Admin Remark:</strong> <%= complaint.getAdminRemark() %></p>
                    <% } %>
                    <% if (complaint.getResolutionNote() != null) { %>
                        <p><strong>Resolution:</strong> <%= complaint.getResolutionNote() %></p>
                    <% } %>
                    <p><%= complaint.getDescription() %></p>
                </div>
            <% } else if (request.getParameter("code") != null) { %>
                <p class="message error">No complaint found with this ID.</p>
            <% } %>
            <p><a href="login.jsp">Login</a></p>
        </section>
    </main>
</body>
</html>
