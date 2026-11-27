<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Login - Digital Voting System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <nav class="navbar">
        <div class="brand">🗳️ Digital<span>Vote</span> <small style="color:#94a3b8;font-size:12px;">ADMIN</small></div>
        <div>
            <a class="nav-link" href="index.jsp">Home</a>
        </div>
    </nav>

    <div class="page-wrap">
        <div class="card">
            <h2>Admin Login</h2>
            <p class="subtitle">Election commission access only.</p>

            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error"><%= request.getAttribute("error") %></div>
            <% } %>

            <form action="adminLogin" method="post">
                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" placeholder="admin" required>
                </div>
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Password" required>
                </div>
                <button type="submit" class="btn btn-primary btn-block">Login as Admin</button>
            </form>
            <p class="footer-note">Default seed credentials: admin / admin123</p>
        </div>
    </div>

</body>
</html>
