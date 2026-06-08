<%@ page import="java.util.List" %>
<%@ page import="com.ocms.model.Complaint" %>
<%@ page import="com.ocms.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    Complaint complaint = (Complaint) request.getAttribute("complaint");
    List<User> staffUsers = (List<User>) request.getAttribute("staffUsers");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complaint Details</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>
    <%@ include file="/WEB-INF/views/admin/_sidebar.jspf" %>
    <div class="centered-container">
        <main>
            <header class="topbar" style="margin-top:18px;display:flex;justify-content:space-between;align-items:center;gap:12px;">
                <div>
                    <strong>Complaint Details</strong>
                    <div style="font-size:13px;color:rgba(15,23,42,0.7);margin-top:4px">Review and update this complaint from a dedicated admin page.</div>
                </div>
                <a class="btn secondary" href="<%= request.getContextPath() %>/admin/complaints">Back to complaints</a>
            </header>

            <section class="panel" style="margin-top:18px">
                <% if (complaint != null) { %>
                    <div style="display:flex;justify-content:space-between;flex-wrap:wrap;gap:18px;">
                        <div>
                            <h3 style="margin:0"><%= complaint.getTitle() %></h3>
                            <div class="ticket" style="margin-top:8px"><%= complaint.getComplaintCode() %></div>
                        </div>
                        <div style="color:rgba(15,23,42,0.7);text-align:right;min-width:220px;">
                            <div><strong>Status</strong><br><span class="badge status-<%= complaint.getStatus() %>"><%= complaint.getStatus() %></span></div>
                            <div style="margin-top:10px"><strong>Created</strong><br><%= complaint.getCreatedAt() %></div>
                        </div>
                    </div>

                    <div style="display:grid;grid-template-columns:1fr 320px;gap:18px;margin-top:24px">
                        <div>
                            <div style="margin-bottom:20px">
                                <p><strong>Description</strong></p>
                                <p style="color:rgba(15,23,42,0.8);line-height:1.6"><%= complaint.getDescription() %></p>
                            </div>
                            <div style="display:grid;gap:10px">
                                <div><strong>User</strong><br><%= complaint.getUserName() %></div>
                                <div><strong>Department</strong><br><%= complaint.getOrganizationName() %></div>
                                <div><strong>Priority</strong><br><span class="priority priority-<%= complaint.getPriority() %>"><%= complaint.getPriority() %></span></div>
                                <div><strong>Assigned To</strong><br><%= complaint.getAssignedToName() == null ? "Not assigned" : complaint.getAssignedToName() %></div>
                            </div>
                        </div>
                        <div style="display:grid;gap:12px">
                            <div class="note"><strong>Admin remark</strong><br><%= complaint.getAdminRemark() == null ? "No admin remark yet." : complaint.getAdminRemark() %></div>
                            <div class="note"><strong>Resolution note</strong><br><%= complaint.getResolutionNote() == null ? "No resolution recorded." : complaint.getResolutionNote() %></div>
                        </div>
                    </div>

                    <form method="post" action="<%= request.getContextPath() %>/admin/dashboard" style="margin-top:24px;display:grid;gap:14px;">
                        <input type="hidden" name="complaintId" value="<%= complaint.getId() %>">
                        <label>
                            Assign resolver
                            <select name="assignedTo">
                                <option value="0" <%= complaint.getAssignedTo() == 0 ? "selected" : "" %>>Unassigned</option>
                                <% if (staffUsers != null) {
                                    for (User staff : staffUsers) { %>
                                        <option value="<%= staff.getId() %>" <%= staff.getId() == complaint.getAssignedTo() ? "selected" : "" %>><%= staff.getName() %></option>
                                <%  }
                                } %>
                            </select>
                        </label>
                        <label>
                            Status
                            <select name="status">
                                <option value="SUBMITTED" <%= "SUBMITTED".equals(complaint.getStatus()) ? "selected" : "" %>>Submitted</option>
                                <option value="IN_REVIEW" <%= "IN_REVIEW".equals(complaint.getStatus()) ? "selected" : "" %>>In Review</option>
                                <option value="ASSIGNED" <%= "ASSIGNED".equals(complaint.getStatus()) ? "selected" : "" %>>Assigned</option>
                                <option value="IN_PROGRESS" <%= "IN_PROGRESS".equals(complaint.getStatus()) ? "selected" : "" %>>In Progress</option>
                                <option value="RESOLVED" <%= "RESOLVED".equals(complaint.getStatus()) ? "selected" : "" %>>Resolved</option>
                                <option value="REJECTED" <%= "REJECTED".equals(complaint.getStatus()) ? "selected" : "" %>>Rejected</option>
                            </select>
                        </label>
                        <label>
                            Admin remark
                            <textarea name="adminRemark" rows="4"><%= complaint.getAdminRemark() == null ? "" : complaint.getAdminRemark() %></textarea>
                        </label>
                        <label>
                            Resolution note
                            <textarea name="resolutionNote" rows="4"><%= complaint.getResolutionNote() == null ? "" : complaint.getResolutionNote() %></textarea>
                        </label>
                        <div style="text-align:right"><button class="btn primary" type="submit">Save changes</button></div>
                    </form>
                <% } else { %>
                    <p class="message error">Complaint not found.</p>
                <% } %>
            </section>
        </main>
    </div>
</body>
</html>
