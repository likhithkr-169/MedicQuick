<%-- Admin sidebar include --%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!-- Sidebar Overlay -->
<div class="sidebar-overlay" id="sidebarOverlay"></div>

<!-- Sidebar -->
<aside class="admin-sidebar" id="adminSidebar">
    <div class="sidebar-header">
        <div class="sidebar-brand">
            💊 MedicQuick
            <span class="sidebar-badge">ADMIN</span>
        </div>
    </div>

    <nav class="sidebar-nav">
        <div class="nav-section-label">Main</div>
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="sidebar-nav-item">
            <span class="nav-icon">📊</span> Dashboard
        </a>

        <div class="nav-section-label">Catalog</div>
        <a href="${pageContext.request.contextPath}/admin/medicine/list" class="sidebar-nav-item">
            <span class="nav-icon">💊</span> Medicines
        </a>
        <a href="${pageContext.request.contextPath}/admin/medicine/add" class="sidebar-nav-item">
            <span class="nav-icon">➕</span> Add Medicine
        </a>

        <div class="nav-section-label">Operations</div>
        <a href="${pageContext.request.contextPath}/admin/order/list" class="sidebar-nav-item">
            <span class="nav-icon">📦</span> Orders
        </a>
        <a href="${pageContext.request.contextPath}/admin/user/list" class="sidebar-nav-item">
            <span class="nav-icon">👥</span> Users
        </a>

        <div class="nav-section-label">Tools</div>
        <a href="${pageContext.request.contextPath}/home" class="sidebar-nav-item">
            <span class="nav-icon">🏪</span> View Store
        </a>
    </nav>

    <div class="sidebar-footer">
        <a href="${pageContext.request.contextPath}/logout" class="sidebar-user">
            <div class="sidebar-avatar">${sessionScope.user.name.substring(0,1)}</div>
            <div class="sidebar-user-info">
                <div class="sidebar-user-name">${sessionScope.user.name}</div>
                <div class="sidebar-user-role">Administrator</div>
            </div>
            <span style="color:#64748b;font-size:.8rem;">→</span>
        </a>
    </div>
</aside>
