<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Thanks for joining | Music Store</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/main.css" type="text/css">
</head>
<body>
    <%@ include file="/WEB-INF/jspf/header.jspf" %>
    <main class="page-shell">
        <section class="page-intro">
            <p class="eyebrow">You're on the list</p>
            <h1>Thanks for joining</h1>
            <p class="page-description">Your signup has been received.</p>
        </section>

        <section class="panel">
            <p class="notice">Request date: <strong><c:out value="${requestScope.currentDate}"/></strong></p>
            <h2>Your information</h2>
            <p>
                <strong><c:out value="${requestScope.user.firstName}"/> <c:out value="${requestScope.user.lastName}"/></strong><br>
                <a href="mailto:<c:out value='${requestScope.user.email}'/>"><c:out value="${requestScope.user.email}"/></a>
            </p>

            <h2>Recent signups in this session</h2>
            <c:choose>
                <c:when test="${not empty sessionScope.users}">
                    <ul class="list-clean">
                        <c:forEach var="user" items="${sessionScope.users}" begin="0" end="1">
                            <li>
                                <strong><c:out value="${user.firstName}"/> <c:out value="${user.lastName}"/></strong>
                                <br><c:out value="${user.email}"/>
                            </li>
                        </c:forEach>
                    </ul>
                </c:when>
                <c:otherwise>
                    <p class="notice">There are no recent signups in this session.</p>
                </c:otherwise>
            </c:choose>

            <p class="content-links">
                Customer service:
                <a href="mailto:<c:out value='${initParam.custServEmail}'/>"><c:out value="${initParam.custServEmail}"/></a>
            </p>
            <div class="content-links">
                <a href="${pageContext.request.contextPath}/emailList">Add another person</a>
                <a href="${pageContext.request.contextPath}/loadProducts">Back to the store</a>
            </div>
        </section>
    </main>
    <%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>
