<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - OCMS</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <main class="page-shell">
        <div class="auth-grid" style="display:grid;grid-template-columns:1fr 420px;gap:32px;align-items:center;max-width:1000px;width:100%;">
            <section class="brand-panel" style="padding:28px;">
                <h1 style="font-size:28px;color:var(--dark);margin:0 0 12px;">OCMS</h1>
                <p style="color:var(--muted);max-width:560px;">Professional Complaint Management for organisations — fast triage, clear resolution workflows, and audit-ready history.</p>
                <ul style="margin-top:18px;color:var(--muted);line-height:1.8">
                    <li>Track complaints end-to-end</li>
                    <li>Role-based routing and assignment</li>
                    <li>Audit trail and resolution notes</li>
                </ul>
            </section>

            <section>
                <form class="auth-form" action="login" method="post" aria-label="Login form">
                    <h2 style="margin:0 0 6px;color:var(--dark)">Sign in to OCMS</h2>
                    <% if ("true".equals(request.getParameter("registered"))) { %>
                        <p class="message success">Registration successful. Please login.</p>
                    <% } %>
                    <% if (request.getAttribute("error") != null) { %>
                        <p class="message error"><%= request.getAttribute("error") %></p>
                    <% } %>
                    <label>
                        Email
                        <input type="email" name="email" placeholder="you@company.com" required>
                    </label>
                    <label>
                        Password
                        <input type="password" name="password" placeholder="Password" required>
                    </label>
                    <div style="display:flex;gap:12px;align-items:center">
                        <button class="btn primary" type="submit">Sign in</button>
                        <a href="register" class="btn secondary">Register</a>
                    </div>
                    <p style="margin-top:12px;color:var(--muted)">By signing in you agree to your organization's policies.</p>
                </form>
            </section>
        </div>
    </main>
</body>
</html>
