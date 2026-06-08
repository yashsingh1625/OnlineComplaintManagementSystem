<%@ page import="java.util.List" %>
<%@ page import="com.ocms.model.Organization" %>
<%@ page import="com.ocms.model.ComplaintCategory" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    List<Organization> organizations = (List<Organization>) request.getAttribute("organizations");
    List<ComplaintCategory> categories = (List<ComplaintCategory>) request.getAttribute("categories");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Submit Complaint - OCMS</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body>
    <main class="form-page">
        <div style="max-width:900px;width:100%;">
            <section class="panel" style="padding:22px;">
                <h2 style="margin:0 0 8px;color:var(--dark)">Submit Complaint</h2>
                <p class="muted">Choose the organization and complaint type carefully so the admin can assign it to the right resolver.</p>
                <% if (request.getAttribute("error") != null) { %>
                    <p class="message error"><%= request.getAttribute("error") %></p>
                <% } %>
                <form class="auth-form wide-form" action="submit-complaint" method="post">
                    <div class="form-grid">
                        <label>
                            Organization
                            <select name="organizationId" id="organizationSelect" required>
                                <option value="">Select organization</option>
                                <% if (organizations != null) {
                                    for (Organization organization : organizations) { %>
                                        <option value="<%= organization.getId() %>"><%= organization.getName() %> - <%= organization.getType() %></option>
                                <%  }
                                } %>
                            </select>
                        </label>
                        <label>
                            Complaint Type
                            <select name="categoryId" id="categorySelect" required>
                                <option value="">Select type</option>
                                <% if (categories != null) {
                                    for (ComplaintCategory category : categories) { %>
                                        <option value="<%= category.getId() %>" data-organization="<%= category.getOrganizationId() %>" data-response="<%= category.getResponseTime() %>"><%= category.getName() %> - <%= category.getResponseTime() %></option>
                                <%  }
                                } %>
                            </select>
                        </label>
                        <label>
                            Priority
                            <select name="priority" required>
                                <option value="LOW">Low</option>
                                <option value="MEDIUM" selected>Medium</option>
                                <option value="HIGH">High</option>
                            </select>
                        </label>
                        <label>
                            Preferred Contact
                            <select name="contactMethod" required>
                                <option value="EMAIL">Email</option>
                                <option value="PHONE">Phone</option>
                                <option value="BOTH">Both</option>
                            </select>
                        </label>
                    </div>
                    <label>
                        Title
                        <input type="text" name="title" placeholder="Short title, for example: Room fan not working" required>
                    </label>
                    <label>
                        Location
                        <input type="text" name="location" placeholder="Location / department / room number" required>
                    </label>
                    <label>
                        Description
                        <textarea name="description" rows="6" placeholder="Describe your complaint" required></textarea>
                    </label>
                    <p id="responseHint" class="hint">Expected response time will appear after selecting complaint type.</p>
                    <div style="display:flex;gap:12px;align-items:center">
                        <button class="btn primary" type="submit">Submit Complaint</button>
                        <a href="dashboard" class="btn secondary">Back to dashboard</a>
                    </div>
                </form>
            </section>
        </div>
    </main>
    <script src="../assets/js/main.js"></script>
</body>
</html>
