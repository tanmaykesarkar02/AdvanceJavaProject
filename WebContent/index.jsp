<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Digital Voting System</title>
    <link rel="stylesheet" href="css/style.css">
</head>

<body>

    <nav class="navbar">
        <div class="brand">🗳️ Digital<span>Vote</span></div>

        <div>
            <a class="nav-link" href="login.jsp">Voter Login</a>
            <a class="nav-link" href="register.jsp">Register</a>
            <a class="nav-link" href="adminLogin.jsp">Admin</a>
        </div>
    </nav>

    <div class="hero">

        <h1>Secure. Transparent. Digital Voting.</h1>

        <p>
            Cast your vote from anywhere with a verified voter account.
            Every vote is logged, every result is live, every process is auditable.
        </p>

        <div class="cta-group">

            <a href="register.jsp" class="btn btn-primary">
                Register to Vote
            </a>

            <a href="login.jsp" class="btn btn-secondary">
                Voter Login
            </a>

            <a href="results" class="btn btn-secondary">
                Live Results
            </a>

        </div>
    </div>

    <div class="page-wrap">

        <div class="candidate-grid">

            <div class="candidate-card" style="cursor: default;">
                <div class="avatar">1</div>
                <h3>Register</h3>
                <p class="party">
                    Create your voter account with a unique voter ID
                </p>
            </div>

            <div class="candidate-card" style="cursor: default;">
                <div class="avatar">2</div>
                <h3>Login</h3>
                <p class="party">
                    Sign in securely with your email and password
                </p>
            </div>

            <div class="candidate-card" style="cursor: default;">
                <div class="avatar">3</div>
                <h3>Vote Once</h3>
                <p class="party">
                    Choose your candidate — the system blocks duplicate votes
                </p>
            </div>

            <div class="candidate-card" style="cursor: default;">
                <div class="avatar">4</div>
                <h3>View Results</h3>
                <p class="party">
                    Watch live, animated results as votes are counted
                </p>
            </div>

        </div>

        <p class="footer-note">
            Digital Voting System &copy; 2026 —
            Built with Java Servlets, JSP & MySQL
        </p>

    </div>

</body>
</html>