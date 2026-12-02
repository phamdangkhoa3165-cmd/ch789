<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Cookies | Music Store</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/main.css" type="text/css">
</head>
<body>
    <%@ include file="/WEB-INF/jspf/header.jspf" %>
    <main class="page-shell">
        <section class="page-intro">
            <p class="eyebrow">Browser preferences</p>
            <h1>Saved cookies</h1>
            <p class="page-description">This page lists cookies sent with your current request.</p>
        </section>

        <section class="panel">
            <c:choose>
                <c:when test="${not empty cookies}">
                    <div class="table-wrap">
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
                                    <td><strong><c:out value="${cookie.name}"/></strong></td>
                                    <td><c:out value="${cookie.value}"/></td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:when>
                <c:otherwise>
                    <p class="notice">No cookies were received with this request.</p>
                </c:otherwise>
            </c:choose>
            <div class="content-links">
                <a href="${pageContext.request.contextPath}/download?action=deleteCookies">Delete persistent cookies</a>
                <a href="${pageContext.request.contextPath}/download">Back to downloads</a>
            </div>
        </section>
    </main>
    <%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>
