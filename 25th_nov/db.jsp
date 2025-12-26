<%@ page import="java.sql.*" %>
<%
    String url = "jdbc:mysql://localhost:3306/lab25";
    String user = "priyam";
    String pass = "test1";

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(url, user, pass);
%>

