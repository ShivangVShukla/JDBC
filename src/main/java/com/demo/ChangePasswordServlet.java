package com.demo;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/changePassword")
public class ChangePasswordServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String username = (String) session.getAttribute("username");
        String currentPass = request.getParameter("currentPass");
        String newPass = request.getParameter("newPass");

        try (Connection con = DBConnection.getConnection()) {
           
            String checkSql = "SELECT * FROM users WHERE username=? AND password=?";
            PreparedStatement psCheck = con.prepareStatement(checkSql);
            psCheck.setString(1, username);
            psCheck.setString(2, currentPass);
            
            ResultSet rs = psCheck.executeQuery();

            if (rs.next()) {
               
                String updateSql = "UPDATE users SET password=? WHERE username=?";
                PreparedStatement psUpdate = con.prepareStatement(updateSql);
                psUpdate.setString(1, newPass);
                psUpdate.setString(2, username);
                
                int rowsUpdated = psUpdate.executeUpdate();
                if (rowsUpdated > 0) {
                    request.setAttribute("message", "Password updated successfully!");
                }
            } else {
                request.setAttribute("message", "Incorrect current password.");
            }
            request.getRequestDispatcher("changePassword.jsp").forward(request, response);
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}