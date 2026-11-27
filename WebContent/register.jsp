<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register - Digital Voting System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <nav class="navbar">
        <div class="brand">🗳️ Digital<span>Vote</span></div>
        <div>
            <a class="nav-link" href="index.jsp">Home</a>
            <a class="nav-link" href="login.jsp">Login</a>
        </div>
    </nav>

    <div class="page-wrap">
        <div class="card" style="max-width:560px;">
            <h2>Create Voter Account</h2>
            <p class="subtitle">Register once to cast your vote in this election.</p>

            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error"><%= request.getAttribute("error") %></div>
            <% } %>

            <form id="registerForm" action="register" method="post">
                <div class="form-group">
                    <label for="fullName">Full Name</label>
                    <input type="text" id="fullName" name="fullName" placeholder="e.g. Ananya Rao" required>
                </div>

                <div class="form-group">
                    <label for="voterKey">Voter ID (unique)</label>
                    <input type="text" id="voterKey" name="voterKey" placeholder="e.g. VOTER2026001" required>
                </div>

                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" placeholder="you@example.com" required>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="age">Age</label>
                        <input type="number" id="age" name="age" min="18" placeholder="18+" required>
                    </div>
                    <div class="form-group">
                        <label for="gender">Gender</label>
                        <select id="gender" name="gender">
                            <option value="Male">Male</option>
                            <option value="Female">Female</option>
                            <option value="Other">Other</option>
                        </select>
                    </div>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Choose a password" required>
                </div>

                <div class="form-group">
                    <label for="confirmPassword">Confirm Password</label>
                    <input type="password" id="confirmPassword" placeholder="Re-enter password" required>
                </div>

                <button type="submit" class="btn btn-primary btn-block">Register</button>
            </form>

            <p class="footer-note">Already have an account? <a class="link-inline" href="login.jsp">Login here</a></p>
        </div>
    </div>

    <script src="js/script.js"></script>
</body>
</html>
