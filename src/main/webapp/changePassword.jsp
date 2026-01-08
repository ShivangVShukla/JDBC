<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<html>
<head><title>Change Password</title></head>
<body>
    <h2>Change Your Password</h2>
    <form action="changePassword" method="post">
        Current Password: <input type="password" name="currentPass" required><br><br>
        New Password: <input type="password" name="newPass" required><br><br>
        <input type="submit" value="Update Password">
    </form>
    <p style="color:red">${message}</p>
    <a href="welcome.jsp">Back to Dashboard</a>
</body>
</html>