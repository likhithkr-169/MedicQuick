<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en" data-ctx="${pageContext.request.contextPath}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Browse Medicines – MedicQuick</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="common/navbar.jsp" %>

<!-- Flash messages -->
<div style="max-width:1280px;margin:1rem auto;padding:0 1.5rem;">
    <c:if test="${not empty sessionScope.success}">
        <div class="alert alert-success" data-auto-dismiss>✓ ${sessionScope.success}</div>
        <c:remove var="success" scope="session"/>
    </c:if>
    <c:if test="${not empty sessionScope.error}">
        <div class="alert alert-error" data-auto-dismiss>⚠ ${sessionScope.error}</div>
        <c:remove var="error" scope="session"/>
    </c:if>
</div>

<div class="page-wrapper">
    <!-- Page Header -->
    <div class="page-header">
        <div>
            <h1 class="page-title">
                <c:choose>
                    <c:when test="${not empty keyword}">Search: "${keyword}"</c:when>
                    <c:when test="${not empty category}">${category}</c:when>
                    <c:otherwise>All Medicines</c:otherwise>
                </c:choose>
            </h1>
            <p class="page-subtitle">${totalCount} product(s) found</p>
        </div>
    </div>

    <!-- Category Filter Bar -->
    <div class="filter-bar">
        <span class="filter-label">Category:</span>
        <div class="filter-tags">
            <a href="${pageContext.request.contextPath}/home"
               class="filter-tag ${empty category && empty keyword ? 'active' : ''}">All</a>
            <c:forEach var="cat" items="${categories}">
                <a href="${pageContext.request.contextPath}/home?category=${cat}"
                   class="filter-tag ${category == cat ? 'active' : ''}">${cat}</a>
            </c:forEach>
        </div>
    </div>

    <!-- Medicine Grid -->
    <c:choose>
        <c:when test="${empty medicines}">
            <div class="empty-state">
                <div class="empty-icon">💊</div>
                <h3>No medicines found</h3>
                <p>Try a different search term or browse all categories.</p>
                <a href="${pageContext.request.contextPath}/home" class="btn btn-primary mt-2">Browse All</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="medicine-grid">
                <c:forEach var="med" items="${medicines}">
                    <div class="medicine-card">
                        <a href="${pageContext.request.contextPath}/medicine/detail?id=${med.id}">
                            <img class="medicine-img"
                                 src="${pageContext.request.contextPath}/images/medicines/${med.image}"
                                 alt="${med.name}"
                                 onerror="this.src='${pageContext.request.contextPath}/images/default-medicine.png'">
                        </a>
                        <div class="medicine-body">
                            <div class="medicine-category">${med.category}</div>
                            <a href="${pageContext.request.contextPath}/medicine/detail?id=${med.id}">
                                <div class="medicine-name">${med.name}</div>
                            </a>
                            <div class="medicine-manufacturer">${med.manufacturer}</div>

                            <div style="margin:.5rem 0;display:flex;gap:.4rem;flex-wrap:wrap;">
                                <c:if test="${med.requiresPrescription}">
                                    <span class="badge badge-prescription">Rx Required</span>
                                </c:if>
                                <c:choose>
                                    <c:when test="${med.outOfStock}"><span class="badge badge-out-of-stock">Out of Stock</span></c:when>
                                    <c:when test="${med.lowStock}"><span class="badge badge-low-stock">Low Stock (${med.stock})</span></c:when>
                                </c:choose>
                            </div>

                            <div class="medicine-footer">
                                <div class="medicine-price">
                                    <span class="currency">₹</span><fmt:formatNumber value="${med.price}" pattern="#,##0.00"/>
                                </div>
                                <button class="add-to-cart-btn"
                                        onclick="addToCart(${med.id})"
                                        title="Add to cart"
                                        ${med.outOfStock ? 'disabled' : ''}>+</button>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>

            <!-- Pagination -->
            <c:if test="${totalPages > 1}">
                <div class="pagination">
                    <c:if test="${currentPage > 1}">
                        <a href="?<c:if test="${not empty keyword}">q=${keyword}&</c:if><c:if test="${not empty category}">category=${category}&</c:if>page=${currentPage - 1}"
                           class="page-btn">‹</a>
                    </c:if>
                    <c:forEach begin="1" end="${totalPages}" var="p">
                        <a href="?<c:if test="${not empty keyword}">q=${keyword}&</c:if><c:if test="${not empty category}">category=${category}&</c:if>page=${p}"
                           class="page-btn ${p == currentPage ? 'active' : ''}">${p}</a>
                    </c:forEach>
                    <c:if test="${currentPage < totalPages}">
                        <a href="?<c:if test="${not empty keyword}">q=${keyword}&</c:if><c:if test="${not empty category}">category=${category}&</c:if>page=${currentPage + 1}"
                           class="page-btn">›</a>
                    </c:if>
                </div>
            </c:if>
        </c:otherwise>
    </c:choose>
</div>

<!-- Footer -->
<footer class="footer" style="margin-top:3rem;">
    <div style="max-width:1280px;margin:0 auto;text-align:center;padding:.5rem 0;">
        <p style="color:#94a3b8;font-size:.9rem;">© 2025 MedicQuick. All rights reserved. | Genuine medicines at best prices.</p>
    </div>
</footer>

<div id="toastContainer" class="toast-container"></div>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
