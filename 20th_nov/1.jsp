<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Number Check using JSP</title>
</head>
<body>

<h3>Check Whether a Number is Positive, Negative or Zero</h3>

<form method="post">
    Enter an Integer:
    <input type="number" name="num" required>
    <input type="submit" value="Check">
</form>

<%
    if (request.getMethod().equalsIgnoreCase("POST")) {
        int num = Integer.parseInt(request.getParameter("num"));

        if (num > 0) {
            out.println("<p><b>The number is Positive</b></p>");
        } else if (num < 0) {
            out.println("<p><b>The number is Negative</b></p>");
        } else {
            out.println("<p><b>The number is Zero</b></p>");
        }
    }
%>

</body>
</html>

