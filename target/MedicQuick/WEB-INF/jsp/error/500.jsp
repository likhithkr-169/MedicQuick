<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Server Error - MedicQuick</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div style="min-height:100vh;display:grid;place-items:center;padding:2rem;background:#f8fafc;">
    <div style="max-width:640px;width:100%;background:#fff;border-radius:24px;padding:3rem;box-shadow:0 24px 80px rgba(15,23,42,.12);text-align:center;">
        <div style="font-size:5rem;line-height:1;font-weight:800;color:#ea580c;margin-bottom:1rem;">500</div>
        <h1 style="font-size:2rem;margin-bottom:.75rem;color:#0f172a;">Something went wrong</h1>
        <p style="color:#64748b;font-size:1.05rem;margin-bottom:2rem;">An unexpected server error occurred while processing your request.</p>
        <a class="btn btn-primary" href="${pageContext.request.contextPath}/">Back to Home</a>
    </div>
</div>
</body>
</html>