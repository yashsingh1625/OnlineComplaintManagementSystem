<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Online Complaint Management System</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <main class="page-shell">
        <section class="hero">
            <span class="eyebrow">Universal helpdesk portal</span>
            <h1>Online Complaint Management System</h1>
            <p>Raise, assign, track, and resolve complaints across universities, hospitals, offices, housing societies, and public service departments.</p>
            <div class="actions">
                <a href="register" class="btn primary">Register</a>
                <a href="login.jsp" class="btn secondary">Login</a>
                <a href="<%= request.getContextPath() %>/track" class="btn ghost">Track Complaint</a>
            </div>
            <div class="org-grid">
                <span>University</span>
                <span>Hospital</span>
                <span>Company</span>
                <span>Society</span>
                <span>Public Office</span>
            </div>
        </section>
    </main>
    <script src="assets/js/main.js"></script>
</body>
</html>
