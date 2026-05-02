<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en" data-ctx="${pageContext.request.contextPath}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login – MedicQuick</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body { background: linear-gradient(135deg,#e0f2fe,#dbeafe,#ede9fe); min-height: 100vh; display: flex; flex-direction: column; }
        .auth-wrapper { flex: 1; display: flex; align-items: center; justify-content: center; padding: 2rem 1rem; }
        .auth-card { background: #fff; border-radius: 20px; padding: 2.5rem; width: 100%; max-width: 420px; box-shadow: 0 20px 60px rgba(37,99,235,.15); }
        .auth-logo { text-align: center; font-size: 1.5rem; font-weight: 800; color: var(--primary); margin-bottom: 1.5rem; }
        .auth-title { font-size: 1.6rem; font-weight: 800; margin-bottom: .25rem; }
        .auth-sub { color: var(--text-muted); font-size: .9rem; margin-bottom: 1.75rem; }
        .auth-footer { text-align: center; margin-top: 1.25rem; font-size: .9rem; color: var(--text-muted); }
        .auth-footer a { color: var(--primary); font-weight: 600; }
        .divider-or { display: flex; align-items: center; gap: .75rem; margin: 1.25rem 0; color: var(--text-muted); font-size: .85rem; }
        .divider-or::before, .divider-or::after { content: ''; flex: 1; height: 1px; background: var(--border); }
    </style>
</head>
<body>
<div class="auth-wrapper">
    <div class="auth-card">
        <div class="auth-logo">💊 MedicQuick</div>
        <h1 class="auth-title">Welcome back!</h1>
        <p class="auth-sub">Sign in to your account to continue</p>

        <c:if test="${not empty error}">
            <div class="alert alert-error" data-auto-dismiss>⚠ ${error}</div>
        </c:if>
        <c:if test="${not empty sessionScope.success}">
            <div class="alert alert-success" data-auto-dismiss>✓ ${sessionScope.success}</div>
            <c:remove var="success" scope="session"/>
        </c:if>

        <form action="${pageContext.request.contextPath}/login" method="post" novalidate>
            <c:if test="${not empty param.redirect}">
                <input type="hidden" name="redirect" value="${param.redirect}">
            </c:if>
            <div class="form-group">
                <label class="form-label">Email Address</label>
                <input type="email" name="email" class="form-control" placeholder="you@example.com"
                       value="${email}" required autofocus>
            </div>
            <div class="form-group">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control" placeholder="••••••••" required>
            </div>
            <button type="submit" class="btn btn-primary btn-block" style="margin-top:.5rem">
                Sign In →
            </button>
        </form>

        <div class="divider-or">or</div>

        <div style="background:var(--bg);border-radius:10px;padding:1rem;font-size:.85rem;color:var(--text-muted);">
            <strong style="color:var(--text)">Demo Credentials:</strong><br>
            Admin: <code>admin@medicquick.com</code> / <code>Admin@123</code><br>
            User: <code>john@example.com</code> / <code>User@123</code>
        </div>

        <div class="auth-footer">
            Don't have an account? <a href="${pageContext.request.contextPath}/register">Create one free →</a>
        </div>
    </div>
</div>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
