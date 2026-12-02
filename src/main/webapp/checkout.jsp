<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Checkout | Music Store</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/main.css" type="text/css">
</head>
<body>
    <%@ include file="/WEB-INF/jspf/header.jspf" %>
    <main class="page-shell">
        <section class="page-intro">
            <p class="eyebrow">Almost there</p>
            <h1>Checkout</h1>
            <p class="page-description">Confirm your order and enter the delivery details.</p>
        </section>

        <c:if test="${not empty checkoutError}">
            <p class="alert" role="alert"><strong><c:out value="${checkoutError}"/></strong></p>
        </c:if>

        <section class="panel" aria-labelledby="order-summary-title">
            <h2 id="order-summary-title">Order summary</h2>
            <div class="table-wrap">
                <table class="cart-table">
                    <thead>
                    <tr>
                        <th>Description</th>
                        <th class="right">Quantity</th>
                        <th class="right">Amount</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="item" items="${cart.items}">
                        <tr>
                            <td><c:out value="${item.product.description}"/></td>
                            <td class="right"><c:out value="${item.quantity}"/></td>
                            <td class="right"><c:out value="${item.totalCurrencyFormat}"/></td>
                        </tr>
                    </c:forEach>
                    <tr class="total-row">
                        <th colspan="2">Order total</th>
                        <td class="right"><c:out value="${cart.totalCurrencyFormat}"/></td>
                    </tr>
                    </tbody>
                </table>
            </div>
        </section>

        <section class="panel" aria-labelledby="delivery-title">
            <h2 id="delivery-title">Delivery details</h2>
            <form class="form-grid" action="cart" method="post">
                <input type="hidden" name="action" value="placeOrder">
                <div class="field">
                    <label for="fullName">Full name</label>
                    <input id="fullName" name="fullName" type="text" autocomplete="name" required
                           value="<c:out value='${param.fullName}'/>">
                </div>
                <div class="field">
                    <label for="email">Email address</label>
                    <input id="email" name="email" type="email" autocomplete="email" required
                           value="<c:out value='${param.email}'/>">
                </div>
                <div class="field field-full">
                    <label for="address">Street address</label>
                    <input id="address" name="address" type="text" autocomplete="street-address" required
                           value="<c:out value='${param.address}'/>">
                </div>
                <div class="field">
                    <label for="city">City</label>
                    <input id="city" name="city" type="text" autocomplete="address-level2" required
                           value="<c:out value='${param.city}'/>">
                </div>
                <div class="field">
                    <label for="postalCode">Postal code</label>
                    <input id="postalCode" name="postalCode" type="text" autocomplete="postal-code" required
                           value="<c:out value='${param.postalCode}'/>">
                </div>
                <div class="field field-full">
                    <p class="notice">Payment method: Cash on delivery</p>
                </div>
                <div class="field field-full actions">
                    <input type="submit" value="Place order">
                </div>
            </form>
            <div class="actions">
                <form action="cart" method="post">
                    <input type="hidden" name="action" value="cart">
                    <input class="button-secondary" type="submit" value="Back to cart">
                </form>
            </div>
        </section>
    </main>
    <%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>
