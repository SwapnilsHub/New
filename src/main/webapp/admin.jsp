<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - FoodExpress</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/foodexpress.css">
    <link rel="stylesheet" href="css/admin.css">
</head>
<body>
    <!-- Header -->
    <header>
        <div class="logo">
            <i class="fas fa-utensils"></i>
            <h1>FoodExpress</h1>
        </div>
        <nav>
            <ul>
                <li><a href="index.jsp">Home</a></li>
                <li><a href="menu.jsp">Menu</a></li>
                <li><a href="#">Restaurants</a></li>
                <li><a href="admin.jsp" class="active">Admin</a></li>
            </ul>
        </nav>
        <div class="auth-buttons">
            <button class="btn btn-login" onclick="openLoginModal()">Login</button>
            <button class="btn btn-signup" onclick="openSignupModal()">Sign Up</button>
        </div>
    </header>

    <div class="admin-container">
        <h1 class="admin-title">Admin Dashboard</h1>
        
        <!-- Tab Navigation -->
        <div class="tab-navigation">
            <button class="tab-btn active" onclick="switchTab('orders')">
                <i class="fas fa-receipt"></i> Orders
            </button>
            <button class="tab-btn" onclick="switchTab('employees')">
                <i class="fas fa-users"></i> Employees
            </button>
            <button class="tab-btn" onclick="switchTab('items')">
                <i class="fas fa-hamburger"></i> Menu Items
            </button>
        </div>

        <!-- Orders Tab -->
        <div id="ordersTab" class="tab-content active">
            <div class="content-card">
                <h2 class="section-heading">Recent Orders</h2>
                <div id="ordersTableContainer">
                    <div class="loading">Loading orders...</div>
                </div>
            </div>
        </div>

        <!-- Employees Tab -->
        <div id="employeesTab" class="tab-content">
            <div class="employee-header">
                <div class="search-container">
                    <i class="fas fa-search search-icon"></i>
                    <input type="text" id="searchInput" placeholder="Search by ID or name..." class="search-input">
                </div>
                <button class="btn-add-employee" onclick="showAddEmployeeModal()">
                    <i class="fas fa-plus"></i> Add Employee
                </button>
            </div>
            
            <div class="content-card">
                <h2 class="section-heading">Employee Records</h2>
                <div id="employeesTableContainer">
                    <div class="loading">Loading employees...</div>
                </div>
            </div>
        </div>

        <!-- Menu Items Tab -->
        <div id="itemsTab" class="tab-content">
            <div class="employee-header">
                <div></div>
                <button class="btn-add-employee" onclick="showAddItemModal()">
                    <i class="fas fa-plus"></i> Add Item
                </button>
            </div>
            <div class="content-card">
                <h2 class="section-heading">Menu Items</h2>
                <div id="itemsTableContainer">
                    <div class="loading">Loading items...</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Add Employee Modal -->
    <div class="modal" id="addEmployeeModal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Add New Employee</h3>
                <button class="close-modal" onclick="closeAddEmployeeModal()">&times;</button>
            </div>
            <form id="addEmployeeForm" class="employee-form">
                <div class="form-grid">
                    <div class="form-group">
                        <label>Name *</label>
                        <input type="text" id="empName" required>
                    </div>
                    <div class="form-group">
                        <label>Phone</label>
                        <input type="text" id="empPhone">
                    </div>
                    <div class="form-group">
                        <label>Address</label>
                        <input type="text" id="empAddress">
                    </div>
                    <div class="form-group">
                        <label>Department</label>
                        <input type="text" id="empDepartment">
                    </div>
                    <div class="form-group">
                        <label>Date of Birth</label>
                        <input type="date" id="empDob">
                    </div>
                    <div class="form-group">
                        <label>Joining Date</label>
                        <input type="date" id="empJoiningDate">
                    </div>
                </div>
                <div class="modal-actions">
                    <button type="submit" class="btn-submit">Add Employee</button>
                    <button type="button" class="btn-cancel" onclick="closeAddEmployeeModal()">Cancel</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Add Item Modal -->
    <div class="modal" id="addItemModal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Add New Menu Item</h3>
                <button class="close-modal" onclick="closeAddItemModal()">&times;</button>
            </div>
            <form id="addItemForm" class="employee-form">
                <div class="form-grid">
                    <div class="form-group">
                        <label>Name *</label>
                        <input type="text" id="itemName" required>
                    </div>
                    <div class="form-group">
                        <label>Price</label>
                        <input type="number" id="itemPrice" step="0.01">
                    </div>
                    <div class="form-group">
                        <label>Category</label>
                        <input type="text" id="itemCategory" placeholder="Burger, Pizza, Beverage...">
                    </div>
                    <div class="form-group">
                        <label>Tag</label>
                        <input type="text" id="itemTag" placeholder="New, Spicy, Best...">
                    </div>
                    <div class="form-group">
                        <label>Image URL</label>
                        <input type="url" id="itemImageUrl" placeholder="https://...">
                    </div>
                    <div class="form-group" style="grid-column: 1 / span 2;">
                        <label>Description</label>
                        <textarea id="itemDescription" rows="3"></textarea>
                    </div>
                </div>
                <div class="modal-actions">
                    <button type="submit" class="btn-submit">Add Item</button>
                    <button type="button" class="btn-cancel" onclick="closeAddItemModal()">Cancel</button>
                </div>
            </form>
        </div>
    </div>

    <div id="alertContainer" class="alert-container"></div>

    <script src="js/foodexpress.js"></script>
    <script src="js/admin.js"></script>
</body>
</html>
