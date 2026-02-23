<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Food - Food Order System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>🍔 Food Order Management System</h1>
            <p>Delicious Food at Your Fingertips</p>
        </header>
        
        <nav>
            <a href="index.jsp">Home</a>
            <a href="orderFood.jsp" class="active">Order Food</a>
            <a href="employees.jsp">Manage Employees</a>
            <a href="viewOrders.jsp">View Orders</a>
        </nav>
        
        <div class="content">
            <h2 class="section-title">Order Food</h2>
            
            <div id="alertContainer"></div>
            
            <div style="display: grid; grid-template-columns: 2fr 1fr; gap: 30px;">
                <div>
                    <h3 style="color: #667eea; margin-bottom: 20px;">Our Menu</h3>
                    <div id="foodMenu" class="food-grid">
                        <div class="loading">Loading menu...</div>
                    </div>
                </div>
                
                <div>
                    <div class="cart-summary">
                        <h3>🛒 Your Cart</h3>
                        <div id="cartItems">
                            <p style="color: #999; text-align: center; padding: 20px;">Cart is empty</p>
                        </div>
                        <div class="total" id="cartTotal">Total: Rs. 0.00</div>
                        
                        <div style="margin-top: 30px; padding-top: 20px; border-top: 2px solid #e0e0e0;">
                            <h4 style="margin-bottom: 15px;">Customer Details</h4>
                            <div class="form-group">
                                <input type="text" id="customerName" placeholder="Your Name" required>
                            </div>
                            <div class="form-group">
                                <input type="text" id="customerPhone" placeholder="Phone Number" required>
                            </div>
                            <div class="form-group">
                                <textarea id="customerAddress" rows="3" placeholder="Delivery Address" required></textarea>
                            </div>
                            <button class="btn btn-success" onclick="placeOrder()" style="width: 100%;">Place Order</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="js/orderFood.js"></script>
</body>
</html>
