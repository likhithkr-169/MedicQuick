<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en" data-ctx="${pageContext.request.contextPath}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Prescriptions – MedicQuick</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="common/navbar.jsp" %>

<div class="page-wrapper">
    <div class="page-header">
        <div>
            <h1 class="page-title">📋 My Prescriptions</h1>
            <p class="page-subtitle">Upload and manage your medical prescriptions</p>
        </div>
    </div>

    <c:if test="${not empty sessionScope.success}">
        <div class="alert alert-success" data-auto-dismiss>✓ ${sessionScope.success}</div>
        <c:remove var="success" scope="session"/>
    </c:if>
    <c:if test="${not empty sessionScope.error}">
        <div class="alert alert-error" data-auto-dismiss>⚠ ${sessionScope.error}</div>
        <c:remove var="error" scope="session"/>
    </c:if>

    <div style="display:grid;grid-template-columns:1fr 360px;gap:1.5rem;align-items:start;">
        <!-- Prescription List -->
        <div class="card">
            <div class="card-header">
                <h3 class="card-title">Uploaded Prescriptions</h3>
            </div>
            <c:choose>
                <c:when test="${empty prescriptions}">
                    <div class="empty-state" style="padding:3rem;">
                        <div class="empty-icon">📋</div>
                        <h3>No prescriptions uploaded</h3>
                        <p>Upload your doctor's prescription to order prescription medicines.</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="order-table">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>File Name</th>
                                <th>Order</th>
                                <th>Uploaded</th>
                                <th>Status</th>
                                <th>View</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="p" items="${prescriptions}">
                                <tr>
                                    <td>${p.id}</td>
                                    <td style="max-width:200px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;"
                                        title="${p.originalFilename}">${p.originalFilename}</td>
                                    <td>${not empty p.orderId ? '#'.concat(p.orderId) : '–'}</td>
                                    <td><fmt:formatDate value="${p.uploadedAt}" pattern="dd MMM yyyy"/></td>
                                    <td>
                                        <span class="badge
                                            ${p.status == 'APPROVED' ? 'badge-success' :
                                              p.status == 'REJECTED' ? 'badge-out-of-stock' : 'badge-prescription'}">
                                            ${p.status}
                                        </span>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/uploads/prescriptions/${p.filePath}"
                                           target="_blank" class="btn btn-sm btn-outline-primary">View</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Upload Form -->
        <div class="card">
            <div class="card-header">
                <h3 class="card-title">Upload New Prescription</h3>
            </div>
            <form action="${pageContext.request.contextPath}/prescription/upload" method="post" enctype="multipart/form-data">
                <div class="form-group">
                    <label class="form-label">Prescription File <span style="color:red">*</span></label>
                    <input type="file" name="prescriptionFile" class="form-control"
                           accept=".jpg,.jpeg,.png,.gif,.pdf" required>
                    <div class="form-hint">Accepted: JPG, PNG, GIF, PDF (Max 5MB)</div>
                </div>
                <div class="form-group">
                    <label class="form-label">Link to Order (Optional)</label>
                    <input type="number" name="orderId" class="form-control" placeholder="Order ID (if applicable)" min="1">
                </div>
                <div class="alert alert-info" style="font-size:.82rem;">
                    ℹ Your prescription will be reviewed by our pharmacist. You will be notified once it is approved.
                </div>
                <button type="submit" class="btn btn-primary btn-block">📤 Upload Prescription</button>
            </form>
        </div>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
