<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Management - Food Order System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>🍔 Food Order Management System</h1>
            <p>Employee Management Portal</p>
        </header>
        
        <nav>
            <a href="index.jsp">Home</a>
            <a href="menu.jsp">Menu</a>
            <a href="employees.jsp" class="active">Manage Employees</a>
            <a href="viewOrders.jsp">View Orders</a>
        </nav>
        
        <div class="content">
            <h2 class="section-title">Employee Management</h2>
            
            <div id="alertContainer"></div>
            
            <div class="card">
                <h3 style="color: #667eea; margin-bottom: 20px;">Add New Employee</h3>
                <form id="addEmployeeForm">
                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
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
                    <button type="submit" class="btn btn-primary">Add Employee</button>
                    <button type="reset" class="btn btn-warning">Clear Form</button>
                </form>
            </div>
            
            <div class="card">
                <h3 style="color: #667eea; margin-bottom: 20px;">Search Employee</h3>
                <div class="search-box">
                    <select id="searchType" style="padding: 12px; border: 2px solid #e0e0e0; border-radius: 8px;">
                        <option value="id">Search by ID</option>
                        <option value="name">Search by Name</option>
                    </select>
                    <input type="text" id="searchValue" placeholder="Enter ID or Name">
                    <button class="btn btn-primary" onclick="searchEmployee()">Search</button>
                    <button class="btn btn-warning" onclick="loadAllEmployees()">Show All</button>
                </div>
            </div>
            
            <div class="card">
                <h3 style="color: #667eea; margin-bottom: 20px;">Employee Records</h3>
                <div id="employeeTable">
                    <div class="loading">Loading employees...</div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="js/employees.js"></script>
</body>
</html>
