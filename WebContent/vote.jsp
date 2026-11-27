<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.voting.dao.DBConnection" %>
<%
    // Guard: must be logged in
    Object voterIdObj = session.getAttribute("voterId");
    if (voterIdObj == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    Object hasVotedObj = session.getAttribute("hasVoted");
    if (Boolean.TRUE.equals(hasVotedObj)) {
        response.sendRedirect("results");
        return;
    }
    String voterName = (String) session.getAttribute("voterName");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Cast Your Vote - Digital Voting System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <nav class="navbar">
        <div class="brand">🗳️ Digital<span>Vote</span></div>
        <div>
            <span class="nav-link">Hi, <%= voterName %></span>
            <a class="nav-link" href="logout">Logout</a>
        </div>
    </nav>

    <div class="page-wrap">
        <div class="hero" style="padding:0 0 30px;">
            <h1 style="font-size:32px;">Cast Your Vote</h1>
            <p>Select one candidate below, then confirm your vote. You can only vote once.</p>
        </div>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error" style="max-width:600px;margin:0 auto 20px;"><%= request.getAttribute("error") %></div>
        <% } %>

        <form id="voteForm" action="vote" method="post">
            <input type="hidden" id="candidateId" name="candidateId" value="">

            <div class="candidate-grid">
                <%
                    try (Connection con = DBConnection.getConnection();
                         PreparedStatement ps = con.prepareStatement(
                             "SELECT candidate_id, candidate_name, party_name, symbol FROM candidates ORDER BY candidate_id");
                         ResultSet rs = ps.executeQuery()) {

                        while (rs.next()) {
                            String cName = rs.getString("candidate_name");
                            String initial = cName.substring(0, 1).toUpperCase();
                %>
                        <div class="candidate-card" data-id="<%= rs.getInt("candidate_id") %>">
                            <div class="check-badge">&#10003;</div>
                            <div class="avatar"><%= initial %></div>
                            <h3><%= cName %></h3>
                            <p class="party"><%= rs.getString("party_name") %></p>
                            <span class="symbol-tag">Symbol: <%= rs.getString("symbol") %></span>
                        </div>
                <%
                        }
                    } catch (Exception e) {
                %>
                        <p class="alert alert-error">Could not load candidates: <%= e.getMessage() %></p>
                <%
                    }
                %>
            </div>

            <div style="text-align:center;margin-top:10px;">
                <button type="submit" id="submitVoteBtn" class="btn btn-primary" style="min-width:220px;">
                    Confirm & Submit Vote
                </button>
            </div>
        </form>
    </div>

    <script src="js/script.js"></script>
</body>
</html>
