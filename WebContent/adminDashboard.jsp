<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.voting.dao.DBConnection" %>
<%
    if (!Boolean.TRUE.equals(session.getAttribute("isAdmin"))) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - Digital Voting System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <nav class="navbar">
        <div class="brand">🗳️ Digital<span>Vote</span> <small style="color:#94a3b8;font-size:12px;">ADMIN</small></div>
        <div>
            <a class="nav-link" href="results">View Results</a>
            <a class="nav-link" href="logout">Logout</a>
        </div>
    </nav>

    <div class="page-wrap">
        <div class="hero" style="padding:0 0 30px;">
            <h1 style="font-size:32px;">Election Control Panel</h1>
            <p>Add candidates and monitor voter turnout in real time.</p>
        </div>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error" style="max-width:700px;margin:0 auto 20px;"><%= request.getAttribute("error") %></div>
        <% } %>

        <div class="card" style="max-width:520px;margin-bottom:40px;">
            <h2>Add New Candidate</h2>
            <p class="subtitle">This candidate will appear immediately on the voting page.</p>
            <form action="addCandidate" method="post">
                <div class="form-group">
                    <label for="candidateName">Candidate Name</label>
                    <input type="text" id="candidateName" name="candidateName" required>
                </div>
                <div class="form-group">
                    <label for="partyName">Party Name</label>
                    <input type="text" id="partyName" name="partyName" required>
                </div>
                <div class="form-group">
                    <label for="symbol">Symbol</label>
                    <input type="text" id="symbol" name="symbol" placeholder="e.g. Star, Lotus, Hand">
                </div>
                <button type="submit" class="btn btn-primary btn-block">Add Candidate</button>
            </form>
        </div>

        <h2 style="color:#fff;margin-bottom:16px;">Current Candidates</h2>
        <table class="admin-table">
            <thead>
                <tr><th>ID</th><th>Name</th><th>Party</th><th>Symbol</th><th>Votes</th></tr>
            </thead>
            <tbody>
                <%
                    try (Connection con = DBConnection.getConnection();
                         PreparedStatement ps = con.prepareStatement(
                             "SELECT candidate_id, candidate_name, party_name, symbol, votes_count FROM candidates ORDER BY votes_count DESC");
                         ResultSet rs = ps.executeQuery()) {

                        while (rs.next()) {
                %>
                        <tr>
                            <td>#<%= rs.getInt("candidate_id") %></td>
                            <td><%= rs.getString("candidate_name") %></td>
                            <td><%= rs.getString("party_name") %></td>
                            <td><%= rs.getString("symbol") %></td>
                            <td><strong><%= rs.getInt("votes_count") %></strong></td>
                        </tr>
                <%
                        }
                    } catch (Exception e) {
                %>
                        <tr><td colspan="5">Error loading candidates: <%= e.getMessage() %></td></tr>
                <%
                    }
                %>
            </tbody>
        </table>

        <h2 style="color:#fff;margin:36px 0 16px;">Voter Turnout</h2>
        <table class="admin-table">
            <thead>
                <tr><th>Total Registered Voters</th><th>Voters Who Voted</th><th>Turnout %</th></tr>
            </thead>
            <tbody>
                <%
                    try (Connection con = DBConnection.getConnection();
                         PreparedStatement ps = con.prepareStatement(
                             "SELECT COUNT(*) AS total, SUM(CASE WHEN has_voted THEN 1 ELSE 0 END) AS voted FROM voters");
                         ResultSet rs = ps.executeQuery()) {

                        if (rs.next()) {
                            int total = rs.getInt("total");
                            int voted = rs.getInt("voted");
                            double turnout = total > 0 ? (voted * 100.0 / total) : 0;
                %>
                        <tr>
                            <td><%= total %></td>
                            <td><%= voted %></td>
                            <td><%= String.format("%.1f", turnout) %>%</td>
                        </tr>
                <%
                        }
                    } catch (Exception e) {
                %>
                        <tr><td colspan="3">Error loading turnout: <%= e.getMessage() %></td></tr>
                <%
                    }
                %>
            </tbody>
        </table>
    </div>

    <script src="js/script.js"></script>
</body>
</html>
