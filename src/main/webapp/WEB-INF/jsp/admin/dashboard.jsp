<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en" data-ctx="${pageContext.request.contextPath}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard – MedicQuick Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
</head>
<body>
<div class="admin-layout">
    <%@ include file="layout.jsp" %>

    <main class="admin-main">
        <!-- Topbar -->
        <div class="admin-topbar">
            <div style="display:flex;align-items:center;gap:.75rem;">
                <button class="topbar-btn topbar-btn-ghost sidebar-toggle" id="sidebarToggle">☰</button>
                <span class="topbar-title">Dashboard</span>
            </div>
            <div class="topbar-actions">
                <a href="${pageContext.request.contextPath}/admin/medicine/add" class="topbar-btn topbar-btn-primary">+ Add Medicine</a>
            </div>
        </div>

        <div class="admin-content">
            <c:if test="${not empty sessionScope.success}">
                <div class="alert alert-success" data-auto-dismiss>✓ ${sessionScope.success}</div>
                <c:remove var="success" scope="session"/>
            </c:if>

            <!-- Stats -->
            <div class="stats-grid">
                <div class="stat-card blue">
                    <div class="stat-icon blue">👥</div>
                    <div class="stat-info">
                        <div class="stat-label">Total Users</div>
                        <div class="stat-value">${totalUsers}</div>
                        <div class="stat-change">Registered customers</div>
                    </div>
                </div>
                <div class="stat-card green">
                    <div class="stat-icon green">💊</div>
                    <div class="stat-info">
                        <div class="stat-label">Total Medicines</div>
                        <div class="stat-value">${totalMedicines}</div>
                        <div class="stat-change">Active products</div>
                    </div>
                </div>
                <div class="stat-card amber">
                    <div class="stat-icon amber">📦</div>
                    <div class="stat-info">
                        <div class="stat-label">Total Orders</div>
                        <div class="stat-value">${totalOrders}</div>
                        <div class="stat-change">All time</div>
                    </div>
                </div>
                <div class="stat-card red">
                    <div class="stat-icon red">💰</div>
                    <div class="stat-info">
                        <div class="stat-label">Revenue</div>
                        <div class="stat-value">₹<fmt:formatNumber value="${totalRevenue}" pattern="#,##0"/></div>
                        <div class="stat-change">Confirmed orders</div>
                    </div>
                </div>
            </div>

            <div style="display:grid;grid-template-columns:1fr 320px;gap:1.5rem;">
                <!-- Recent Orders -->
                <div class="table-card">
                    <div class="table-header">
                        <span class="table-title">Recent Orders</span>
                        <a href="${pageContext.request.contextPath}/admin/order/list"
                           class="topbar-btn topbar-btn-ghost" style="font-size:.82rem;padding:.35rem .8rem;">View All →</a>
                    </div>
                    <table class="admin-table">
                        <thead>
                            <tr>
                                <th>Order #</th>
                                <th>Customer</th>
                                <th>Amount</th>
                                <th>Status</th>
                                <th>Date</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="order" items="${recentOrders}">
                                <tr>
                                    <td><a href="${pageContext.request.contextPath}/admin/order/detail?id=${order.id}" style="color:var(--primary);font-weight:600;">#${order.id}</a></td>
                                    <td>${order.userName}</td>
                                    <td>₹<fmt:formatNumber value="${order.totalAmount}" pattern="#,##0.00"/></td>
                                    <td><span class="status-badge status-${order.status}">${order.status}</span></td>
                                    <td><fmt:formatDate value="${order.createdAt}" pattern="dd MMM yy"/></td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty recentOrders}">
                                <tr><td colspan="5" style="text-align:center;color:#64748b;padding:2rem;">No orders yet</td></tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>

                <!-- Low Stock Alert -->
                <div class="table-card">
                    <div class="table-header">
                        <span class="table-title">⚠ Low Stock Alert</span>
                    </div>
                    <c:choose>
                        <c:when test="${empty lowStockItems}">
                            <div style="padding:2rem;text-align:center;color:#64748b;font-size:.9rem;">
                                ✓ All medicines are well stocked
                            </div>
                        </c:when>
                        <c:otherwise>
                            <ul class="stock-alert-list">
                                <c:forEach var="med" items="${lowStockItems}">
                                    <li class="stock-alert-item">
                                        <span style="font-size:.88rem;font-weight:500;">${med.name}</span>
                                        <span class="stock-count ${med.stock == 0 ? 'zero' : 'low'}">
                                            ${med.stock == 0 ? 'OUT' : med.stock}
                                        </span>
                                    </li>
                                </c:forEach>
                            </ul>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </main>
</div>
<script src="${pageContext.request.contextPath}/js/admin.js"></script>
</body>
</html>
