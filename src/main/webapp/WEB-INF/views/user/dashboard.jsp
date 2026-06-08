<%@ page import="java.util.List" %>
<%@ page import="com.ocms.model.Complaint" %>
<%@ page import="com.ocms.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    User user = (User) session.getAttribute("user");
    List<Complaint> complaints = (List<Complaint>) request.getAttribute("complaints");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Dashboard - OCMS</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body>
    <main class="dashboard">
        <nav class="topbar">
            <strong>OCMS</strong>
            <div>
                <a href="submit-complaint">New Complaint</a>
                <a href="<%= request.getContextPath() %>/track">Track</a>
                <a href="../logout">Logout</a>
            </div>
        </nav>

        <section class="panel">
            <div style="display:flex;justify-content:space-between;align-items:center">
                <h1 style="margin:0">Welcome, <%= user.getName() %></h1>
                <div class="quick-row">
                    <a class="btn primary" href="submit-complaint">New Complaint</a>
                    <a class="btn secondary" href="<%= request.getContextPath() %>/track">Track</a>
                </div>
            </div>
            <% if (request.getParameter("created") != null) { %>
                <p class="message success">Complaint submitted. Tracking ID: <%= request.getParameter("created") %></p>
            <% } %>

            <h2 style="margin-top:18px">Your Complaints</h2>
            <div class="complaint-list">
                <% if (complaints != null && !complaints.isEmpty()) {
                    for (Complaint complaint : complaints) { %>
                        <article class="complaint-card">
                            <div class="complaint-main">
                                <div class="complaint-head">
                                    <div>
                                        <span class="ticket"><%= complaint.getComplaintCode() %></span>
                                        <h3 style="margin:6px 0 0"><%= complaint.getTitle() %></h3>
                                    </div>
                                    <div style="display:flex;flex-direction:column;align-items:flex-end;gap:8px">
                                        <span class="badge status-<%= complaint.getStatus() %>"><%= complaint.getStatus() %></span>
                                        <span class="priority priority-<%= complaint.getPriority() %>"><%= complaint.getPriority() %></span>
                                    </div>
                                </div>
                                <p style="margin-top:10px"><%= complaint.getDescription() %></p>
                                <div class="meta-grid" style="margin-top:12px">
                                    <span><strong>Assigned:</strong> <%= complaint.getAssignedToName() == null ? "Pending" : complaint.getAssignedToName() %></span>
                                    <span><strong>Created:</strong> <%= complaint.getCreatedAt() != null ? complaint.getCreatedAt() : "-" %></span>
                                </div>
                            </div>
                            <div style="display:flex;flex-direction:column;gap:8px;align-items:flex-end">
                                <a href="<%= request.getContextPath() %>/track?code=<%= complaint.getComplaintCode() %>" class="btn secondary">View</a>
                            </div>
                        </article>
                <%  }
                } else { %>
                    <section class="panel"><h2>No complaints submitted yet.</h2><p>Use the New Complaint button to create one.</p></section>
                <% } %>
            </div>
        </section>
    </main>
</body>
</html>
