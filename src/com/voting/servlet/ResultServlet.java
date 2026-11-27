package com.voting.servlet;

import com.voting.dao.DBConnection;
import com.voting.model.Candidate;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/results")
public class ResultServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

	@Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Candidate> candidates = new ArrayList<>();
        int totalVotes = 0;

        String sql = "SELECT candidate_id, candidate_name, party_name, symbol, votes_count " +
                     "FROM Candidate ORDER BY votes_count DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Candidate c = new Candidate(
                        rs.getInt("candidate_id"),
                        rs.getString("candidate_name"),
                        rs.getString("party_name"),
                        rs.getString("symbol"),
                        rs.getInt("votes_count")
                );
                candidates.add(c);
                totalVotes += c.getVotesCount();
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Could not load results: " + e.getMessage());
        }

        request.setAttribute("candidates", candidates);
        request.setAttribute("totalVotes", totalVotes);
        request.getRequestDispatcher("results.jsp").forward(request, response);
    }
}
