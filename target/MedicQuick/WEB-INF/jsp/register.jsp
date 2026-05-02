<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en" data-ctx="${pageContext.request.contextPath}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register – MedicQuick</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body { background: linear-gradient(135deg,#e0f2fe,#dbeafe,#ede9fe); min-height: 100vh; display: flex; flex-direction: column; }
        .auth-wrapper { flex: 1; display: flex; align-items: center; justify-content: center; padding: 2rem 1rem; }
        .auth-card { background: #fff; border-radius: 20px; padding: 2.5rem; width: 100%; max-width: 500px; box-shadow: 0 20px 60px rgba(37,99,235,.15); }
        .auth-logo { text-align: center; font-size: 1.5rem; font-weight: 800; color: var(--primary); margin-bottom: 1.5rem; }
    </style>
</head>
<body>
<div class="auth-wrapper">
    <div class="auth-card">
        <div class="auth-logo">💊 MedicQuick</div>
        <h1 style="font-size:1.6rem;font-weight:800;margin-bottom:.25rem;">Create Account</h1>
        <p style="color:var(--text-muted);font-size:.9rem;margin-bottom:1.75rem;">Join thousands of happy customers</p>

        <c:if test="${not empty error}">
            <div class="alert alert-error" data-auto-dismiss>⚠ ${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/register" method="post" novalidate>
            <div class="form-row">
                <div class="form-group">
                    <label class="form-label">Full Name <span style="color:red">*</span></label>
                    <input type="text" name="name" class="form-control" placeholder="John Doe"
                           value="${name}" required autofocus>
                </div>
                <div class="form-group">
                    <label class="form-label">Phone Number</label>
                    <input type="tel" name="phone" class="form-control" placeholder="9876543210"
                           value="${phone}">
                </div>
            </div>
            <div class="form-group">
                <label class="form-label">Email Address <span style="color:red">*</span></label>
                <input type="email" name="email" class="form-control" placeholder="you@example.com"
                       value="${email}" required>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label class="form-label">Password <span style="color:red">*</span></label>
                    <input type="password" name="password" class="form-control" placeholder="Min 6 chars" required>
                </div>
                <div class="form-group">
                    <label class="form-label">Confirm Password <span style="color:red">*</span></label>
                    <input type="password" name="confirmPassword" class="form-control" placeholder="Repeat password" required>
                </div>
            </div>
            <div class="form-group">
                <label class="form-label">Delivery Address</label>
                <textarea name="address" class="form-control" rows="2" placeholder="Street, City, PIN">${address}</textarea>
            </div>
            <button type="submit" class="btn btn-primary btn-block">
                Create Account →
            </button>
        </form>

        <div style="text-align:center;margin-top:1.25rem;font-size:.9rem;color:var(--text-muted);">
            Already have an account? <a href="${pageContext.request.contextPath}/login" style="color:var(--primary);font-weight:600;">Sign in →</a>
        </div>
    </div>
</div>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
