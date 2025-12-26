<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Prime Number Check using JSP</title>
</head>
<body>

<h3>Check Prime Number</h3>

<form method="post">
    Enter a Positive Integer:
    <input type="number" name="num" min="1" required>
    <input type="submit" value="Check">
</form>

<%
    if (request.getMethod().equalsIgnoreCase("POST")) {
        int num = Integer.parseInt(request.getParameter("num"));
        boolean isPrime = true;

        if (num <= 1) {
            isPrime = false;
        } else {
            for (int i = 2; i <= Math.sqrt(num); i++) {
                if (num % i == 0) {
                    isPrime = false;
                    break;
                }
            }
        }

        if (isPrime) {
            out.println("<p><b>" + num + " is a Prime number</b></p>");
        } else {
            out.println("<p><b>" + num + " is NOT a Prime number</b></p>");
        }
    }
%>

</body>
</html>

