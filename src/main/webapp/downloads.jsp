<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Downloads</title>
    <link rel="stylesheet" href="main.css" type="text/css">
</head>
<body>
    <h1>Downloads</h1>

    <c:choose>
        <c:when test="${not empty userEmail}">
            <p><strong>User Email:</strong> <c:out value="${userEmail}"/></p>
        </c:when>
        <c:otherwise>
            <p>
                You are not registered.
                <a href="register.jsp">Register</a> to continue.
            </p>
        </c:otherwise>
    </c:choose>

    <h2>86 - True Life Songs and Pictures</h2>
    <p><a href="music/8601.mp3">MP3 8601</a></p>

    <h2>Paddlefoot - The first CD</h2>
    <p><a href="music/pf01.mp3">MP3 pf01</a></p>

    <h2>Paddlefoot - The second CD</h2>
    <p><a href="music/pf02.mp3">MP3 pf02</a></p>

    <h2>Joe Rut - Genuine Wood Grained Finish</h2>
    <p><a href="music/jr01.mp3">MP3 jr01</a></p>

    <p>
        <a href="download?action=viewCookies">View All Cookies</a>
    </p>
    <p>
        <a href="download?action=deleteCookies">Delete All Persistent Cookies</a>
    </p>
</body>
</html>
