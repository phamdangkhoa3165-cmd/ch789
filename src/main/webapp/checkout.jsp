<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Checkout</title>
    <link rel="stylesheet" href="main.css" type="text/css">
</head>
<body>
    <h1>Checkout</h1>

    <h2>Order summary</h2>
    <table class="cart-table">
        <thead>
        <tr>
            <th>Description</th>
            <th>Quantity</th>
            <th>Amount</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="item" items="${cart.items}">
            <tr>
                <td><c:out value="${item.product.description}"/></td>
                <td><c:out value="${item.quantity}"/></td>
                <td><c:out value="${item.totalCurrencyFormat}"/></td>
            </tr>
        </c:forEach>
        <tr>
            <th colspan="2">Total</th>
            <td><strong><c:out value="${cart.totalCurrencyFormat}"/></strong></td>
        </tr>
        </tbody>
    </table>

    <c:if test="${not empty checkoutError}">
        <p role="alert"><strong><c:out value="${checkoutError}"/></strong></p>
    </c:if>

    <h2>Delivery details</h2>
    <form action="cart" method="post">
        <input type="hidden" name="action" value="placeOrder">

        <p>
            <label for="fullName">Full name:</label><br>
            <input id="fullName" name="fullName" type="text" required
                   value="<c:out value='${param.fullName}'/>">
        </p>
        <p>
            <label for="email">Email address:</label><br>
            <input id="email" name="email" type="email" required
                   value="<c:out value='${param.email}'/>">
        </p>
        <p>
            <label for="address">Street address:</label><br>
            <input id="address" name="address" type="text" required
                   value="<c:out value='${param.address}'/>">
        </p>
        <p>
            <label for="city">City:</label><br>
            <input id="city" name="city" type="text" required
                   value="<c:out value='${param.city}'/>">
        </p>
        <p>
            <label for="postalCode">Postal code:</label><br>
            <input id="postalCode" name="postalCode" type="text" required
                   value="<c:out value='${param.postalCode}'/>">
        </p>
        <p>Payment: Cash on delivery</p>
        <input type="submit" value="Place Order">
    </form>

    <form action="cart" method="post" class="view-cart">
        <input type="hidden" name="action" value="cart">
        <input type="submit" value="Back to Cart">
    </form>
</body>
</html>
