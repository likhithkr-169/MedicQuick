<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%
    // Redirect logged-in users straight to home
    if (session.getAttribute("user") != null) {
        response.sendRedirect(request.getContextPath() + "/home");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en" data-ctx="${pageContext.request.contextPath}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MedicQuick – Your Trusted Online Pharmacy</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .features-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr)); gap: 1.5rem; margin: 4rem auto; max-width: 1100px; padding: 0 1.5rem; }
        .feature-card { background: #fff; border-radius: 16px; padding: 2rem; text-align: center; box-shadow: 0 4px 16px rgba(37,99,235,.10); transition: transform .25s; }
        .feature-card:hover { transform: translateY(-5px); }
        .feature-icon { font-size: 2.8rem; margin-bottom: 1rem; }
        .feature-card h3 { font-size: 1.1rem; margin-bottom: .5rem; }
        .feature-card p { font-size: .9rem; color: #64748b; }
        .categories-section { background: #fff; padding: 4rem 1.5rem; }
        .categories-section h2 { text-align: center; font-size: 2rem; margin-bottom: 2.5rem; }
        .cat-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(160px, 1fr)); gap: 1rem; max-width: 1100px; margin: 0 auto; }
        .cat-card { background: var(--bg); border-radius: 12px; padding: 1.5rem 1rem; text-align: center; cursor: pointer; transition: all .25s; border: 2px solid transparent; }
        .cat-card:hover { border-color: var(--primary); background: #eff6ff; }
        .cat-icon { font-size: 2rem; margin-bottom: .5rem; }
        .cat-name { font-size: .9rem; font-weight: 600; color: var(--text); }
        .cta-section { background: linear-gradient(135deg,#1e3a8a,#2563eb); color: #fff; padding: 5rem 1.5rem; text-align: center; }
        .cta-section h2 { font-size: 2.2rem; margin-bottom: 1rem; }
        .cta-section p { font-size: 1.1rem; opacity: .85; margin-bottom: 2rem; }
    </style>
</head>
<body>
<!-- ── Navbar ── -->
<nav class="navbar">
    <div class="nav-container">
        <a class="nav-brand" href="${pageContext.request.contextPath}/">
            <span class="brand-icon">💊</span> MedicQuick
        </a>
        <div class="nav-links">
            <a class="nav-link" href="${pageContext.request.contextPath}/login">🔑 Login</a>
            <a class="btn btn-primary btn-sm" href="${pageContext.request.contextPath}/register">Sign Up Free</a>
        </div>
    </div>
</nav>

<!-- ── Hero ── -->
<section class="hero">
    <div class="hero-content">
        <h1>Your Health,<br>Delivered Fast 🚀</h1>
        <p>Order medicines, vitamins & healthcare products from the comfort of your home. Genuine products, competitive prices, quick delivery.</p>
        <div class="hero-actions">
            <a href="${pageContext.request.contextPath}/register" class="btn btn-outline" style="color:#fff;border-color:rgba(255,255,255,.7)">Get Started Free</a>
            <a href="${pageContext.request.contextPath}/login" class="btn" style="background:#fff;color:#2563eb">Browse Medicines →</a>
        </div>
        <div class="hero-stats">
            <div class="hero-stat"><div class="stat-num">500+</div><div class="stat-label">Medicines</div></div>
            <div class="hero-stat"><div class="stat-num">10K+</div><div class="stat-label">Happy Customers</div></div>
            <div class="hero-stat"><div class="stat-num">24/7</div><div class="stat-label">Support</div></div>
            <div class="hero-stat"><div class="stat-num">100%</div><div class="stat-label">Genuine Products</div></div>
        </div>
    </div>
</section>

<!-- ── Features ── -->
<section style="padding:4rem 0;background:var(--bg);">
    <h2 style="text-align:center;font-size:2rem;margin-bottom:.5rem;">Why Choose MedicQuick?</h2>
    <p style="text-align:center;color:#64748b;margin-bottom:0;">Everything you need for your healthcare needs</p>
    <div class="features-grid">
        <div class="feature-card"><div class="feature-icon">🏥</div><h3>Genuine Medicines</h3><p>All products sourced directly from licensed manufacturers and distributors.</p></div>
        <div class="feature-card"><div class="feature-icon">🚚</div><h3>Fast Delivery</h3><p>Express delivery options available. Get your medicines when you need them most.</p></div>
        <div class="feature-card"><div class="feature-icon">📋</div><h3>Prescription Upload</h3><p>Easily upload your doctor's prescription for prescription medicines.</p></div>
        <div class="feature-card"><div class="feature-icon">💰</div><h3>Best Prices</h3><p>Competitive pricing with regular discounts and offers on health products.</p></div>
        <div class="feature-card"><div class="feature-icon">🔒</div><h3>Secure & Private</h3><p>Your health data and personal information are always safe and secure.</p></div>
        <div class="feature-card"><div class="feature-icon">🎯</div><h3>Easy Ordering</h3><p>Simple, intuitive interface to find and order medicines in minutes.</p></div>
    </div>
</section>

<!-- ── Categories ── -->
<section class="categories-section">
    <h2>Shop by Category</h2>
    <div class="cat-grid">
        <a href="${pageContext.request.contextPath}/login" class="cat-card"><div class="cat-icon">💊</div><div class="cat-name">Pain Relief</div></a>
        <a href="${pageContext.request.contextPath}/login" class="cat-card"><div class="cat-icon">🦠</div><div class="cat-name">Antibiotics</div></a>
        <a href="${pageContext.request.contextPath}/login" class="cat-card"><div class="cat-icon">🫀</div><div class="cat-name">Cardiovascular</div></a>
        <a href="${pageContext.request.contextPath}/login" class="cat-card"><div class="cat-icon">🩺</div><div class="cat-name">Diabetes</div></a>
        <a href="${pageContext.request.contextPath}/login" class="cat-card"><div class="cat-icon">🤧</div><div class="cat-name">Allergy</div></a>
        <a href="${pageContext.request.contextPath}/login" class="cat-card"><div class="cat-icon">🫁</div><div class="cat-name">Cold & Cough</div></a>
        <a href="${pageContext.request.contextPath}/login" class="cat-card"><div class="cat-icon">🧴</div><div class="cat-name">First Aid</div></a>
        <a href="${pageContext.request.contextPath}/login" class="cat-card"><div class="cat-icon">💆</div><div class="cat-name">Vitamins</div></a>
    </div>
</section>

<!-- ── CTA ── -->
<section class="cta-section">
    <h2>Ready to Get Started?</h2>
    <p>Join thousands of customers who trust MedicQuick for their healthcare needs.</p>
    <a href="${pageContext.request.contextPath}/register" class="btn btn-outline" style="font-size:1.05rem;padding:.75rem 2rem;">Create Free Account →</a>
</section>

<!-- ── Footer ── -->
<footer class="footer">
    <div class="footer-grid">
        <div>
            <div class="footer-brand">💊 MedicQuick</div>
            <p class="footer-desc">Your trusted online pharmacy delivering genuine medicines and healthcare products to your doorstep.</p>
        </div>
        <div>
            <div class="footer-heading">Quick Links</div>
            <ul class="footer-links">
                <li><a href="${pageContext.request.contextPath}/">Home</a></li>
                <li><a href="${pageContext.request.contextPath}/login">Shop Now</a></li>
                <li><a href="${pageContext.request.contextPath}/register">Register</a></li>
            </ul>
        </div>
        <div>
            <div class="footer-heading">Categories</div>
            <ul class="footer-links">
                <li><a href="#">Pain Relief</a></li>
                <li><a href="#">Vitamins</a></li>
                <li><a href="#">Diabetes</a></li>
                <li><a href="#">Antibiotics</a></li>
            </ul>
        </div>
        <div>
            <div class="footer-heading">Contact</div>
            <ul class="footer-links">
                <li><a href="mailto:support@medicquick.com">support@medicquick.com</a></li>
                <li><a href="#">+91 90000 00000</a></li>
                <li><a href="#">Mumbai, India</a></li>
            </ul>
        </div>
    </div>
    <div class="footer-bottom">
        <span>© 2025 MedicQuick. All rights reserved.</span>
        <span>Made with ❤️ for your health</span>
    </div>
</footer>
</body>
</html>
