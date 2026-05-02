<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en" data-ctx="${pageContext.request.contextPath}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Medicine – MedicQuick Admin</title>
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
                <span class="topbar-title">Edit Medicine</span>
            </div>
            <a href="${pageContext.request.contextPath}/admin/medicine/list" class="topbar-btn topbar-btn-ghost">← Back to List</a>
        </div>

        <div class="admin-content">
            <c:if test="${not empty sessionScope.error}">
                <div class="alert alert-error" data-auto-dismiss>⚠ ${sessionScope.error}</div>
                <c:remove var="error" scope="session"/>
            </c:if>

            <div class="admin-form-card">
                <h2>Edit: ${medicine.name}</h2>
                <form action="${pageContext.request.contextPath}/admin/medicine/update" method="post" enctype="multipart/form-data" novalidate>
                    <input type="hidden" name="id" value="${medicine.id}">

                    <div class="form-section">
                        <div class="form-section-title">Basic Information</div>
                        <div class="admin-form-grid">
                            <div class="form-group">
                                <label class="form-label">Medicine Name <span class="required">*</span></label>
                                <input type="text" name="name" class="form-control" required value="${medicine.name}">
                            </div>
                            <div class="form-group">
                                <label class="form-label">Manufacturer</label>
                                <input type="text" name="manufacturer" class="form-control" value="${medicine.manufacturer}">
                            </div>
                            <div class="form-group">
                                <label class="form-label">Category <span class="required">*</span></label>
                                <select name="category" id="categorySelect" class="form-control form-select" required>
                                    <option value="">-- Select Category --</option>
                                    <c:forEach var="cat" items="${categories}">
                                        <option value="${cat}" ${medicine.category == cat ? 'selected' : ''}>${cat}</option>
                                    </c:forEach>
                                    <option value="__new__">+ Add New Category</option>
                                </select>
                            </div>
                            <div class="form-group" id="newCategoryWrapper" style="display:none;">
                                <label class="form-label">New Category Name</label>
                                <input type="text" name="newCategory" class="form-control">
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Description</label>
                            <textarea name="description" class="form-control" rows="3">${medicine.description}</textarea>
                        </div>
                    </div>

                    <div class="form-section">
                        <div class="form-section-title">Pricing & Stock</div>
                        <div class="admin-form-grid">
                            <div class="form-group">
                                <label class="form-label">Price (₹) <span class="required">*</span></label>
                                <input type="number" name="price" class="form-control" step="0.01" min="0" required value="${medicine.price}">
                            </div>
                            <div class="form-group">
                                <label class="form-label">Stock Quantity <span class="required">*</span></label>
                                <input type="number" name="stock" class="form-control" min="0" required value="${medicine.stock}">
                            </div>
                        </div>
                    </div>

                    <div class="form-section">
                        <div class="form-section-title">Media & Options</div>
                        <div class="admin-form-grid">
                            <div class="form-group">
                                <label class="form-label">Current Image</label>
                                <img src="${pageContext.request.contextPath}/images/medicines/${medicine.image}"
                                     id="imagePreview" class="image-preview"
                                     onerror="this.src='${pageContext.request.contextPath}/images/default-medicine.png'"
                                     style="display:block;">
                                <label class="form-label" style="margin-top:.75rem;">Replace Image (optional)</label>
                                <input type="file" name="image" id="medicineImageInput" class="form-control" accept="image/*">
                                <div class="form-hint">Leave blank to keep current image</div>
                            </div>
                            <div class="form-group" style="display:flex;align-items:center;padding-top:1.5rem;">
                                <label class="form-check">
                                    <input type="checkbox" name="requiresPrescription" value="on"
                                           ${medicine.requiresPrescription ? 'checked' : ''}>
                                    <div>
                                        <div style="font-weight:600;">Requires Prescription</div>
                                        <div style="font-size:.82rem;color:#64748b;">Check if doctor's prescription is required</div>
                                    </div>
                                </label>
                            </div>
                        </div>
                    </div>

                    <div style="display:flex;gap:1rem;">
                        <button type="submit" class="btn btn-primary">💾 Update Medicine</button>
                        <a href="${pageContext.request.contextPath}/admin/medicine/list" class="btn btn-outline-primary">Cancel</a>
                        <a href="${pageContext.request.contextPath}/admin/medicine/delete?id=${medicine.id}"
                           class="btn btn-danger" style="margin-left:auto;"
                           data-confirm="Delete '${medicine.name}'? This cannot be undone.">🗑 Delete</a>
                    </div>
                </form>
            </div>
        </div>
    </main>
</div>
<script src="${pageContext.request.contextPath}/js/admin.js"></script>
</body>
</html>
