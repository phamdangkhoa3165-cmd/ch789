<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="jakarta.servlet.http.Cookie" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Music Store</title>
    <link rel="stylesheet" href="main.css" type="text/css">
</head>
<body>
<%
    String email = null;
    Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (Cookie cookie : cookies) {
            if ("userEmail".equals(cookie.getName())) {
                email = cookie.getValue();
                break;
            }
        }
    }
%>
    <h1>Music Store</h1>
    <p>
        <strong>User Email:</strong>
        <%= email == null ? "Not registered" : email
                .replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;") %>
    </p>
    <p><a href="register.jsp">Register</a></p>
    <p><a href="download">Downloads</a></p>
</body>
</html>
