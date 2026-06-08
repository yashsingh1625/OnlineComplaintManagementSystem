<%@ page import="java.util.List" %>
<%@ page import="com.ocms.model.Organization" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    List<Organization> organizations = (List<Organization>) request.getAttribute("organizations");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - OCMS</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <main class="form-page">
        <div class="auth-grid" style="display:grid;grid-template-columns:1fr 420px;gap:32px;align-items:center;max-width:1000px;width:100%;">
            <section class="brand-panel" style="padding:28px;">
                <h1 style="font-size:28px;color:var(--dark);margin:0 0 12px;">OCMS</h1>
                <p style="color:var(--muted);max-width:560px;">Create a secure account to submit and track complaints within your organisation.</p>
            </section>

            <section>
                <form class="auth-form" action="register" method="post" aria-label="Register form">
                    <h2 style="margin:0 0 6px;color:var(--dark)">Create account</h2>
                    <% if (request.getAttribute("error") != null) { %>
                        <p class="message error"><%= request.getAttribute("error") %></p>
                    <% } %>
                    <label>
                        Organization
                        <select name="organizationId" required>
                            <option value="">Select your organization</option>
                            <% if (organizations != null) {
                                for (Organization organization : organizations) { %>
                                    <option value="<%= organization.getId() %>"><%= organization.getName() %> - <%= organization.getType() %></option>
                            <%  }
                            } %>
                        </select>
                    </label>
                    <label>
                        Full name
                        <input type="text" name="name" placeholder="Full name" required>
                    </label>
                    <label>
                        Email
                        <input type="email" name="email" placeholder="you@company.com" required>
                    </label>
                    <label>
                        Password
                        <input type="password" name="password" placeholder="Password" required>
                    </label>
                    <div style="display:flex;gap:12px;align-items:center">
                        <button class="btn primary" type="submit">Create account</button>
                        <a href="login.jsp" class="btn secondary">Back to sign in</a>
                    </div>
                </form>
            </section>
        </div>
    </main>
</body>
</html>
