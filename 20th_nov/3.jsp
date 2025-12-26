<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Fibonacci Series using JSP</title>
</head>
<body>

<h3>First 20 Fibonacci Numbers</h3>

<%
    int n1 = 0, n2 = 1, next;

    out.println(n1 + "<br>");
    out.println(n2 + "<br>");

    for (int i = 3; i <= 20; i++) {
        next = n1 + n2;
        out.println(next + "<br>");
        n1 = n2;
        n2 = next;
    }
%>

</body>
</html>

