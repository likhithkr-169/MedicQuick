/* ============================================================
   MedicQuick – Main JavaScript
   ============================================================ */

// ── Toast notification ───────────────────────────────────────
function showToast(message, type = 'success', duration = 3500) {
    let container = document.getElementById('toastContainer');
    if (!container) {
        container = document.createElement('div');
        container.id = 'toastContainer';
        container.className = 'toast-container';
        document.body.appendChild(container);
    }
    const toast = document.createElement('div');
    const icons = { success: '✓', error: '✕', warning: '⚠', info: 'ℹ' };
    toast.className = `toast ${type}`;
    toast.innerHTML = `<span>${icons[type] || '✓'}</span><span>${message}</span>`;
    container.appendChild(toast);
    setTimeout(() => { toast.style.opacity = '0'; toast.style.transform = 'translateX(100%)'; setTimeout(() => toast.remove(), 300); }, duration);
}

// ── Search autocomplete ───────────────────────────────────────
(function initSearchAutocomplete() {
    const input = document.getElementById('searchInput');
    const list  = document.getElementById('searchSuggestions');
    if (!input || !list) return;

    let debounceTimer;
    input.addEventListener('input', () => {
        clearTimeout(debounceTimer);
        const q = input.value.trim();
        if (q.length < 2) { list.style.display = 'none'; return; }
        debounceTimer = setTimeout(() => fetchSuggestions(q), 250);
    });

    async function fetchSuggestions(q) {
        try {
            const ctx = document.documentElement.dataset.ctx || '';
            const res = await fetch(`${ctx}/search/suggest?q=${encodeURIComponent(q)}`);
            const data = await res.json();
            if (!data.length) { list.style.display = 'none'; return; }
            list.innerHTML = data.map(s => `<li onclick="selectSuggestion('${s.replace(/'/g, "\\'")}')">${s}</li>`).join('');
            list.style.display = 'block';
        } catch { list.style.display = 'none'; }
    }

    document.addEventListener('click', e => { if (!input.contains(e.target)) list.style.display = 'none'; });
})();

function selectSuggestion(val) {
    const input = document.getElementById('searchInput');
    if (input) { input.value = val; input.form && input.form.submit(); }
    const list = document.getElementById('searchSuggestions');
    if (list) list.style.display = 'none';
}

// ── Cart AJAX operations ──────────────────────────────────────
const ctx = document.documentElement.dataset.ctx || '';

async function addToCart(medicineId, qty = 1) {
    try {
        const res  = await fetch(`${ctx}/cart/add`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded', 'X-Requested-With': 'XMLHttpRequest' },
            body: `action=add&medicineId=${medicineId}&quantity=${qty}`
        });
        const data = await res.json();
        if (data.success) {
            updateCartBadge(data.cartCount);
            showToast(data.message, 'success');
        } else {
            showToast(data.message, 'error');
        }
    } catch { showToast('Network error. Please try again.', 'error'); }
}

async function updateCartQty(medicineId, quantity) {
    try {
        const res  = await fetch(`${ctx}/cart/update`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded', 'X-Requested-With': 'XMLHttpRequest' },
            body: `action=update&medicineId=${medicineId}&quantity=${quantity}`
        });
        const data = await res.json();
        if (data.success) { updateCartBadge(data.cartCount); location.reload(); }
        else showToast(data.message, 'error');
    } catch { showToast('Network error.', 'error'); }
}

async function removeFromCart(medicineId) {
    if (!confirm('Remove this item from cart?')) return;
    try {
        const res  = await fetch(`${ctx}/cart/remove`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded', 'X-Requested-With': 'XMLHttpRequest' },
            body: `action=remove&medicineId=${medicineId}`
        });
        const data = await res.json();
        if (data.success) { updateCartBadge(data.cartCount); location.reload(); }
        else showToast(data.message, 'error');
    } catch { showToast('Network error.', 'error'); }
}

function updateCartBadge(count) {
    const badge = document.getElementById('cartBadge');
    if (badge) { badge.textContent = count; badge.style.display = count > 0 ? 'inline' : 'none'; }
}

// ── Quantity control for product detail page ─────────────────
function changeQty(delta) {
    const input = document.getElementById('productQty');
    if (!input) return;
    let val = parseInt(input.value) + delta;
    const max = parseInt(input.max) || 99;
    if (val < 1) val = 1;
    if (val > max) val = max;
    input.value = val;
}

// ── Flash message auto-dismiss ────────────────────────────────
document.addEventListener('DOMContentLoaded', () => {
    document.querySelectorAll('.alert[data-auto-dismiss]').forEach(el => {
        setTimeout(() => { el.style.opacity = '0'; setTimeout(() => el.remove(), 300); }, 4000);
    });

    // Mobile nav toggle
    const mobileToggle = document.getElementById('mobileNavToggle');
    if (mobileToggle) {
        mobileToggle.addEventListener('click', () => {
            document.getElementById('mobileMenu')?.classList.toggle('open');
        });
    }
});

// ── Confirm delete ────────────────────────────────────────────
function confirmDelete(msg) {
    return confirm(msg || 'Are you sure you want to delete this item?');
}
