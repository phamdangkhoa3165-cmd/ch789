<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Music Store</title>
    <link rel="stylesheet" href="main.css" type="text/css">
</head>
<body>
    <h1>Music Store</h1>

    <c:if test="${not empty cookie.userFirstName.value}">
        <p>Welcome back, <strong><c:out value="${cookie.userFirstName.value}"/></strong>!</p>
    </c:if>
    <c:if test="${not empty cookie.userEmail.value}">
        <p><strong>User Email:</strong> <c:out value="${cookie.userEmail.value}"/></p>
    </c:if>

    <h2>CD list</h2>
    <table class="cart-CD">
        <thead>
        <tr>
            <th>Description</th>
            <th class="right">Price</th>
            <th></th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="product" items="${sessionScope.products}">
            <tr>
                <td><c:out value="${product.description}"/></td>
                <td class="right"><c:out value="${product.priceCurrencyFormat}"/></td>
                <td>
                    <form action="cart" method="post">
                        <input type="hidden" name="productCode"
                               value="<c:out value='${product.code}'/>">
                        <input type="hidden" name="quantity" value="1">
                        <input type="hidden" name="action" value="cart">
                        <input type="submit" value="Add To Cart">
                    </form>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <p><a href="cart">View Cart</a></p>
    <p><a href="register.jsp">Register for downloads</a></p>
    <p><a href="download">Browse album downloads</a></p>
    <p><a href="emailList">Join the email list</a></p>
</body>
</html>
