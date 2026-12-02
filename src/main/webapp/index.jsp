<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Music Store | Albums</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/main.css" type="text/css">
</head>
<body>
    <%@ include file="/WEB-INF/jspf/header.jspf" %>
    <main class="page-shell">
        <section class="page-intro">
            <p class="eyebrow">Find your next favorite</p>
            <h1>Music albums</h1>
            <p class="page-description">Browse the collection, add an album to your cart, and enjoy the music.</p>
        </section>

        <c:if test="${not empty cookie.userFirstName.value}">
            <p class="welcome-note">Welcome back, <strong><c:out value="${cookie.userFirstName.value}"/></strong>!</p>
        </c:if>
        <c:if test="${not empty cookie.userEmail.value}">
            <p class="notice">Registered email: <strong><c:out value="${cookie.userEmail.value}"/></strong></p>
        </c:if>

        <section class="panel" aria-labelledby="album-list-title">
            <h2 id="album-list-title">Available albums</h2>
            <c:choose>
                <c:when test="${not empty sessionScope.products}">
                    <div class="table-wrap">
                        <table class="cart-CD">
                            <thead>
                            <tr>
                                <th>Description</th>
                                <th class="right">Price</th>
                                <th><span class="visually-hidden">Action</span></th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="product" items="${sessionScope.products}">
                                <tr>
                                    <td><strong><c:out value="${product.description}"/></strong></td>
                                    <td class="right price-cell"><c:out value="${product.priceCurrencyFormat}"/></td>
                                    <td>
                                        <form class="inline-form" action="cart" method="post">
                                            <input type="hidden" name="productCode"
                                                   value="<c:out value='${product.code}'/>">
                                            <input type="hidden" name="quantity" value="1">
                                            <input type="hidden" name="action" value="cart">
                                            <input type="submit" value="Add to cart">
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:when>
                <c:otherwise>
                    <p class="notice">There are no albums to display right now.</p>
                </c:otherwise>
            </c:choose>
            <div class="content-links">
                <a href="${pageContext.request.contextPath}/cart">View your cart</a>
                <a href="${pageContext.request.contextPath}/download">Browse downloads</a>
                <a href="${pageContext.request.contextPath}/emailList">Join the email list</a>
            </div>
        </section>
    </main>
    <%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>
