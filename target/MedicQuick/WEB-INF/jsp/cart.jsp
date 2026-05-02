<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en" data-ctx="${pageContext.request.contextPath}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Cart – MedicQuick</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="common/navbar.jsp" %>

<div class="page-wrapper">
    <div class="page-header">
        <div>
            <h1 class="page-title">🛒 Shopping Cart</h1>
            <p class="page-subtitle">${cartCount} item(s) in your cart</p>
        </div>
        <a href="${pageContext.request.contextPath}/home" class="btn btn-outline-primary">Continue Shopping</a>
    </div>

    <c:if test="${not empty sessionScope.success}">
        <div class="alert alert-success" data-auto-dismiss>✓ ${sessionScope.success}</div>
        <c:remove var="success" scope="session"/>
    </c:if>
    <c:if test="${not empty sessionScope.error}">
        <div class="alert alert-error" data-auto-dismiss>⚠ ${sessionScope.error}</div>
        <c:remove var="error" scope="session"/>
    </c:if>

    <c:choose>
        <c:when test="${empty cartItems}">
            <div class="empty-state" style="padding:5rem 2rem;">
                <div class="empty-icon">🛒</div>
                <h3>Your cart is empty</h3>
                <p>Browse our wide range of medicines and add items to your cart.</p>
                <a href="${pageContext.request.contextPath}/home" class="btn btn-primary mt-2">Browse Medicines</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="cart-container">
                <!-- Cart Items -->
                <div class="card">
                    <div class="card-header">
                        <h3 class="card-title">Cart Items</h3>
                    </div>
                    <c:forEach var="item" items="${cartItems}">
                        <div class="cart-item" id="cartItem_${item.medicineId}">
                            <img class="cart-item-img"
                                 src="${pageContext.request.contextPath}/images/medicines/${item.medicine.image}"
                                 alt="${item.medicine.name}"
                                 onerror="this.src='${pageContext.request.contextPath}/images/default-medicine.png'">
                            <div>
                                <a href="${pageContext.request.contextPath}/medicine/detail?id=${item.medicineId}"
                                   class="cart-item-name">${item.medicine.name}</a>
                                <div class="cart-item-meta">${item.medicine.category}</div>
                                <div class="cart-item-meta">₹<fmt:formatNumber value="${item.medicine.price}" pattern="#,##0.00"/> each</div>
                                <c:if test="${item.medicine.requiresPrescription}">
                                    <span class="badge badge-prescription" style="margin-top:.3rem;">Rx Required</span>
                                </c:if>
                            </div>
                            <div style="display:flex;flex-direction:column;align-items:flex-end;gap:.75rem;">
                                <div class="qty-control">
                                    <button class="qty-btn" onclick="updateCartQty(${item.medicineId}, ${item.quantity - 1})">−</button>
                                    <span style="min-width:28px;text-align:center;font-weight:700;">${item.quantity}</span>
                                    <button class="qty-btn" onclick="updateCartQty(${item.medicineId}, ${item.quantity + 1})">+</button>
                                </div>
                                <div style="font-weight:800;color:var(--primary);">
                                    ₹<fmt:formatNumber value="${item.subtotal}" pattern="#,##0.00"/>
                                </div>
                                <button class="btn btn-sm btn-danger" onclick="removeFromCart(${item.medicineId})">Remove</button>
                            </div>
                        </div>
                    </c:forEach>
                </div>

                <!-- Summary -->
                <div class="cart-summary">
                    <h3 class="card-title" style="margin-bottom:1.25rem;">Order Summary</h3>
                    <div class="summary-row">
                        <span>Subtotal (${cartCount} items)</span>
                        <span>₹<fmt:formatNumber value="${subtotal}" pattern="#,##0.00"/></span>
                    </div>
                    <div class="summary-row">
                        <span>Shipping</span>
                        <span>₹<fmt:formatNumber value="${shipping}" pattern="#,##0.00"/></span>
                    </div>
                    <div class="summary-row total">
                        <span>Total</span>
                        <span>₹<fmt:formatNumber value="${total}" pattern="#,##0.00"/></span>
                    </div>
                    <a href="${pageContext.request.contextPath}/order/checkout"
                       class="btn btn-primary btn-block" style="margin-top:1.25rem;">
                        Proceed to Checkout →
                    </a>
                    <div style="margin-top:1rem;padding:1rem;background:var(--bg);border-radius:8px;font-size:.82rem;color:#64748b;">
                        <p>✓ Secure checkout</p>
                        <p>✓ Cash on delivery available</p>
                        <p>✓ Free returns within 7 days</p>
                    </div>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<div id="toastContainer" class="toast-container"></div>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
