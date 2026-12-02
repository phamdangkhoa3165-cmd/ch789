<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Downloads | Music Store</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/main.css" type="text/css">
</head>
<body>
    <%@ include file="/WEB-INF/jspf/header.jspf" %>
    <main class="page-shell">
        <section class="page-intro">
            <p class="eyebrow">Your music library</p>
            <h1>Album downloads</h1>
            <p class="page-description">Register to access the download links for the albums in this demo.</p>
        </section>

        <c:if test="${not empty downloadError}">
            <p class="alert" role="alert"><strong><c:out value="${downloadError}"/></strong></p>
        </c:if>

        <section class="panel">
            <c:choose>
                <c:when test="${not empty userEmail}">
                    <p class="welcome-note">Registered email: <strong><c:out value="${userEmail}"/></strong></p>
                </c:when>
                <c:otherwise>
                    <p class="notice">You are not registered yet. <a href="${pageContext.request.contextPath}/register.jsp">Register to continue</a>.</p>
                </c:otherwise>
            </c:choose>

            <c:if test="${not empty sessionScope.product}">
                <div class="welcome-note">
                    <p class="eyebrow">Selected album</p>
                    <p><strong><c:out value="${sessionScope.product.description}"/></strong></p>
                    <p>Product code: <c:out value="${sessionScope.product.code}"/></p>
                    <c:url var="albumUrl" value="/music/${sessionScope.product.code}.mp3"/>
                    <a class="button" href="<c:out value='${albumUrl}'/>">Download album</a>
                </div>
            </c:if>
        </section>

        <section class="panel" aria-labelledby="choose-album-title">
            <h2 id="choose-album-title">Choose an album</h2>
            <c:choose>
                <c:when test="${not empty products}">
                    <ul class="list-clean">
                        <c:forEach var="product" items="${products}">
                            <li>
                                <c:url var="productUrl" value="/download">
                                    <c:param name="action" value="checkUser"/>
                                    <c:param name="productCode" value="${product.code}"/>
                                </c:url>
                                <a href="<c:out value='${productUrl}'/>"><strong><c:out value="${product.description}"/></strong></a>
                                <span class="page-description"> · <c:out value="${product.code}"/></span>
                            </li>
                        </c:forEach>
                    </ul>
                </c:when>
                <c:otherwise>
                    <p class="notice">No albums are available at the moment.</p>
                </c:otherwise>
            </c:choose>
            <div class="content-links">
                <a href="${pageContext.request.contextPath}/download?action=viewCookies">View cookies</a>
                <a href="${pageContext.request.contextPath}/download?action=deleteCookies">Delete persistent cookies</a>
            </div>
        </section>
    </main>
    <%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>
