<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Cookies</title>
    <link rel="stylesheet" href="main.css" type="text/css">
</head>
<body>
    <h1>Cookies</h1>

    <table>
        <thead>
        <tr>
            <th>Name</th>
            <th>Value</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="cookie" items="${cookies}">
            <tr>
                <td><c:out value="${cookie.name}"/></td>
                <td><c:out value="${cookie.value}"/></td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <p><a href="download?action=deleteCookies">Delete All Persistent Cookies</a></p>
    <p><a href="download">Downloads</a></p>
</body>
</html>
