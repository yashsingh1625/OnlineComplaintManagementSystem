<%@ page import="java.util.List" %>
<%@ page import="com.ocms.model.Complaint" %>
<%@ page import="com.ocms.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    List<Complaint> recentComplaints = (List<Complaint>) request.getAttribute("recentComplaints");
    User currentUser = (User) session.getAttribute("user");
    int submitted = request.getAttribute("submittedCount") == null ? 0 : (Integer) request.getAttribute("submittedCount");
    int inProgress = request.getAttribute("progressCount") == null ? 0 : (Integer) request.getAttribute("progressCount");
    int resolved = request.getAttribute("resolvedCount") == null ? 0 : (Integer) request.getAttribute("resolvedCount");
    int rejected = request.getAttribute("rejectedCount") == null ? 0 : (Integer) request.getAttribute("rejectedCount");
    int totalComplaints = submitted + inProgress + resolved + rejected;
    int userCount = request.getAttribute("userCount") == null ? 0 : (Integer) request.getAttribute("userCount");
    int staffCount = request.getAttribute("staffCount") == null ? 0 : (Integer) request.getAttribute("staffCount");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - OCMS</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>
    <%@ include file="/WEB-INF/views/admin/_sidebar.jspf" %>
    <div class="centered-container">
        <main>
            <header class="topbar">
                <div>
                    <strong>Admin Dashboard</strong>
                </div>
                <div style="display:flex;gap:12px;align-items:center">
                    <div style="text-align:right">
                        <div style="font-weight:700;color:var(--dark)"><%= currentUser != null ? currentUser.getName() : "Administrator" %></div>
                        <div style="font-size:12px;color:rgba(15,23,42,0.6)">Admin overview</div>
                    </div>
                    <a class="btn secondary" href="<%= request.getContextPath() %>/logout">Logout</a>
                </div>
            </header>

            <% if (request.getAttribute("error") != null) { %>
                <p class="message error"><%= request.getAttribute("error") %></p>
            <% } %>
            <% if ("true".equals(request.getParameter("updated"))) { %>
                <p class="message success">Complaint updated successfully.</p>
            <% } %>

            <section class="metric-grid" style="margin-top:18px">
                <article>
                    <span>Total Complaints</span>
                    <strong><%= totalComplaints %></strong>
                </article>
                <article>
                    <span>Pending</span>
                    <strong><%= submitted %></strong>
                </article>
                <article>
                    <span>In Progress</span>
                    <strong><%= inProgress %></strong>
                </article>
                <article>
                    <span>Resolved</span>
                    <strong><%= resolved %></strong>
                </article>
                <article>
                    <span>Total Users</span>
                    <strong><%= userCount %></strong>
                </article>
                <article>
                    <span>Total Staff</span>
                    <strong><%= staffCount %></strong>
                </article>
                <article>
                    <span>Rejected</span>
                    <strong><%= rejected %></strong>
                </article>
            </section>

            <section class="panel" style="margin-top:18px">
                <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:12px">
                    <h2 style="margin:0">Latest complaints</h2>
                    <a class="btn secondary" href="<%= request.getContextPath() %>/admin/complaints">Open complaints list</a>
                </div>
                <table>
                    <thead>
                        <tr>
                            <th>Tracking ID</th>
                            <th>Title</th>
                            <th>User</th>
                            <th>Status</th>
                            <th>Created</th>
                            <th></th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (recentComplaints != null && !recentComplaints.isEmpty()) {
                            for (Complaint complaint : recentComplaints) {
                        %>
                        <tr>
                            <td><%= complaint.getComplaintCode() %></td>
                            <td><%= complaint.getTitle() %></td>
                            <td><%= complaint.getUserName() %></td>
                            <td><span class="badge status-<%= complaint.getStatus() %>"><%= complaint.getStatus() %></span></td>
                            <td><%= complaint.getCreatedAt() %></td>
                            <td><a class="btn secondary" href="<%= request.getContextPath() %>/admin/complaints/manage?id=<%= complaint.getId() %>">View</a></td>
                        </tr>
                        <%   }
                        } else { %>
                        <tr>
                            <td colspan="6">No recent complaints available.</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </section>
        </main>
    </div>
</body>
</html>
