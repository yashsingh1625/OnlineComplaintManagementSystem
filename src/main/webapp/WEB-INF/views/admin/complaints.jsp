<%@ page import="java.util.List" %>
<%@ page import="com.ocms.model.Complaint" %>
<%@ page import="com.ocms.model.Organization" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    List<Complaint> complaints = (List<Complaint>) request.getAttribute("complaints");
    List<Organization> organizations = (List<Organization>) request.getAttribute("organizations");
    String searchQuery = request.getAttribute("searchQuery") == null ? "" : (String) request.getAttribute("searchQuery");
    String selectedStatus = request.getAttribute("selectedStatus") == null ? "" : (String) request.getAttribute("selectedStatus");
    String selectedPriority = request.getAttribute("selectedPriority") == null ? "" : (String) request.getAttribute("selectedPriority");
    String selectedOrganizationId = request.getAttribute("selectedOrganizationId") == null ? "" : (String) request.getAttribute("selectedOrganizationId");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complaints - Admin</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>
    <%@ include file="/WEB-INF/views/admin/_sidebar.jspf" %>
    <div class="centered-container">
        <main>
            <header class="topbar" style="margin-top:18px;">
                <strong>Complaints</strong>
                <div>
                    <form method="get" action="" style="display:flex;flex-wrap:wrap;gap:10px;align-items:center">
                        <input type="search" name="q" placeholder="Search by complaint, user, or department" value="<%= searchQuery %>">
                        <select name="status">
                            <option value="" <%= selectedStatus.isBlank() ? "selected" : "" %>>All statuses</option>
                            <option value="SUBMITTED" <%= "SUBMITTED".equals(selectedStatus) ? "selected" : "" %>>Submitted</option>
                            <option value="IN_PROGRESS" <%= "IN_PROGRESS".equals(selectedStatus) ? "selected" : "" %>>In Progress</option>
                            <option value="RESOLVED" <%= "RESOLVED".equals(selectedStatus) ? "selected" : "" %>>Resolved</option>
                            <option value="REJECTED" <%= "REJECTED".equals(selectedStatus) ? "selected" : "" %>>Rejected</option>
                        </select>
                        <select name="priority">
                            <option value="" <%= selectedPriority.isBlank() ? "selected" : "" %>>All priorities</option>
                            <option value="LOW" <%= "LOW".equals(selectedPriority) ? "selected" : "" %>>Low</option>
                            <option value="MEDIUM" <%= "MEDIUM".equals(selectedPriority) ? "selected" : "" %>>Medium</option>
                            <option value="HIGH" <%= "HIGH".equals(selectedPriority) ? "selected" : "" %>>High</option>
                        </select>
                        <select name="organizationId">
                            <option value="" <%= selectedOrganizationId.isBlank() ? "selected" : "" %>>All departments</option>
                            <% if (organizations != null) {
                                for (Organization org : organizations) { %>
                                    <option value="<%= org.getId() %>" <%= String.valueOf(org.getId()).equals(selectedOrganizationId) ? "selected" : "" %>><%= org.getName() %></option>
                            <%  }
                            } %>
                        </select>
                        <button class="btn secondary" type="submit">Filter</button>
                    </form>
                </div>
            </header>

            <section class="panel">
                <table>
                    <thead>
                        <tr>
                            <th>Tracking ID</th>
                            <th>Title</th>
                            <th>User</th>
                            <th>Department</th>
                            <th>Priority</th>
                            <th>Status</th>
                            <th>Assigned To</th>
                            <th>Created Date</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (complaints != null && !complaints.isEmpty()) {
                            int currentPage = request.getAttribute("page") == null ? 1 : (Integer) request.getAttribute("page");
                            int currentPageSize = request.getAttribute("pageSize") == null ? 20 : (Integer) request.getAttribute("pageSize");
                            int start = (currentPage - 1) * currentPageSize;
                            int end = Math.min(start + currentPageSize, complaints.size());
                            for (int i = start; i < end; i++) {
                                Complaint c = complaints.get(i);
                        %>
                            <tr>
                                <td><%= c.getComplaintCode() %></td>
                                <td><%= c.getTitle() %></td>
                                <td><%= c.getUserName() %></td>
                                <td><%= c.getOrganizationName() %></td>
                                <td><span class="priority priority-<%= c.getPriority() %>"><%= c.getPriority() %></span></td>
                                <td><span class="badge status-<%= c.getStatus() %>"><%= c.getStatus() %></span></td>
                                <td><%= c.getAssignedToName() == null ? "Not assigned" : c.getAssignedToName() %></td>
                                <td><%= c.getCreatedAt() %></td>
                                <td><a class="btn secondary" href="<%= request.getContextPath() %>/admin/complaints/manage?id=<%= c.getId() %>">View</a></td>
                            </tr>
                        <%    }
                        } else { %>
                            <tr><td colspan="9">No complaints found.</td></tr>
                        <% } %>
                    </tbody>
                </table>

                <div style="margin-top:12px;display:flex;justify-content:flex-end;gap:8px">
                          <% int total = request.getAttribute("totalCount") == null ? 0 : (Integer) request.getAttribute("totalCount");
                              int displayPage = request.getAttribute("page") == null ? 1 : (Integer) request.getAttribute("page");
                              int pageSize = request.getAttribute("pageSize") == null ? 20 : (Integer) request.getAttribute("pageSize");
                              int pages = total == 0 ? 1 : (total + pageSize - 1) / pageSize;
                    %>
                    <span style="align-self:center;color:rgba(15,23,42,0.6)">Page <%= displayPage %> of <%= pages %></span>
                </div>
            </section>
        </main>
    </div>
</body>
</html>

