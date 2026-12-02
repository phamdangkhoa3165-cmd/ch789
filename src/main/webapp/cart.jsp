<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Your cart | Music Store</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/main.css" type="text/css">
</head>
<body>
    <%@ include file="/WEB-INF/jspf/header.jspf" %>
    <main class="page-shell">
        <section class="page-intro">
            <p class="eyebrow">Your selection</p>
            <h1>Shopping cart</h1>
            <p class="page-description">Review your albums and update quantities before checkout.</p>
        </section>

        <section class="panel">
            <c:choose>
                <c:when test="${not empty cart.items}">
                    <div class="table-wrap">
                        <table class="cart-table">
                            <thead>
                            <tr>
                                <th>Quantity</th>
                                <th>Description</th>
                                <th class="right">Price</th>
                                <th class="right">Amount</th>
                                <th><span class="visually-hidden">Action</span></th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="item" items="${cart.items}">
                                <tr>
                                    <td>
                                        <form class="inline-form" action="cart" method="post">
                                            <input type="hidden" name="action" value="update">
                                            <input type="hidden" name="productCode"
                                                   value="<c:out value='${item.product.code}'/>">
                                            <label class="visually-hidden" for="quantity-${item.product.code}">Quantity for <c:out value="${item.product.description}"/></label>
                                            <input id="quantity-${item.product.code}" type="number" class="qty-input"
                                                   name="quantity" min="0"
                                                   value="<c:out value='${item.quantity}'/>">
                                            <input type="submit" value="Update">
                                        </form>
                                    </td>
                                    <td><strong><c:out value="${item.product.description}"/></strong></td>
                                    <td class="right"><c:out value="${item.product.priceCurrencyFormat}"/></td>
                                    <td class="right price-cell"><c:out value="${item.totalCurrencyFormat}"/></td>
                                    <td>
                                        <c:url var="removeUrl" value="/cart">
                                            <c:param name="action" value="remove"/>
                                            <c:param name="productCode" value="${item.product.code}"/>
                                        </c:url>
                                        <a class="button button-danger" href="<c:out value='${removeUrl}'/>">Remove</a>
                                    </td>
                                </tr>
                            </c:forEach>
                            <tr class="total-row">
                                <th colspan="3">Cart total</th>
                                <td class="right"><c:out value="${cart.totalCurrencyFormat}"/></td>
                                <td></td>
                            </tr>
                            </tbody>
                        </table>
                    </div>
                    <p class="page-description">To change an item's quantity, enter a new amount and select Update. Enter 0 to remove it.</p>
                    <div class="actions">
                        <form action="cart" method="post">
                            <input type="hidden" name="action" value="shop">
                            <input class="button-secondary" type="submit" value="Continue shopping">
                        </form>
                        <form action="cart" method="post">
                            <input type="hidden" name="action" value="checkout">
                            <input type="submit" value="Continue to checkout">
                        </form>
                    </div>
                </c:when>
                <c:otherwise>
                    <p class="notice">Your cart is empty. Browse the album collection to get started.</p>
                    <div class="actions">
                        <a class="button" href="${pageContext.request.contextPath}/loadProducts">Browse albums</a>
                    </div>
                </c:otherwise>
            </c:choose>
        </section>
    </main>
    <%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>
