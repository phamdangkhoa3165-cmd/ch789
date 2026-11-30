<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Thank you</title>
    <c:url var="styleUrl" value="/main.css"/>
    <link rel="stylesheet" href="<c:out value='${styleUrl}'/>" type="text/css">
</head>
<body>
    <h1>Thank you for joining</h1>
    <p>Request date: <c:out value="${requestScope.currentDate}"/></p>
    <c:url var="emailListUrl" value="/emailList"/>
    <c:url var="storeUrl" value="/loadProducts"/>

    <h2>Your information</h2>
    <p>
        <c:out value="${requestScope.user.firstName}"/>
        <c:out value="${requestScope.user.lastName}"/>
        (<c:out value="${requestScope.user.email}"/>)
    </p>

    <h2>First two users in this session</h2>
    <ul>
        <c:forEach var="user" items="${sessionScope.users}" begin="0" end="1">
            <li>
                <c:out value="${user.firstName}"/>
                <c:out value="${user.lastName}"/>
                - <c:out value="${user.email}"/>
            </li>
        </c:forEach>
    </ul>

    <p>
        Customer service:
        <a href="mailto:<c:out value='${initParam.custServEmail}'/>">
            <c:out value="${initParam.custServEmail}"/>
        </a>
    </p>
    <p><a href="<c:out value='${emailListUrl}'/>">Add another person</a></p>
    <p><a href="<c:out value='${storeUrl}'/>">Back to the music store</a></p>
</body>
</html>
