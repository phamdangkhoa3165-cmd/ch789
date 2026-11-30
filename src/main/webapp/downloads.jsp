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

    <c:if test="${not empty downloadError}">
        <p role="alert"><strong><c:out value="${downloadError}"/></strong></p>
    </c:if>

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

    <c:if test="${not empty sessionScope.product}">
        <h2>Selected album</h2>
        <p><strong>Album:</strong> <c:out value="${sessionScope.product.description}"/></p>
        <p><strong>Product code:</strong> <c:out value="${sessionScope.product.code}"/></p>
        <c:url var="albumUrl" value="/music/${sessionScope.product.code}.mp3"/>
        <p><a href="<c:out value='${albumUrl}'/>">Download this album</a></p>
    </c:if>

    <h2>Choose an album</h2>
    <ul>
        <c:forEach var="product" items="${products}">
            <li>
                <c:url var="productUrl" value="/download">
                    <c:param name="action" value="checkUser"/>
                    <c:param name="productCode" value="${product.code}"/>
                </c:url>
                <a href="<c:out value='${productUrl}'/>"><c:out value="${product.description}"/></a>
                (<c:out value="${product.code}"/>)
            </li>
        </c:forEach>
    </ul>

    <p>
        <a href="download?action=viewCookies">View All Cookies</a>
    </p>
    <p>
        <a href="download?action=deleteCookies">Delete All Persistent Cookies</a>
    </p>
</body>
</html>
