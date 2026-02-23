// Tab switching
function switchTab(tabName) {
    // Hide all tabs
    document.querySelectorAll('.tab-content').forEach(tab => {
        tab.classList.remove('active');
    });
    
    // Remove active from all buttons
    document.querySelectorAll('.tab-btn').forEach(btn => {
        btn.classList.remove('active');
    });
    
    // Show selected tab
    if (tabName === 'orders') {
        document.getElementById('ordersTab').classList.add('active');
        document.querySelectorAll('.tab-btn')[0].classList.add('active');
        loadOrders();
    } else if (tabName === 'employees') {
        document.getElementById('employeesTab').classList.add('active');
        document.querySelectorAll('.tab-btn')[1].classList.add('active');
        loadEmployees();
    } else if (tabName === 'items') {
        document.getElementById('itemsTab').classList.add('active');
        document.querySelectorAll('.tab-btn')[2].classList.add('active');
        loadItems();
    }
}

// Load orders
function loadOrders() {
    fetch('order?action=recent&limit=20')
        .then(response => response.json())
        .then(orders => {
            displayOrders(orders);
        })
        .catch(error => {
            document.getElementById('ordersTableContainer').innerHTML = 
                `<div class="alert alert-error">Error loading orders: ${error}</div>`;
        });
}

function displayOrders(orders) {
    const container = document.getElementById('ordersTableContainer');
    
    if (!orders || orders.length === 0) {
        container.innerHTML = '<div class="empty-state"><h3>No orders found</h3></div>';
        return;
    }
    
    let html = `
        <table class="data-table">
            <thead>
                <tr>
                    <th>Order ID</th>
                    <th>Customer Name</th>
                    <th>Items</th>
                    <th>Quantity</th>
                    <th>Address</th>
                    <th>Phone</th>
                    <th>Date</th>
                </tr>
            </thead>
            <tbody>
    `;
    
    orders.forEach(order => {
        const itemsList = order.items.map(item => item.foodName).join(', ');
        const totalQty = order.items.reduce((sum, item) => sum + item.quantity, 0);
        const orderDate = new Date(order.orderDate).toLocaleDateString();
        
        html += `
            <tr>
                <td>#${order.id}</td>
                <td>${order.customerName}</td>
                <td>${itemsList}</td>
                <td>${totalQty}</td>
                <td>${order.address}</td>
                <td>${order.phone}</td>
                <td>${orderDate}</td>
            </tr>
        `;
    });
    
    html += '</tbody></table>';
    container.innerHTML = html;
}

// Load employees
function loadEmployees() {
    fetch('employee?action=list')
        .then(response => response.json())
        .then(employees => {
            displayEmployees(employees);
        })
        .catch(error => {
            document.getElementById('employeesTableContainer').innerHTML = 
                `<div class="alert alert-error">Error loading employees: ${error}</div>`;
        });
}

function displayEmployees(employees) {
    const container = document.getElementById('employeesTableContainer');
    
    if (!employees || employees.length === 0) {
        container.innerHTML = '<div class="empty-state"><h3>No employees found</h3></div>';
        return;
    }
    
    let html = `
        <table class="data-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Phone</th>
                    <th>Address</th>
                    <th>Department</th>
                    <th>Date of Birth</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
    `;
    
    employees.forEach(emp => {
        html += `
            <tr>
                <td>#${emp.id}</td>
                <td>${emp.name}</td>
                <td>${emp.phone || 'N/A'}</td>
                <td>${emp.address || 'N/A'}</td>
                <td>${emp.department || 'N/A'}</td>
                <td>${emp.dob || 'N/A'}</td>
                <td>
                    <button class="action-btn" onclick="deleteEmployee(${emp.id})">
                        <i class="fas fa-trash"></i>
                    </button>
                </td>
            </tr>
        `;
    });
    
    html += '</tbody></table>';
    container.innerHTML = html;
}

// Search employees
document.addEventListener('DOMContentLoaded', function() {
    const searchInput = document.getElementById('searchInput');
    if (searchInput) {
        searchInput.addEventListener('input', function() {
            const searchTerm = this.value.toLowerCase().trim();
            if (searchTerm === '') {
                loadEmployees();
                return;
            }
            
            // Search by ID or name
            fetch(`employee?action=search&searchType=name&name=${encodeURIComponent(searchTerm)}`)
                .then(response => response.json())
                .then(employees => {
                    displayEmployees(employees);
                })
                .catch(error => console.error('Search error:', error));
        });
    }
});

// Add employee modal
function showAddEmployeeModal() {
    document.getElementById('addEmployeeModal').classList.add('active');
}

function closeAddEmployeeModal() {
    document.getElementById('addEmployeeModal').classList.remove('active');
    document.getElementById('addEmployeeForm').reset();
}

