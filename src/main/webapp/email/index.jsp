<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Join the email list | Music Store</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/main.css" type="text/css">
</head>
<body>
    <%@ include file="/WEB-INF/jspf/header.jspf" %>
    <main class="page-shell">
        <section class="page-intro">
            <p class="eyebrow">Stay in the loop</p>
            <h1>Join the email list</h1>
            <p class="page-description">Sign up to hear about new music and updates from the store demo.</p>
        </section>

        <section class="panel">
            <p class="notice">Today's date: <strong><c:out value="${requestScope.currentDate}"/></strong></p>
            <c:url var="emailListUrl" value="/emailList"/>
            <c:if test="${not empty emailListError}">
                <p class="alert" role="alert"><strong><c:out value="${emailListError}"/></strong></p>
            </c:if>

            <form class="form-stack" action="<c:out value='${emailListUrl}'/>" method="post">
                <div class="field">
                    <label for="firstName">First name</label>
                    <input id="firstName" name="firstName" type="text" autocomplete="given-name" required
                           value="<c:out value='${param.firstName}'/>">
                </div>
                <div class="field">
                    <label for="lastName">Last name</label>
                    <input id="lastName" name="lastName" type="text" autocomplete="family-name" required
                           value="<c:out value='${param.lastName}'/>">
                </div>
                <div class="field">
                    <label for="email">Email address</label>
                    <input id="email" name="email" type="email" autocomplete="email" required
                           value="<c:out value='${param.email}'/>">
                </div>
                <div class="actions">
                    <input type="submit" value="Join the list">
                    <a class="button button-secondary" href="${pageContext.request.contextPath}/loadProducts">Back to store</a>
                </div>
            </form>
        </section>
    </main>
    <%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>
