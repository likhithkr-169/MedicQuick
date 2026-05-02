<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en" data-ctx="${pageContext.request.contextPath}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Medicines – MedicQuick Admin</title>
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
                <span class="topbar-title">Medicine Inventory</span>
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
            <c:if test="${not empty sessionScope.error}">
                <div class="alert alert-error" data-auto-dismiss>⚠ ${sessionScope.error}</div>
                <c:remove var="error" scope="session"/>
            </c:if>

            <div class="table-card">
                <div class="table-header">
                    <span class="table-title">All Medicines (${medicines.size()})</span>
                    <div class="search-box" style="position:relative;">
                        <span class="search-icon" style="position:absolute;left:.7rem;top:50%;transform:translateY(-50%);color:#94a3b8;">🔍</span>
                        <input type="text" id="medicineSearch" placeholder="Search medicines..."
                               style="padding:.45rem .9rem .45rem 2.2rem;border:1px solid #e2e8f0;border-radius:8px;font-size:.88rem;outline:none;"
                               onkeyup="filterMedicines(this.value)">
                    </div>
                </div>
                <div style="overflow-x:auto;">
                    <table class="admin-table" id="medicinesTable">
                        <thead>
                            <tr>
                                <th>Image</th>
                                <th>Name</th>
                                <th>Category</th>
                                <th>Price</th>
                                <th>Stock</th>
                                <th>Rx</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="med" items="${medicines}">
                                <tr>
                                    <td>
                                        <img class="table-medicine-img"
                                             src="${pageContext.request.contextPath}/images/medicines/${med.image}"
                                             alt="${med.name}"
                                             onerror="this.src='${pageContext.request.contextPath}/images/default-medicine.png'">
                                    </td>
                                    <td>
                                        <div class="medicine-name-cell">${med.name}</div>
                                        <div style="font-size:.78rem;color:#94a3b8;">${med.manufacturer}</div>
                                    </td>
                                    <td>${med.category}</td>
                                    <td>₹<fmt:formatNumber value="${med.price}" pattern="#,##0.00"/></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${med.stock == 0}"><span class="badge badge-out-of-stock">${med.stock}</span></c:when>
                                            <c:when test="${med.stock <= 10}"><span class="badge badge-low-stock">${med.stock}</span></c:when>
                                            <c:otherwise><span style="font-weight:600;color:#10b981;">${med.stock}</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>${med.requiresPrescription ? '✓' : '–'}</td>
                                    <td>
                                        <span class="badge ${med.active ? 'badge-success' : 'badge-out-of-stock'}">
                                            ${med.active ? 'Active' : 'Hidden'}
                                        </span>
                                    </td>
                                    <td>
                                        <div class="table-actions">
                                            <a href="${pageContext.request.contextPath}/admin/medicine/edit?id=${med.id}"
                                               class="action-btn action-btn-edit">Edit</a>
                                            <a href="${pageContext.request.contextPath}/admin/medicine/delete?id=${med.id}"
                                               class="action-btn action-btn-delete"
                                               data-confirm="Delete medicine '${med.name}'?">Delete</a>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </main>
</div>
<script>
function filterMedicines(q) {
    q = q.toLowerCase();
    document.querySelectorAll('#medicinesTable tbody tr').forEach(row => {
        row.style.display = row.textContent.toLowerCase().includes(q) ? '' : 'none';
    });
}
</script>
<script src="${pageContext.request.contextPath}/js/admin.js"></script>
</body>
</html>
