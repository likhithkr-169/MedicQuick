<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en" data-ctx="${pageContext.request.contextPath}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Orders – MedicQuick Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
</head>
<body>
<div class="admin-layout">
    <%@ include file="layout.jsp" %>
    <main class="admin-main">
        <div class="admin-topbar">
            <div style="display:flex;align-items:center;gap:.75rem;">
                <button class="topbar-btn topbar-btn-ghost" id="sidebarToggle">☰</button>
                <span class="topbar-title">Orders Management</span>
            </div>
        </div>

        <div class="admin-content">
            <!-- Status Filter -->
            <div style="display:flex;gap:.5rem;margin-bottom:1.5rem;flex-wrap:wrap;">
                <button class="topbar-btn topbar-btn-ghost status-filter-btn ${empty statusFilter ? 'topbar-btn-primary' : ''}" data-status="">All</button>
                <c:forEach var="s" items="${['PENDING','CONFIRMED','PROCESSING','SHIPPED','DELIVERED','CANCELLED']}">
                    <button class="topbar-btn topbar-btn-ghost status-filter-btn ${statusFilter == s ? 'topbar-btn-primary' : ''}" data-status="${s}">${s}</button>
                </c:forEach>
            </div>

            <div class="table-card">
                <div class="table-header">
                    <span class="table-title">Orders (${orders.size()})</span>
                </div>
                <div style="overflow-x:auto;">
                    <table class="admin-table">
                        <thead>
                            <tr>
                                <th>Order #</th>
                                <th>Customer</th>
                                <th>Amount</th>
                                <th>Payment</th>
                                <th>Status</th>
                                <th>Date</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="order" items="${orders}">
                                <tr>
                                    <td><strong>#${order.id}</strong></td>
                                    <td>${order.userName}</td>
                                    <td>₹<fmt:formatNumber value="${order.totalAmount}" pattern="#,##0.00"/></td>
                                    <td>${order.paymentMethod}</td>
                                    <td><span class="status-badge status-${order.status}">${order.status}</span></td>
                                    <td><fmt:formatDate value="${order.createdAt}" pattern="dd MMM yy, HH:mm"/></td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/admin/order/detail?id=${order.id}"
                                           class="action-btn action-btn-view">View</a>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty orders}">
                                <tr><td colspan="7" style="text-align:center;padding:2rem;color:#64748b;">No orders found</td></tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </main>
</div>
<script src="${pageContext.request.contextPath}/js/admin.js"></script>
</body>
</html>
