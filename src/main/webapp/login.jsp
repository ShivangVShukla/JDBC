<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head><title>Login Page</title></head>
<body>
    <h2>Login Form</h2>
   <form action="${pageContext.request.contextPath}/login" method="post">
        Username: <input type="text" name="username" required><br><br>
        Password: <input type="password" name="password" required><br><br>
        <input type="submit" value="Login">
    </form>
    
    <p style="color:red">
        <%=(request.getAttribute("error") != null) ? request.getAttribute("error") : "" %>
        <%=(request.getParameter("msg") != null) ? request.getParameter("msg") : "" %>
    </p>
</body>
</html>