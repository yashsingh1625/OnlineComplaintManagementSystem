<%@ page import="java.util.List" %>
<%@ page import="com.ocms.model.Complaint" %>
<%@ page import="com.ocms.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
User user = (User) request.getAttribute("user");
List<Complaint> complaints =
        (List<Complaint>) request.getAttribute("complaints");
%>

<main class="dashboard">
    <nav class="topbar">
        <strong>OCMS Worker</strong>
        <div>
            <a href="<%= request.getContextPath() %>/track">Track</a>
            <a href="../logout">Logout</a>
        </div>
    </nav>

    <section class="admin-hero">
        <div>
            <span class="eyebrow">Assigned complaint desk</span>
            <h1>Welcome, <%= user.getName() %></h1>
            <p>Handle assigned complaints. Update status and add resolution notes.</p>
        </div>
    </section>

    <% if (request.getAttribute("error") != null) { %>
        <p class="message error"><%= request.getAttribute("error") %></p>
    <% } %>

    <% if ("true".equals(request.getParameter("updated"))) { %>
        <p class="message success">Complaint updated successfully.</p>
    <% } %>

    <section class="complaint-list">
        <% if (complaints != null && !complaints.isEmpty()) {
            for (Complaint complaint : complaints) { %>

                <article class="complaint-card">
                    <div>
                        <div style="display:flex;justify-content:space-between;align-items:flex-start">
                            <div>
                                <span class="ticket"><%= complaint.getComplaintCode() %></span>

                                <h3 style="margin:6px 0">
                                    <%= complaint.getTitle() %>
                                </h3>

                                <div style="color:var(--muted);margin-top:6px">
                                    <strong>User:</strong> <%= complaint.getUserName() %>
                                    •
                                    <strong>Org:</strong> <%= complaint.getOrganizationName() %>
                                </div>
                            </div>

                            <div style="display:flex;flex-direction:column;align-items:flex-end;gap:8px">
                                <span class="badge status-<%= complaint.getStatus() %>">
                                    <%= complaint.getStatus() %>
                                </span>

                                <span class="priority priority-<%= complaint.getPriority() %>">
                                    <%= complaint.getPriority() %>
                                </span>
                            </div>
                        </div>

                        <p style="margin-top:12px;color:var(--muted)">
                            <%= complaint.getDescription() %>
                        </p>

                        <% if (complaint.getAdminRemark() != null
                                && !complaint.getAdminRemark().isBlank()) { %>

                            <p class="note">
                                <strong>Admin instruction:</strong>
                                <%= complaint.getAdminRemark() %>
                            </p>

                        <% } %>
                    </div>

                    <form class="action-panel" method="post" action="dashboard">
                        <input type="hidden"
                               name="complaintId"
                               value="<%= complaint.getId() %>">

                        <label>
                            Work Status

                            <select name="status">
                                <option value="IN_PROGRESS"
                                    <%= "IN_PROGRESS".equals(complaint.getStatus()) ? "selected" : "" %>>
                                    In Progress
                                </option>

                                <option value="RESOLVED"
                                    <%= "RESOLVED".equals(complaint.getStatus()) ? "selected" : "" %>>
                                    Resolved
                                </option>

                                <option value="REJECTED"
                                    <%= "REJECTED".equals(complaint.getStatus()) ? "selected" : "" %>>
                                    Rejected
                                </option>
                            </select>
                        </label>

                        <textarea name="resolutionNote"
                                  rows="5"
                                  placeholder="Write work update or final resolution"><%= complaint.getResolutionNote() == null ? "" : complaint.getResolutionNote() %></textarea>

                        <button class="btn primary" type="submit">
                            Save Update
                        </button>
                    </form>
                </article>

        <%  }
           } else { %>

            <section class="panel">
                <h2>No assigned complaints</h2>
                <p>Admin has not assigned any complaints to you yet.</p>
            </section>

        <% } %>
    </section>
</main>