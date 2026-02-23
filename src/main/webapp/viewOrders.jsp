<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Orders - Food Order System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>🍔 Food Order Management System</h1>
            <p>Order History & Tracking</p>
        </header>
        
        <nav>
            <a href="index.jsp">Home</a>
            <a href="menu.jsp">Menu</a>
            <a href="employees.jsp">Manage Employees</a>
            <a href="viewOrders.jsp" class="active">View Orders</a>
        </nav>
        
        <div class="content">
            <h2 class="section-title">Recent Orders</h2>
            
            <div class="card">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                    <h3 style="color: #667eea;">Order History</h3>
                    <div>
                        <label style="margin-right: 10px;">Show last:</label>
                        <select id="orderLimit" onchange="loadOrders()" style="padding: 8px; border: 2px solid #e0e0e0; border-radius: 5px;">
                            <option value="10">10 orders</option>
                            <option value="25">25 orders</option>
                            <option value="50">50 orders</option>
                            <option value="100">100 orders</option>
                        </select>
                    </div>
                </div>
                
                <div id="ordersContainer">
                    <div class="loading">Loading orders...</div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="js/viewOrders.js"></script>
</body>
</html>
