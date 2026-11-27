package com.voting.servlet;

import com.voting.dao.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

	@Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullName = request.getParameter("fullName");
        String voterKey = request.getParameter("voterKey");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String ageStr = request.getParameter("age");
        String gender = request.getParameter("gender");

        String error = null;

        if (fullName == null || fullName.trim().isEmpty()
                || voterKey == null || voterKey.trim().isEmpty()
                || email == null || email.trim().isEmpty()
                || password == null || password.trim().isEmpty()
                || ageStr == null || ageStr.trim().isEmpty()) {
            error = "All fields are required.";
        }

        int age = 0;
        if (error == null) {
            try {
                age = Integer.parseInt(ageStr);
                if (age < 18) {
                    error = "You must be at least 18 years old to register as a voter.";
                }
            } catch (NumberFormatException e) {
                error = "Age must be a valid number.";
            }
        }

        if (error != null) {
            request.setAttribute("error", error);
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        String checkSql = "SELECT voter_id FROM Voter WHERE email = ? OR voter_key = ?";
        String insertSql = "INSERT INTO Voter (full_name, voter_key, email, password, age, gender) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection()) {

            try (PreparedStatement check = con.prepareStatement(checkSql)) {
                check.setString(1, email);
                check.setString(2, voterKey);
                try (ResultSet rs = check.executeQuery()) {
                    if (rs.next()) {
                        request.setAttribute("error", "An account with this email or voter ID already exists.");
                        request.getRequestDispatcher("register.jsp").forward(request, response);
                        return;
                    }
                }
            }

            try (PreparedStatement ps = con.prepareStatement(insertSql)) {
                ps.setString(1, fullName);
                ps.setString(2, voterKey);
                ps.setString(3, email);
                ps.setString(4, password);
                ps.setInt(5, age);
                ps.setString(6, gender);
                ps.executeUpdate();
            }

            request.setAttribute("success", "Registration successful! You can now log in.");
            request.getRequestDispatcher("login.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Registration failed: " + e.getMessage());
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}
