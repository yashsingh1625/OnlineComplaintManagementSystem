<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="com.ocms.model.User" %>
<%@ page import="com.ocms.model.Organization" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    List<User> staffUsers = (List<User>) request.getAttribute("staffUsers");
    List<Organization> organizations = (List<Organization>) request.getAttribute("organizations");
    Map<Integer, Integer> assignedCounts = (Map<Integer, Integer>) request.getAttribute("assignedCounts");
    String searchQuery = request.getAttribute("searchQuery") == null ? "" : (String) request.getAttribute("searchQuery");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Staff - Admin</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>
    <%@ include file="/WEB-INF/views/admin/_sidebar.jspf" %>
    <div class="centered-container">
        <main>
            <header class="topbar" style="margin-top:18px;">
                <strong>Staff</strong>
                <div style="display:flex;flex-wrap:wrap;gap:10px;align-items:center">
                    <form method="get" action="" style="display:flex;gap:8px;align-items:center">
                        <input type="search" name="q" placeholder="Search staff members" value="<%= searchQuery %>">
                        <button class="btn secondary" type="submit">Search</button>
                    </form>
                    <button class="btn secondary" id="create-staff-btn" type="button">Create Staff</button>
                </div>
            </header>

            <% if ("true".equals(request.getParameter("staffCreated"))) { %>
                <p class="message success">Staff account created successfully.</p>
            <% } else if ("true".equals(request.getParameter("staffError"))) { %>
                <p class="message error">Unable to create staff account. Check email or organization selection.</p>
            <% } else if (request.getAttribute("error") != null) { %>
                <p class="message error"><%= request.getAttribute("error") %></p>
            <% } %>

            <section class="panel">
                <table>
                    <thead>
                        <tr>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Organization ID</th>
                            <th>Assigned Complaints</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (staffUsers != null && !staffUsers.isEmpty()) {
                            for (User s : staffUsers) {
                                int assignedCount = assignedCounts != null && assignedCounts.containsKey(s.getId()) ? assignedCounts.get(s.getId()) : 0;
                        %>
                            <tr>
                                <td><%= s.getName() %></td>
                                <td><%= s.getEmail() %></td>
                                <td><%= s.getOrganizationId() %></td>
                                <td><%= assignedCount %></td>
                            </tr>
                        <%  }
                        } else { %>
                            <tr><td colspan="4">No staff members found.</td></tr>
                        <% } %>
                    </tbody>
                </table>
            </section>

            <section class="panel" id="create-staff-panel" style="display:none;margin-top:12px">
                <h3>Create Staff</h3>
                <form method="post" action="<%= request.getContextPath() %>/admin/create-staff" style="display:grid;grid-template-columns:repeat(2,1fr);gap:12px;margin-top:12px">
                    <input name="name" placeholder="Name" required>
                    <input name="email" type="email" placeholder="Email" required>
                    <input name="password" type="password" placeholder="Password" required>
                    <select name="organizationId" required>
                        <option value="">Select organization</option>
                        <% if (organizations != null) {
                            for (Organization org : organizations) { %>
                                <option value="<%= org.getId() %>"><%= org.getName() %></option>
                        <%  }
                        } %>
                    </select>
                    <div></div>
                    <div style="text-align:right"><button class="btn primary" type="submit">Create Staff</button></div>
                </form>
            </section>

            <script>
                document.getElementById('create-staff-btn').addEventListener('click', function(){
                    var panel = document.getElementById('create-staff-panel');
                    panel.style.display = panel.style.display === 'block' ? 'none' : 'block';
                });
            </script>
        </main>
    </div>
</body>
</html>
