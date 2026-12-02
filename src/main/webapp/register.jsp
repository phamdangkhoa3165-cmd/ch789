<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Register | Music Store</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/main.css" type="text/css">
</head>
<body>
    <%@ include file="/WEB-INF/jspf/header.jspf" %>
    <main class="page-shell">
        <section class="page-intro">
            <p class="eyebrow">One quick step</p>
            <h1>Register for downloads</h1>
            <p class="page-description">Save your details to access album downloads from this learning demo.</p>
        </section>

        <section class="panel">
            <c:if test="${not empty registerError}">
                <p class="alert" role="alert"><strong><c:out value="${registerError}"/></strong></p>
            </c:if>
            <form class="form-stack" action="${pageContext.request.contextPath}/download" method="post">
                <input type="hidden" name="action" value="register">
                <div class="field">
                    <label for="firstName">First name</label>
                    <input id="firstName" type="text" name="firstName" autocomplete="given-name" required
                           value="<c:out value='${param.firstName}'/>">
                </div>
                <div class="field">
                    <label for="email">Email address</label>
                    <input id="email" type="email" name="email" autocomplete="email" required
                           value="<c:out value='${param.email}'/>">
                </div>
                <div class="actions">
                    <input type="submit" value="Register">
                    <a class="button button-secondary" href="${pageContext.request.contextPath}/download">Back to downloads</a>
                </div>
            </form>
        </section>
    </main>
    <%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>
