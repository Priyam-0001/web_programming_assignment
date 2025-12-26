<%@ page import="java.sql.*, java.security.*" %>
<%@ include file="db.jsp" %>

<%
if(request.getMethod().equalsIgnoreCase("POST")) {

    String username = request.getParameter("username");
    String password = request.getParameter("password");

    // Hash password with SHA-256
    MessageDigest md = MessageDigest.getInstance("SHA-256");
    byte[] hash = md.digest(password.getBytes("UTF-8"));

    StringBuilder hashedPass = new StringBuilder();
    for(byte b : hash)
        hashedPass.append(String.format("%02x", b));

    PreparedStatement ps =
        con.prepareStatement("INSERT INTO users(username,password) VALUES(?,?)");

    ps.setString(1, username);
    ps.setString(2, hashedPass.toString());

    try {
        ps.executeUpdate();
        out.println("<h3>Registration Successful</h3>");
    } catch(Exception e) {
        out.println("<h3>Username already exists</h3>");
    }
}
%>

<!DOCTYPE html>
<html>
<head><title>User Registration</title></head>
<body>

<h3>User Registration</h3>

<form method="post">
    Username: <input type="text" name="username" required><br><br>
    Password: <input type="password" name="password" required><br><br>
    <input type="submit" value="Register">
</form>

</body>
</html>

