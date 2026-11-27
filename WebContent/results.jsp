<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.voting.model.Candidate" %>
<%
    List<Candidate> candidates = (List<Candidate>) request.getAttribute("candidates");
    Integer totalVotes = (Integer) request.getAttribute("totalVotes");
    if (totalVotes == null) totalVotes = 0;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Live Results - Digital Voting System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body data-page="results">

    <nav class="navbar">
        <div class="brand">🗳️ Digital<span>Vote</span></div>
        <div>
            <a class="nav-link" href="index.jsp">Home</a>
            <% if (session.getAttribute("voterId") != null) { %>
                <a class="nav-link" href="logout">Logout</a>
            <% } else { %>
                <a class="nav-link" href="login.jsp">Voter Login</a>
            <% } %>
        </div>
    </nav>

    <div class="page-wrap">
        <div class="hero" style="padding:0 0 30px;">
            <h1 style="font-size:32px;">Live Election Results</h1>
            <p>Results update automatically as votes are cast. Refreshes every 15 seconds.</p>
        </div>

        <div class="results-panel">
            <div class="stat-bar">
                <div class="stat-box">
                    <div class="num"><%= totalVotes %></div>
                    <div class="label">Total Votes Cast</div>
                </div>
                <div class="stat-box">
                    <div class="num"><%= (candidates != null ? candidates.size() : 0) %></div>
                    <div class="label">Candidates</div>
                </div>
            </div>

            <%
                if (candidates != null && !candidates.isEmpty()) {
                    int maxVotes = candidates.get(0).getVotesCount();
                    for (Candidate c : candidates) {
                        double pct = totalVotes > 0 ? (c.getVotesCount() * 100.0 / totalVotes) : 0;
                        boolean isLeader = (c.getVotesCount() == maxVotes && maxVotes > 0);
            %>
                <div class="result-row <%= isLeader ? "leader" : "" %>">
                    <div class="result-head">
                        <span><%= c.getCandidateName() %> <small style="color:#94a3b8;">(<%= c.getPartyName() %>)</small></span>
                        <span><%= c.getVotesCount() %> votes</span>
                    </div>
                    <div class="bar-track">
                        <div class="bar-fill" data-percent="<%= pct %>">
                            <%= String.format("%.1f", pct) %>%
                        </div>
                    </div>
                </div>
            <%
                    }
                } else {
            %>
                <p style="text-align:center;color:#64748b;">No candidates found yet.</p>
            <%
                }
            %>
        </div>

        <p class="footer-note">Results are pulled live from the MySQL database on every request.</p>
    </div>

    <script src="js/script.js"></script>
</body>
</html>
