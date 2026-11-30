<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register</title>
    <link rel="stylesheet" href="main.css" type="text/css">
</head>
<body>
    <h1>Register</h1>

    <c:if test="${not empty registerError}">
        <p role="alert"><strong><c:out value="${registerError}"/></strong></p>
    </c:if>

    <form action="download" method="post">
        <input type="hidden" name="action" value="register">
        <label for="firstName">First name:</label><br>
        <input id="firstName" type="text" name="firstName" required
               value="<c:out value='${param.firstName}'/>"><br>
        <label for="email">Email Address:</label><br>
        <input id="email" type="email" name="email" required
               value="<c:out value='${param.email}'/>">
        <input type="submit" value="Register">
    </form>
</body>
</html>
