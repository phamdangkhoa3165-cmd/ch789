<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Your cart</title>
    <link rel="stylesheet" href="main.css" type="text/css">
</head>
<body>
    <h1>Your cart</h1>

    <table class="cart-table">
        <thead>
        <tr>
            <th>Quantity</th>
            <th>Description</th>
            <th>Price</th>
            <th>Amount</th>
            <th></th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="item" items="${cart.items}">
            <tr>
                <td>
                    <form class="qty-form" action="cart" method="post">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="productCode" value="<c:out value='${item.product.code}'/>">
                        <input type="number" class="qty-input" name="quantity" min="0" value="<c:out value='${item.quantity}'/>">
                        <input type="submit" value="Update">
                    </form>
                </td>
                <td><c:out value="${item.product.description}"/></td>
                <td><c:out value="${item.product.priceCurrencyFormat}"/></td>
                <td><c:out value="${item.totalCurrencyFormat}"/></td>
                <td>
                    <c:url var="removeUrl" value="/cart">
                        <c:param name="action" value="remove"/>
                        <c:param name="productCode" value="${item.product.code}"/>
                    </c:url>
                    <a href="<c:out value='${removeUrl}'/>">Remove Item</a>
                </td>
            </tr>
        </c:forEach>
        <tr>
            <th colspan="3">Total</th>
            <td><strong><c:out value="${cart.totalCurrencyFormat}"/></strong></td>
            <td></td>
        </tr>
        </tbody>
    </table>

    <p><strong>To change the quantity</strong>, enter the new quantity and click the Update button.</p>

    <form action="cart" method="post">
        <input type="hidden" name="action" value="shop">
        <input type="submit" value="Continue Shopping">
    </form>
    <form action="cart" method="post">
        <input type="hidden" name="action" value="checkout">
        <input type="submit" value="Checkout">
    </form>
</body>
</html>