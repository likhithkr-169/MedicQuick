<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en" data-ctx="${pageContext.request.contextPath}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order #${order.id} – MedicQuick</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="common/navbar.jsp" %>

<div class="page-wrapper">
    <div class="page-header">
        <div>
            <h1 class="page-title">Order #${order.id}</h1>
            <p class="page-subtitle">Placed on <fmt:formatDate value="${order.createdAt}" pattern="dd MMM yyyy, hh:mm a"/></p>
        </div>
        <a href="${pageContext.request.contextPath}/order/history" class="btn btn-outline-primary">← All Orders</a>
    </div>

    <c:if test="${not empty sessionScope.success}">
        <div class="alert alert-success" data-auto-dismiss>✓ ${sessionScope.success}</div>
        <c:remove var="success" scope="session"/>
    </c:if>

    <!-- Status Banner -->
    <div style="background:#fff;border-radius:var(--radius);padding:1.5rem;margin-bottom:1.5rem;box-shadow:var(--shadow);display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap;gap:1rem;">
        <div>
            <div style="font-size:.85rem;color:#64748b;margin-bottom:.25rem;">Order Status</div>
            <span class="status-badge status-${order.status}" style="font-size:1rem;padding:.4rem 1.2rem;">${order.status}</span>
        </div>
        <div style="text-align:right;">
            <div style="font-size:.85rem;color:#64748b;">Total Amount</div>
            <div style="font-size:1.8rem;font-weight:800;color:var(--primary);">₹<fmt:formatNumber value="${order.totalAmount}" pattern="#,##0.00"/></div>
        </div>
    </div>

    <div style="display:grid;grid-template-columns:1fr 340px;gap:1.5rem;">
        <!-- Items -->
        <div>
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Order Items</h3>
                    <span style="font-size:.85rem;color:#64748b;">${order.items.size()} items</span>
                </div>
                <c:forEach var="item" items="${order.items}">
                    <div style="display:grid;grid-template-columns:72px 1fr auto;gap:1rem;align-items:center;padding:1rem;border-bottom:1px solid var(--border);">
                        <img src="${pageContext.request.contextPath}/images/medicines/${item.medicineImage}"
                             alt="${item.medicineName}"
                             onerror="this.src='${pageContext.request.contextPath}/images/default-medicine.png'"
                             style="width:72px;height:72px;object-fit:contain;border-radius:8px;background:var(--bg);padding:6px;">
                        <div>
                            <div style="font-weight:600;">${item.medicineName}</div>
                            <div style="font-size:.85rem;color:#64748b;">Qty: ${item.quantity} × ₹<fmt:formatNumber value="${item.price}" pattern="#,##0.00"/></div>
                        </div>
                        <div style="font-weight:800;color:var(--primary);">₹<fmt:formatNumber value="${item.subtotal}" pattern="#,##0.00"/></div>
                    </div>
                </c:forEach>
                <div style="padding:1rem;display:flex;justify-content:flex-end;">
                    <div style="text-align:right;">
                        <div style="font-size:.9rem;color:#64748b;margin-bottom:.25rem;">Total</div>
                        <div style="font-size:1.4rem;font-weight:800;color:var(--primary);">₹<fmt:formatNumber value="${order.totalAmount}" pattern="#,##0.00"/></div>
                    </div>
                </div>
            </div>

            <!-- Upload Prescription -->
            <div class="card" style="margin-top:1rem;">
                <div class="card-header">
                    <h3 class="card-title">📋 Upload Prescription</h3>
                </div>
                <p style="font-size:.9rem;color:#64748b;margin-bottom:1rem;">If any medicine in this order requires a prescription, please upload it here.</p>
                <form action="${pageContext.request.contextPath}/prescription/upload" method="post" enctype="multipart/form-data">
                    <input type="hidden" name="orderId" value="${order.id}">
                    <div style="display:flex;gap:.75rem;align-items:center;flex-wrap:wrap;">
                        <input type="file" name="prescriptionFile" accept=".jpg,.jpeg,.png,.gif,.pdf" class="form-control" style="flex:1;" required>
                        <button type="submit" class="btn btn-secondary">Upload</button>
                    </div>
                    <div class="form-hint">Accepted: JPG, PNG, PDF (max 5MB)</div>
                </form>
            </div>
        </div>

        <!-- Summary Card -->
        <div>
            <div class="cart-summary">
                <h3 class="card-title" style="margin-bottom:1.25rem;">Order Info</h3>
                <div style="display:flex;flex-direction:column;gap:.6rem;font-size:.9rem;">
                    <div style="display:flex;justify-content:space-between;">
                        <span style="color:#64748b;">Payment</span>
                        <strong>${order.paymentMethod}</strong>
                    </div>
                    <div style="display:flex;justify-content:space-between;">
                        <span style="color:#64748b;">Status</span>
                        <span class="status-badge status-${order.status}" style="font-size:.75rem;">${order.status}</span>
                    </div>
                </div>
                <div class="divider"></div>
                <div>
                    <div style="font-size:.82rem;color:#64748b;margin-bottom:.4rem;">Shipping Address</div>
                    <div style="font-size:.9rem;line-height:1.6;">${order.shippingAddress}</div>
                </div>
                <c:if test="${not empty order.notes}">
                    <div class="divider"></div>
                    <div>
                        <div style="font-size:.82rem;color:#64748b;margin-bottom:.4rem;">Notes</div>
                        <div style="font-size:.9rem;">${order.notes}</div>
                    </div>
                </c:if>
                <div class="divider"></div>
                <a href="${pageContext.request.contextPath}/prescription/list" class="btn btn-outline-primary btn-block">View Prescriptions</a>
            </div>
        </div>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
