<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Page Not Found - MedicQuick</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .error-shell { min-height: 100vh; display: grid; place-items: center; padding: 2rem; background: linear-gradient(135deg, #eff6ff, #ffffff 55%, #f8fafc); }
        .error-card { max-width: 640px; width: 100%; background: #fff; border-radius: 24px; padding: 3rem; box-shadow: 0 24px 80px rgba(15, 23, 42, 0.12); text-align: center; }
        .error-code { font-size: 5rem; line-height: 1; font-weight: 800; color: #2563eb; margin-bottom: 1rem; }
        .error-title { font-size: 2rem; margin-bottom: .75rem; color: #0f172a; }
        .error-text { color: #64748b; font-size: 1.05rem; margin-bottom: 2rem; }
        .error-actions { display: flex; gap: 1rem; justify-content: center; flex-wrap: wrap; }
    </style>
</head>
<body>
<div class="error-shell">
    <div class="error-card">
        <div class="error-code">404</div>
        <h1 class="error-title">Page not found</h1>
        <p class="error-text">The page you requested does not exist or has moved. Use the home page to continue browsing MedicQuick.</p>
        <div class="error-actions">
            <a class="btn btn-primary" href="${pageContext.request.contextPath}/">Go to Home</a>
            <a class="btn btn-outline" href="${pageContext.request.contextPath}/login">Sign In</a>
        </div>
    </div>
</div>
</body>
</html>