<%@ page import="java.sql.*, java.security.*" %>
<%@ include file="db.jsp" %>

<%
if(request.getMethod().equalsIgnoreCase("POST")) {

    String username = request.getParameter("username");
    String password = request.getParameter("password");

    // Hash entered password
    MessageDigest md = MessageDigest.getInstance("SHA-256");
    byte[] hash = md.digest(password.getBytes("UTF-8"));

    StringBuilder hashedPass = new StringBuilder();
    for(byte b : hash)
        hashedPass.append(String.format("%02x", b));

    PreparedStatement ps =
        con.prepareStatement("SELECT password FROM users WHERE username=?");

    ps.setString(1, username);
    ResultSet rs = ps.executeQuery();

    if(rs.next()) {
        if(rs.getString(1).equals(hashedPass.toString())) {
            out.println("<h3>Login Successful</h3>");
        } else {
            out.println("<h3>Invalid Password</h3>");
        }
    } else {
        out.println("<h3>User Not Found</h3>");
    }
}
%>

<!DOCTYPE html>
<html>
<head><title>User Login</title></head>
<body>

<h3>User Login</h3>

<form method="post">
    Username: <input type="text" name="username" required><br><br>
    Password: <input type="password" name="password" required><br><br>
    <input type="submit" value="Login">
</form>

</body>
</html>

