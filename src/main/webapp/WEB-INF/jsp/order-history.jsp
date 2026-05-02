<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en" data-ctx="${pageContext.request.contextPath}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders – MedicQuick</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="common/navbar.jsp" %>

<div class="page-wrapper">
    <div class="page-header">
        <div>
            <h1 class="page-title">📦 My Orders</h1>
            <p class="page-subtitle">Track and manage your orders</p>
        </div>
        <a href="${pageContext.request.contextPath}/home" class="btn btn-outline-primary">Browse More</a>
    </div>

    <c:if test="${not empty sessionScope.success}">
        <div class="alert alert-success" data-auto-dismiss>✓ ${sessionScope.success}</div>
        <c:remove var="success" scope="session"/>
    </c:if>

    <c:choose>
        <c:when test="${empty orders}">
            <div class="empty-state">
                <div class="empty-icon">📦</div>
                <h3>No orders yet</h3>
                <p>Start shopping and your orders will appear here.</p>
                <a href="${pageContext.request.contextPath}/home" class="btn btn-primary mt-2">Shop Now</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="card">
                <table class="order-table">
                    <thead>
                        <tr>
                            <th>Order #</th>
                            <th>Date</th>
                            <th>Amount</th>
                            <th>Payment</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="order" items="${orders}">
                            <tr>
                                <td><strong>#${order.id}</strong></td>
                                <td><fmt:formatDate value="${order.createdAt}" pattern="dd MMM yyyy, hh:mm a"/></td>
                                <td><strong>₹<fmt:formatNumber value="${order.totalAmount}" pattern="#,##0.00"/></strong></td>
                                <td>${order.paymentMethod}</td>
                                <td>
                                    <span class="status-badge status-${order.status}">${order.status}</span>
                                </td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/order/detail?id=${order.id}"
                                       class="btn btn-sm btn-outline-primary">View Details</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
