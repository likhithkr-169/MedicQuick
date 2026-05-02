<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en" data-ctx="${pageContext.request.contextPath}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout – MedicQuick</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="common/navbar.jsp" %>

<div class="page-wrapper">
    <div class="page-header">
        <h1 class="page-title">💳 Checkout</h1>
        <a href="${pageContext.request.contextPath}/cart/view" class="btn btn-outline-primary">← Back to Cart</a>
    </div>

    <c:if test="${not empty sessionScope.error}">
        <div class="alert alert-error" data-auto-dismiss>⚠ ${sessionScope.error}</div>
        <c:remove var="error" scope="session"/>
    </c:if>

    <form action="${pageContext.request.contextPath}/order/place" method="post" id="checkoutForm">
        <div class="checkout-grid">
            <!-- Left: Delivery & Payment -->
            <div>
                <div class="form-card">
                    <h3>📍 Delivery Address</h3>
                    <div class="form-group">
                        <label class="form-label">Shipping Address <span style="color:red">*</span></label>
                        <textarea name="shippingAddress" class="form-control" rows="3"
                                  placeholder="Enter your full delivery address..."
                                  required>${sessionScope.user.address}</textarea>
                        <div class="form-hint">Include flat no., building, street, city and PIN code</div>
                    </div>
                </div>

                <div class="form-card" style="margin-top:1rem;">
                    <h3>💳 Payment Method</h3>
                    <div class="form-group" style="margin-bottom:0;">
                        <div style="display:flex;flex-direction:column;gap:.75rem;">
                            <label style="display:flex;align-items:center;gap:.75rem;cursor:pointer;padding:1rem;border:2px solid var(--border);border-radius:10px;transition:all .2s;"
                                   onclick="selectPayment(this)">
                                <input type="radio" name="paymentMethod" value="COD" checked style="accent-color:var(--primary);">
                                <div>
                                    <div style="font-weight:700;">💵 Cash on Delivery</div>
                                    <div style="font-size:.82rem;color:#64748b;">Pay when you receive your order</div>
                                </div>
                            </label>
                            <label style="display:flex;align-items:center;gap:.75rem;cursor:pointer;padding:1rem;border:2px solid var(--border);border-radius:10px;transition:all .2s;"
                                   onclick="selectPayment(this)">
                                <input type="radio" name="paymentMethod" value="UPI" style="accent-color:var(--primary);">
                                <div>
                                    <div style="font-weight:700;">📱 UPI / QR Code</div>
                                    <div style="font-size:.82rem;color:#64748b;">Pay instantly via UPI</div>
                                </div>
                            </label>
                            <label style="display:flex;align-items:center;gap:.75rem;cursor:pointer;padding:1rem;border:2px solid var(--border);border-radius:10px;transition:all .2s;"
                                   onclick="selectPayment(this)">
                                <input type="radio" name="paymentMethod" value="CARD" style="accent-color:var(--primary);">
                                <div>
                                    <div style="font-weight:700;">💳 Credit / Debit Card</div>
                                    <div style="font-size:.82rem;color:#64748b;">Visa, Mastercard, RuPay</div>
                                </div>
                            </label>
                        </div>
                    </div>
                </div>

                <div class="form-card" style="margin-top:1rem;">
                    <h3>📝 Order Notes (Optional)</h3>
                    <textarea name="notes" class="form-control" rows="2"
                              placeholder="Any special instructions for delivery..."></textarea>
                </div>
            </div>

            <!-- Right: Order Summary -->
            <div>
                <div class="cart-summary">
                    <h3 class="card-title" style="margin-bottom:1.25rem;">Order Summary</h3>
                    <div class="alert alert-info" style="font-size:.85rem;margin-bottom:1rem;">
                        ℹ Review your cart before placing the order.
                        <a href="${pageContext.request.contextPath}/cart/view" style="color:var(--primary);">Edit Cart →</a>
                    </div>
                    <div class="summary-row">
                        <span>Subtotal</span>
                        <span id="summarySubtotal">Loading...</span>
                    </div>
                    <div class="summary-row">
                        <span>Shipping</span>
                        <span>₹50.00</span>
                    </div>
                    <div class="summary-row total">
                        <span>Total (Est.)</span>
                        <span id="summaryTotal">Loading...</span>
                    </div>
                    <button type="submit" class="btn btn-secondary btn-block" style="margin-top:1.25rem;">
                        ✓ Place Order
                    </button>
                    <p style="font-size:.8rem;color:#64748b;text-align:center;margin-top:.75rem;">
                        By placing this order you agree to our Terms of Service.
                    </p>
                </div>
            </div>
        </div>
    </form>
</div>

<script>
function selectPayment(label) {
    document.querySelectorAll('label[onclick="selectPayment(this)"]').forEach(l => l.style.borderColor = 'var(--border)');
    label.style.borderColor = 'var(--primary)';
}
// Load cart total from server
async function loadTotal() {
    try {
        const ctx = document.documentElement.dataset.ctx || '';
        const res = await fetch(ctx + '/cart/view', { headers: { 'X-Requested-With': 'fetch' } });
        // Just show placeholder for now – actual total shown on cart page
    } catch {}
    document.getElementById('summarySubtotal').textContent = 'See cart';
    document.getElementById('summaryTotal').textContent = 'See cart';
}
loadTotal();
document.querySelector('label[onclick="selectPayment(this)"]').style.borderColor = 'var(--primary)';
</script>
<div id="toastContainer" class="toast-container"></div>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
