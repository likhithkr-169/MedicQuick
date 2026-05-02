<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en" data-ctx="${pageContext.request.contextPath}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile – MedicQuick</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="common/navbar.jsp" %>

<div class="page-wrapper">
    <c:if test="${not empty sessionScope.success}">
        <div class="alert alert-success" data-auto-dismiss>✓ ${sessionScope.success}</div>
        <c:remove var="success" scope="session"/>
    </c:if>
    <c:if test="${not empty sessionScope.error}">
        <div class="alert alert-error" data-auto-dismiss>⚠ ${sessionScope.error}</div>
        <c:remove var="error" scope="session"/>
    </c:if>

    <div class="profile-grid">
        <!-- Sidebar -->
        <div class="profile-sidebar">
            <div class="profile-avatar">${sessionScope.user.name.substring(0,1).toUpperCase()}</div>
            <div class="profile-name">${sessionScope.user.name}</div>
            <div class="profile-email">${sessionScope.user.email}</div>
            <div style="margin-top:.5rem;">
                <span class="badge badge-primary">${sessionScope.user.role}</span>
            </div>
            <div class="profile-nav" style="margin-top:1.5rem;">
                <a href="${pageContext.request.contextPath}/profile/view" class="profile-nav-item active">👤 Personal Info</a>
                <a href="${pageContext.request.contextPath}/order/history" class="profile-nav-item">📦 My Orders</a>
                <a href="${pageContext.request.contextPath}/prescription/list" class="profile-nav-item">📋 Prescriptions</a>
                <a href="${pageContext.request.contextPath}/cart/view" class="profile-nav-item">🛒 Cart</a>
                <div class="divider"></div>
                <a href="${pageContext.request.contextPath}/logout" class="profile-nav-item" style="color:var(--danger);">🚪 Logout</a>
            </div>
        </div>

        <!-- Content -->
        <div>
            <!-- Update Profile -->
            <div class="card" style="margin-bottom:1.5rem;">
                <div class="card-header">
                    <h3 class="card-title">Personal Information</h3>
                </div>
                <form action="${pageContext.request.contextPath}/profile/update" method="post">
                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">Full Name *</label>
                            <input type="text" name="name" class="form-control"
                                   value="${sessionScope.user.name}" required>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Phone Number</label>
                            <input type="tel" name="phone" class="form-control"
                                   value="${sessionScope.user.phone}">
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Email (read-only)</label>
                        <input type="email" class="form-control" value="${sessionScope.user.email}" disabled>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Delivery Address</label>
                        <textarea name="address" class="form-control" rows="3">${sessionScope.user.address}</textarea>
                    </div>
                    <button type="submit" class="btn btn-primary">Save Changes</button>
                </form>
            </div>

            <!-- Change Password -->
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Change Password</h3>
                </div>
                <form action="${pageContext.request.contextPath}/profile/password" method="post">
                    <div class="form-group">
                        <label class="form-label">Current Password *</label>
                        <input type="password" name="currentPassword" class="form-control" required placeholder="Enter current password">
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">New Password *</label>
                            <input type="password" name="newPassword" class="form-control" required placeholder="Min 6 characters">
                        </div>
                        <div class="form-group">
                            <label class="form-label">Confirm New Password *</label>
                            <input type="password" name="confirmNewPassword" class="form-control" required placeholder="Repeat password">
                        </div>
                    </div>
                    <button type="submit" class="btn btn-outline-primary">Update Password</button>
                </form>
            </div>
        </div>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