// Add employee form submission
document.addEventListener('DOMContentLoaded', function() {
    const form = document.getElementById('addEmployeeForm');
    if (form) {
        form.addEventListener('submit', function(e) {
            e.preventDefault();
            addEmployee();
        });
    }
});

function addEmployee() {
    const params = new URLSearchParams();
    params.append('action', 'add');
    params.append('name', document.getElementById('empName').value);
    params.append('phone', document.getElementById('empPhone').value);
    params.append('address', document.getElementById('empAddress').value);
    params.append('department', document.getElementById('empDepartment').value);
    params.append('dob', document.getElementById('empDob').value);
    params.append('joiningDate', document.getElementById('empJoiningDate').value);

    fetch('employee', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: params.toString()
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            showAlert(data.message, 'success');
            closeAddEmployeeModal();
            loadEmployees();
        } else {
            showAlert('Error: ' + data.message, 'error');
        }
    })
    .catch(error => showAlert('Error: ' + error, 'error'));
}

// Delete employee
function deleteEmployee(id) {
    if (!confirm('Are you sure you want to delete this employee?')) {
        return;
    }
    
    const formData = new FormData();
    formData.append('action', 'delete');
    formData.append('id', id);
    
    fetch('employee', {
        method: 'POST',
        body: formData
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            showAlert(data.message, 'success');
            loadEmployees();
        } else {
            showAlert('Error: ' + data.message, 'error');
        }
    })
    .catch(error => showAlert('Error: ' + error, 'error'));
}

// Show alert
function showAlert(message, type) {
    const alertContainer = document.getElementById('alertContainer');
    const alertClass = type === 'success' ? 'alert-success' : 'alert-error';
    const alert = document.createElement('div');
    alert.className = `alert ${alertClass}`;
    alert.textContent = message;
    alertContainer.appendChild(alert);
    
    setTimeout(() => {
        alert.remove();
    }, 5000);
}

// Initialize - load orders by default
window.addEventListener('DOMContentLoaded', function() {
    loadOrders();
});

// ================== Menu Items ==================
function loadItems() {
    fetch('food')
        .then(resp => resp.json())
        .then(items => displayItems(items))
        .catch(err => {
            document.getElementById('itemsTableContainer').innerHTML = 
                `<div class="alert alert-error">Error loading items: ${err}</div>`;
        });
}

function displayItems(items) {
    const container = document.getElementById('itemsTableContainer');
    if (!items || items.length === 0) {
        container.innerHTML = '<div class="empty-state"><h3>No items found</h3></div>';
        return;
    }
    let html = `
        <table class="data-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Image</th>
                    <th>Name</th>
                    <th>Tag</th>
                    <th>Category</th>
                    <th>Price</th>
                    <th>Description</th>
                </tr>
            </thead>
            <tbody>
    `;
    items.forEach(it => {
        const price = (it.price != null) ? it.price : 0;
        html += `
            <tr>
                <td>#${it.id}</td>
                <td><img src="${it.imageUrl || 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=160'}" alt="${it.name}" style="width:60px;height:60px;border-radius:8px;object-fit:cover;"></td>
                <td>${it.name}</td>
                <td>${it.tag || '-'}</td>
                <td>${it.category || '-'}</td>
                <td>Rs. ${Number(price).toFixed(2)}</td>
                <td>${it.description || '-'}</td>
            </tr>
        `;
    });
    html += '</tbody></table>';
    container.innerHTML = html;
}

function showAddItemModal() {
    document.getElementById('addItemModal').classList.add('active');
}

function closeAddItemModal() {
    document.getElementById('addItemModal').classList.remove('active');
    const f = document.getElementById('addItemForm');
    if (f) f.reset();
}

document.addEventListener('DOMContentLoaded', function() {
    const f = document.getElementById('addItemForm');
    if (f) {
        f.addEventListener('submit', function(e) {
            e.preventDefault();
            addItem();
        });
    }
});

function addItem() {
    const params = new URLSearchParams();
    params.append('name', document.getElementById('itemName').value.trim());
    params.append('price', document.getElementById('itemPrice').value);
    params.append('category', document.getElementById('itemCategory').value.trim());
    params.append('tag', document.getElementById('itemTag').value.trim());
    params.append('imageUrl', document.getElementById('itemImageUrl').value.trim());
    params.append('description', document.getElementById('itemDescription').value.trim());

    fetch('food', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: params.toString()
    })
    .then(r => r.json())
    .then(data => {
        if (data.success) {
            showAlert(data.message, 'success');
            closeAddItemModal();
            loadItems();
        } else {
            showAlert('Error: ' + data.message, 'error');
        }
    })
    .catch(err => showAlert('Error: ' + err, 'error'));
}
