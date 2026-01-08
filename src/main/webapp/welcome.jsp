<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
  
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    
  
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Dashboard</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 50px; line-height: 1.6; }
        .container { border: 1px solid #ccc; padding: 20px; border-radius: 10px; width: 300px; }
        .welcome-msg { color: #2c3e50; font-size: 20px; font-weight: bold; }
        .menu { margin-top: 20px; }
        .menu a { display: block; margin-bottom: 10px; text-decoration: none; color: #3498db; }
        .menu a:hover { text-decoration: underline; }
        .logout-btn { color: red !important; }
    </style>
</head>
<body>

    <div class="container">
        <div class="welcome-msg">
            Welcome, <%= session.getAttribute("username") %>!
        </div>
        
        <p>You have successfully logged in.</p>

        <div class="menu">
            <a href="changePassword.jsp">Change Password</a>
            
            <a href="logout" class="logout-btn">Logout</a>
        </div>
    </div>

</body>
</html>