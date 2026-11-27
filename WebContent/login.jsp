<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login - Digital Voting System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <nav class="navbar">
        <div class="brand">🗳️ Digital<span>Vote</span></div>
        <div>
            <a class="nav-link" href="index.jsp">Home</a>
            <a class="nav-link" href="register.jsp">Register</a>
        </div>
    </nav>

    <div class="page-wrap">
        <div class="card">
            <h2>Voter Login</h2>
            <p class="subtitle">Sign in with your registered email and password.</p>

            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error"><%= request.getAttribute("error") %></div>
            <% } %>
            <% if (request.getAttribute("success") != null) { %>
                <div class="alert alert-success"><%= request.getAttribute("success") %></div>
            <% } %>

            <form action="login" method="post">
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" placeholder="you@example.com" required>
                </div>
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Your password" required>
                </div>
                <button type="submit" class="btn btn-primary btn-block">Login</button>
            </form>

            <p class="footer-note">New here? <a class="link-inline" href="register.jsp">Create an account</a></p>
        </div>
    </div>

    <script src="js/script.js"></script>
</body>
</html>
