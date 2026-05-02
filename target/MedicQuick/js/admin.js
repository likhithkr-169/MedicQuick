/* ============================================================
   MedicQuick – Admin JavaScript
   ============================================================ */

document.addEventListener('DOMContentLoaded', () => {
    // Sidebar toggle for mobile
    const toggleBtn = document.getElementById('sidebarToggle');
    const overlay   = document.getElementById('sidebarOverlay');
    const sidebar   = document.querySelector('.admin-sidebar');

    if (toggleBtn) {
        toggleBtn.addEventListener('click', () => {
            sidebar?.classList.toggle('open');
            overlay?.classList.toggle('show');
        });
    }
    if (overlay) {
        overlay.addEventListener('click', () => {
            sidebar?.classList.remove('open');
            overlay.classList.remove('show');
        });
    }

    // Active sidebar link
    const currentPath = window.location.pathname;
    document.querySelectorAll('.sidebar-nav-item').forEach(item => {
        const href = item.getAttribute('href');
        if (href && currentPath.includes(href.split('?')[0])) {
            item.classList.add('active');
        }
    });

    // Image preview on file input
    const imageInput = document.getElementById('medicineImageInput');
    if (imageInput) {
        imageInput.addEventListener('change', function () {
            const preview = document.getElementById('imagePreview');
            if (!preview) return;
            const file = this.files[0];
            if (file) {
                const reader = new FileReader();
                reader.onload = e => { preview.src = e.target.result; preview.style.display = 'block'; };
                reader.readAsDataURL(file);
            }
        });
    }

    // Category field toggle (new vs existing)
    const catSelect = document.getElementById('categorySelect');
    const newCatDiv = document.getElementById('newCategoryWrapper');
    if (catSelect && newCatDiv) {
        catSelect.addEventListener('change', () => {
            newCatDiv.style.display = catSelect.value === '__new__' ? 'block' : 'none';
        });
    }

    // Auto-dismiss alerts
    document.querySelectorAll('.alert[data-auto-dismiss]').forEach(el => {
        setTimeout(() => { el.style.opacity = '0'; setTimeout(() => el.remove(), 300); }, 4000);
    });

    // Status filter buttons
    document.querySelectorAll('.status-filter-btn').forEach(btn => {
        btn.addEventListener('click', function () {
            const status = this.dataset.status;
            const url    = new URL(window.location.href);
            if (status) url.searchParams.set('status', status);
            else         url.searchParams.delete('status');
            window.location.href = url.toString();
        });
    });

    // Confirm dangerous actions
    document.querySelectorAll('[data-confirm]').forEach(el => {
        el.addEventListener('click', function (e) {
            if (!confirm(this.dataset.confirm)) e.preventDefault();
        });
    });
});

// Status badge helper
function updateOrderStatus(orderId, status) {
    if (!confirm(`Change order status to "${status}"?`)) return;
    document.getElementById('statusInput').value = status;
    document.getElementById('statusForm').submit();
}
