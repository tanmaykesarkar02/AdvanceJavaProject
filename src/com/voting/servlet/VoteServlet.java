package com.voting.servlet;

import com.voting.dao.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/vote")
public class VoteServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

	@Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("voterId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int voterId = (int) session.getAttribute("voterId");
        Boolean hasVoted = (Boolean) session.getAttribute("hasVoted");

        if (Boolean.TRUE.equals(hasVoted)) {
            request.setAttribute("error", "You have already cast your vote.");
            response.sendRedirect("results");
            return;
        }

        String candidateIdStr = request.getParameter("candidateId");
        if (candidateIdStr == null) {
            request.setAttribute("error", "Please select a candidate before submitting.");
            request.getRequestDispatcher("vote.jsp").forward(request, response);
            return;
        }

        int candidateId = Integer.parseInt(candidateIdStr);

        String updateVoterSql = "UPDATE voters SET has_voted = TRUE WHERE voter_id = ? AND has_voted = FALSE";
        String updateCandidateSql = "UPDATE candidates SET votes_count = votes_count + 1 WHERE candidate_id = ?";
        String logSql = "INSERT INTO votes_log (voter_id, candidate_id) VALUES (?, ?)";

        Connection con = null;
        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            int rowsUpdated;
            try (PreparedStatement psVoter = con.prepareStatement(updateVoterSql)) {
                psVoter.setInt(1, voterId);
                rowsUpdated = psVoter.executeUpdate();
            }

            if (rowsUpdated == 0) {
                con.rollback();
                request.setAttribute("error", "Vote already recorded for this account.");
                response.sendRedirect("results");
                return;
            }

            try (PreparedStatement psCand = con.prepareStatement(updateCandidateSql)) {
                psCand.setInt(1, candidateId);
                psCand.executeUpdate();
            }

            try (PreparedStatement psLog = con.prepareStatement(logSql)) {
                psLog.setInt(1, voterId);
                psLog.setInt(2, candidateId);
                psLog.executeUpdate();
            }

            con.commit();

            session.setAttribute("hasVoted", true);
            response.sendRedirect("results");

        } catch (Exception e) {
            e.printStackTrace();
            try { if (con != null) con.rollback(); } catch (Exception ignored) {}
            request.setAttribute("error", "Vote could not be recorded: " + e.getMessage());
            try { request.getRequestDispatcher("vote.jsp").forward(request, response); } catch (Exception ignored) {}
        } finally {
            try { if (con != null) con.close(); } catch (Exception ignored) {}
        }
    }
}
