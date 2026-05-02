<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<nav class="navbar">
    <div class="nav-container">
        <!-- Brand -->
        <a class="nav-brand" href="${pageContext.request.contextPath}/home">
            <span class="brand-icon">💊</span> MedicQuick
        </a>

        <!-- Search -->
        <form class="nav-search" action="${pageContext.request.contextPath}/home" method="get">
            <span class="search-icon">🔍</span>
            <input type="text" id="searchInput" name="q"
                   placeholder="Search medicines..." autocomplete="off"
                   value="${keyword}">
            <ul class="search-suggestions" id="searchSuggestions"></ul>
        </form>

        <!-- Links -->
        <div class="nav-links">
            <a class="nav-link" href="${pageContext.request.contextPath}/home"><span>🏠</span><span>Home</span></a>
            <a class="nav-link" href="${pageContext.request.contextPath}/cart/view">
                <span>🛒</span><span>Cart</span>
                <c:if test="${cartCount > 0}">
                    <span class="cart-badge" id="cartBadge">${cartCount}</span>
                </c:if>
                <c:if test="${cartCount == 0 || cartCount == null}">
                    <span class="cart-badge" id="cartBadge" style="display:none">0</span>
                </c:if>
            </a>
            <a class="nav-link" href="${pageContext.request.contextPath}/order/history"><span>📦</span><span>Orders</span></a>

            <div class="nav-user">
                <button class="nav-user-btn">
                    👤 ${sessionScope.user.name.split(' ')[0]} ▾
                </button>
                <div class="dropdown-menu">
                    <a href="${pageContext.request.contextPath}/profile/view">👤 My Profile</a>
                    <a href="${pageContext.request.contextPath}/order/history">📦 My Orders</a>
                    <a href="${pageContext.request.contextPath}/prescription/list">📋 Prescriptions</a>
                    <c:if test="${sessionScope.user.admin}">
                        <div class="dropdown-divider"></div>
                        <a href="${pageContext.request.contextPath}/admin/dashboard">⚙ Admin Panel</a>
                    </c:if>
                    <div class="dropdown-divider"></div>
                    <a href="${pageContext.request.contextPath}/logout">🚪 Logout</a>
                </div>
            </div>
        </div>
    </div>
</nav>
