<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="com.ocms.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    List<User> allUsers = (List<User>) request.getAttribute("allUsers");
    Map<Integer, Integer> complaintCounts = (Map<Integer, Integer>) request.getAttribute("complaintCounts");
    String searchQuery = request.getAttribute("searchQuery") == null ? "" : (String) request.getAttribute("searchQuery");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Users - Admin</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>
    <%@ include file="/WEB-INF/views/admin/_sidebar.jspf" %>
    <div class="centered-container">
        <main>
            <header class="topbar" style="margin-top:18px;">
                <strong>Users</strong>
                <div>
                    <form method="get" action="" style="display:flex;flex-wrap:wrap;gap:10px;align-items:center">
                        <input type="search" name="q" placeholder="Search users by name, email or role" value="<%= searchQuery %>">
                        <button class="btn secondary" type="submit">Search</button>
                    </form>
                </div>
            </header>

            <section class="panel">
                <table>
                    <thead>
                        <tr>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Role</th>
                            <th>Organization ID</th>
                            <th>Complaint Count</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (allUsers != null && !allUsers.isEmpty()) {
                            for (User u : allUsers) {
                                int totalComplaints = complaintCounts != null && complaintCounts.containsKey(u.getId()) ? complaintCounts.get(u.getId()) : 0;
                        %>
                            <tr>
                                <td><%= u.getName() %></td>
                                <td><%= u.getEmail() %></td>
                                <td><span class="badge"><%= u.getRole() %></span></td>
                                <td><%= u.getOrganizationId() %></td>
                                <td><%= totalComplaints %></td>
                            </tr>
                        <%  }
                        } else { %>
                            <tr><td colspan="5">No users found.</td></tr>
                        <% } %>
                    </tbody>
                </table>
            </section>
        </main>
    </div>
</body>
</html>
