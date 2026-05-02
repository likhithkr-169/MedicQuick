<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en" data-ctx="${pageContext.request.contextPath}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Medicine – MedicQuick Admin</title>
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
                <span class="topbar-title">Add Medicine</span>
            </div>
            <a href="${pageContext.request.contextPath}/admin/medicine/list" class="topbar-btn topbar-btn-ghost">← Back to List</a>
        </div>

        <div class="admin-content">
            <c:if test="${not empty sessionScope.error}">
                <div class="alert alert-error" data-auto-dismiss>⚠ ${sessionScope.error}</div>
                <c:remove var="error" scope="session"/>
            </c:if>

            <div class="admin-form-card">
                <h2>Add New Medicine</h2>
                <form action="${pageContext.request.contextPath}/admin/medicine/save" method="post" enctype="multipart/form-data" novalidate>
                    <div class="form-section">
                        <div class="form-section-title">Basic Information</div>
                        <div class="admin-form-grid">
                            <div class="form-group">
                                <label class="form-label">Medicine Name <span class="required">*</span></label>
                                <input type="text" name="name" class="form-control" required placeholder="e.g. Paracetamol 500mg">
                            </div>
                            <div class="form-group">
                                <label class="form-label">Manufacturer</label>
                                <input type="text" name="manufacturer" class="form-control" placeholder="e.g. Sun Pharma">
                            </div>
                            <div class="form-group">
                                <label class="form-label">Category <span class="required">*</span></label>
                                <select name="category" id="categorySelect" class="form-control form-select" required>
                                    <option value="">-- Select Category --</option>
                                    <c:forEach var="cat" items="${categories}">
                                        <option value="${cat}">${cat}</option>
                                    </c:forEach>
                                    <option value="__new__">+ Add New Category</option>
                                </select>
                            </div>
                            <div class="form-group" id="newCategoryWrapper" style="display:none;">
                                <label class="form-label">New Category Name</label>
                                <input type="text" name="newCategory" class="form-control" placeholder="Enter new category">
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Description</label>
                            <textarea name="description" class="form-control" rows="3" placeholder="Brief description of the medicine, usage, etc."></textarea>
                        </div>
                    </div>

                    <div class="form-section">
                        <div class="form-section-title">Pricing & Stock</div>
                        <div class="admin-form-grid">
                            <div class="form-group">
                                <label class="form-label">Price (₹) <span class="required">*</span></label>
                                <input type="number" name="price" class="form-control" step="0.01" min="0" required placeholder="0.00">
                            </div>
                            <div class="form-group">
                                <label class="form-label">Stock Quantity <span class="required">*</span></label>
                                <input type="number" name="stock" class="form-control" min="0" required placeholder="0">
                            </div>
                        </div>
                    </div>

                    <div class="form-section">
                        <div class="form-section-title">Media & Options</div>
                        <div class="admin-form-grid">
                            <div class="form-group">
                                <label class="form-label">Medicine Image</label>
                                <input type="file" name="image" id="medicineImageInput" class="form-control" accept="image/*">
                                <div class="form-hint">JPG, PNG (Max 5MB). Leave blank for default image.</div>
                                <img id="imagePreview" class="image-preview" style="margin-top:.75rem;display:none;" alt="Preview">
                            </div>
                            <div class="form-group" style="display:flex;align-items:center;padding-top:1.5rem;">
                                <label class="form-check">
                                    <input type="checkbox" name="requiresPrescription" value="on">
                                    <div>
                                        <div style="font-weight:600;">Requires Prescription</div>
                                        <div style="font-size:.82rem;color:#64748b;">Check if doctor's prescription is required</div>
                                    </div>
                                </label>
                            </div>
                        </div>
                    </div>

                    <div style="display:flex;gap:1rem;">
                        <button type="submit" class="btn btn-primary">💾 Save Medicine</button>
                        <a href="${pageContext.request.contextPath}/admin/medicine/list" class="btn btn-outline-primary">Cancel</a>
                    </div>
                </form>
            </div>
        </div>
    </main>
</div>
<script src="${pageContext.request.contextPath}/js/admin.js"></script>
</body>
</html>
