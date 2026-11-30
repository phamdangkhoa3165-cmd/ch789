<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Join the email list</title>
    <c:url var="styleUrl" value="/main.css"/>
    <link rel="stylesheet" href="<c:out value='${styleUrl}'/>" type="text/css">
</head>
<body>
    <h1>Join the email list</h1>
    <p>Today is <c:out value="${requestScope.currentDate}"/>.</p>
    <c:url var="emailListUrl" value="/emailList"/>
    <c:url var="storeUrl" value="/loadProducts"/>

    <c:if test="${not empty emailListError}">
        <p role="alert"><strong><c:out value="${emailListError}"/></strong></p>
    </c:if>

    <form action="<c:out value='${emailListUrl}'/>" method="post">
        <p>
            <label for="firstName">First name:</label><br>
            <input id="firstName" name="firstName" type="text" required
                   value="<c:out value='${param.firstName}'/>">
        </p>
        <p>
            <label for="lastName">Last name:</label><br>
            <input id="lastName" name="lastName" type="text" required
                   value="<c:out value='${param.lastName}'/>">
        </p>
        <p>
            <label for="email">Email address:</label><br>
            <input id="email" name="email" type="email" required
                   value="<c:out value='${param.email}'/>">
        </p>
        <input type="submit" value="Join">
    </form>

    <p><a href="<c:out value='${storeUrl}'/>">Back to the music store</a></p>
</body>
</html>
