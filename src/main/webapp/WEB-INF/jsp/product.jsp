<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en" data-ctx="${pageContext.request.contextPath}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${medicine.name} – MedicQuick</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="common/navbar.jsp" %>

<div class="page-wrapper">
    <!-- Breadcrumb -->
    <div style="display:flex;align-items:center;gap:.5rem;font-size:.85rem;color:#64748b;margin-bottom:1.5rem;">
        <a href="${pageContext.request.contextPath}/home" style="color:var(--primary)">Home</a>
        <span>›</span>
        <a href="${pageContext.request.contextPath}/home?category=${medicine.category}" style="color:var(--primary)">${medicine.category}</a>
        <span>›</span>
        <span>${medicine.name}</span>
    </div>

    <c:if test="${not empty sessionScope.success}">
        <div class="alert alert-success" data-auto-dismiss>✓ ${sessionScope.success}</div>
        <c:remove var="success" scope="session"/>
    </c:if>
    <c:if test="${not empty sessionScope.error}">
        <div class="alert alert-error" data-auto-dismiss>⚠ ${sessionScope.error}</div>
        <c:remove var="error" scope="session"/>
    </c:if>

    <div class="product-detail">
        <!-- Image -->
        <div class="product-img-wrapper">
            <img src="${pageContext.request.contextPath}/images/medicines/${medicine.image}"
                 alt="${medicine.name}"
                 onerror="this.src='${pageContext.request.contextPath}/images/default-medicine.png'"
                 style="max-height:360px;object-fit:contain;margin:0 auto;">
            <c:if test="${medicine.requiresPrescription}">
                <div style="margin-top:1rem;">
                    <span class="badge badge-prescription" style="font-size:.9rem;padding:.4rem 1rem;">📋 Prescription Required</span>
                </div>
            </c:if>
        </div>

        <!-- Info -->
        <div class="product-info">
            <span class="product-category-tag">${medicine.category}</span>
            <h1 class="product-name" style="margin-top:.5rem;">${medicine.name}</h1>

            <div class="product-price">
                ₹<fmt:formatNumber value="${medicine.price}" pattern="#,##0.00"/>
                <span style="font-size:.9rem;color:#64748b;font-weight:400;"> / unit</span>
            </div>

            <div class="product-meta">
                <div class="meta-item">
                    <div class="meta-key">Manufacturer</div>
                    <div class="meta-val">${medicine.manufacturer}</div>
                </div>
                <div class="meta-item">
                    <div class="meta-key">Category</div>
                    <div class="meta-val">${medicine.category}</div>
                </div>
                <div class="meta-item">
                    <div class="meta-key">Availability</div>
                    <div class="meta-val">
                        <c:choose>
                            <c:when test="${medicine.outOfStock}"><span style="color:#ef4444;">Out of Stock</span></c:when>
                            <c:when test="${medicine.lowStock}"><span style="color:#f59e0b;">Low Stock (${medicine.stock} left)</span></c:when>
                            <c:otherwise><span style="color:#10b981;">In Stock (${medicine.stock})</span></c:otherwise>
                        </c:choose>
                    </div>
                </div>
                <div class="meta-item">
                    <div class="meta-key">Prescription</div>
                    <div class="meta-val">${medicine.requiresPrescription ? 'Required' : 'Not Required'}</div>
                </div>
            </div>

            <p class="product-desc">${medicine.description}</p>

            <c:if test="${medicine.requiresPrescription}">
                <div class="alert alert-warning">
                    ⚠ This medicine requires a valid prescription. Please upload your prescription after placing the order.
                </div>
            </c:if>

            <c:choose>
                <c:when test="${medicine.outOfStock}">
                    <button class="btn btn-primary btn-block" disabled>Out of Stock</button>
                </c:when>
                <c:otherwise>
                    <div class="qty-row">
                        <label style="font-weight:600;">Quantity:</label>
                        <div class="qty-control">
                            <button class="qty-btn" onclick="changeQty(-1)">−</button>
                            <input type="number" id="productQty" class="qty-input" value="1" min="1" max="${medicine.stock}">
                            <button class="qty-btn" onclick="changeQty(1)">+</button>
                        </div>
                    </div>
                    <button class="btn btn-primary btn-block"
                            onclick="addToCart(${medicine.id}, document.getElementById('productQty').value)">
                        🛒 Add to Cart
                    </button>
                </c:otherwise>
            </c:choose>

            <div style="margin-top:1.5rem;padding:1rem;background:var(--bg);border-radius:var(--radius-sm);">
                <div style="display:flex;gap:1.5rem;flex-wrap:wrap;">
                    <span style="font-size:.85rem;color:#64748b;">✓ Genuine product</span>
                    <span style="font-size:.85rem;color:#64748b;">✓ Secure payment</span>
                    <span style="font-size:.85rem;color:#64748b;">✓ Fast delivery</span>
                </div>
            </div>
        </div>
    </div>
</div>

<div id="toastContainer" class="toast-container"></div>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
