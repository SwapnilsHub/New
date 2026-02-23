<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Menu - FoodExpress</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/foodexpress.css">
    <link rel="stylesheet" href="css/menu.css">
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
                <li><a href="menu.jsp" class="active">Menu</a></li>
                <li><a href="restaurants.jsp">Restaurants</a></li>
                <li><a href="admin.jsp">Admin</a></li>
            </ul>
        </nav>
        <div class="auth-buttons">
            <button class="btn btn-login" onclick="openLoginModal()">Login</button>
            <button class="btn btn-signup" onclick="openSignupModal()">Sign Up</button>
        </div>
    </header>

    <!-- Menu Hero -->
    <section class="menu-hero">
        <div class="menu-hero-content">
            <h1>Our Delicious Menu</h1>
            <p>Explore our wide variety of mouth-watering dishes</p>
        </div>
    </section>

    <!-- Category Filter -->
    <section class="category-filter">
        <div class="container">
            <button class="filter-btn active" onclick="filterMenu('all')">All</button>
            <button class="filter-btn" onclick="filterMenu('burger')">Burgers</button>
            <button class="filter-btn" onclick="filterMenu('pizza')">Pizza</button>
            <button class="filter-btn" onclick="filterMenu('beverage')">Beverages</button>
            <button class="filter-btn" onclick="filterMenu('dessert')">Desserts</button>
        </div>
    </section>

    <!-- Menu Grid -->
    <section class="menu-section">
        <div class="container">
            <div id="menuGrid" class="menu-grid">
                <div class="loading">Loading menu items...</div>
            </div>
        </div>
    </section>

    <!-- Cart Sidebar -->
    <div class="cart-sidebar" id="cartSidebar">
        <div class="cart-header">
            <h3><i class="fas fa-shopping-cart"></i> Your Cart</h3>
            <button class="close-cart" onclick="toggleCart()">×</button>
        </div>
        <div class="cart-items" id="cartItemsList">
            <p class="empty-cart">Your cart is empty</p>
        </div>
        <div class="cart-footer">
            <div class="cart-total">
                <span>Total:</span>
                <span id="cartTotal">Rs. 0.00</span>
            </div>
            <button class="btn-checkout" onclick="proceedToCheckout()">Proceed to Checkout</button>
        </div>
    </div>

    <!-- Cart Float Button -->
    <button class="cart-float-btn" onclick="toggleCart()">
        <i class="fas fa-shopping-cart"></i>
        <span class="cart-count" id="cartCount">0</span>
    </button>

    <!-- Checkout Modal -->
    <div class="modal" id="checkoutModal">
        <div class="modal-content checkout-modal">
            <div class="modal-header">
                <h3 id="checkoutTitle">Complete Your Order</h3>
                <button class="close-modal" onclick="closeCheckout()">×</button>
            </div>
            
            <!-- Step Indicator -->
            <div class="checkout-steps">
                <div class="step active" id="step1">
                    <div class="step-number">1</div>
                    <div class="step-label">Details</div>
                </div>
                <div class="step" id="step2">
                    <div class="step-number">2</div>
                    <div class="step-label">Payment</div>
                </div>
                <div class="step" id="step3">
                    <div class="step-number">3</div>
                    <div class="step-label">Confirm</div>
                </div>
            </div>

            <!-- Step 1: Customer Details -->
            <div class="checkout-step-content" id="stepContent1">
                <h4>Customer Details</h4>
                <div class="form-group">
                    <label>Full Name *</label>
                    <input type="text" id="checkoutName" required>
                </div>
                <div class="form-group">
                    <label>Phone Number *</label>
                    <input type="tel" id="checkoutPhone" required>
                </div>
                <div class="form-group">
                    <label>Delivery Address *</label>
                    <textarea id="checkoutAddress" rows="3" required></textarea>
                </div>
                <button type="button" class="btn-next" onclick="goToStep(2)">Next: Payment Method</button>
            </div>

            <!-- Step 2: Payment Method -->
            <div class="checkout-step-content" id="stepContent2" style="display: none;">
                <h4>Select Payment Method</h4>
                <div class="payment-methods">
                    <div class="payment-option" onclick="selectPayment('cod')">
                        <input type="radio" name="payment" id="paymentCOD" value="cod" checked>
                        <label for="paymentCOD">
                            <i class="fas fa-money-bill-wave"></i>
                            <div>
                                <strong>Cash on Delivery</strong>
                                <p>Pay when you receive your order</p>
                            </div>
                        </label>
                    </div>
                    <div class="payment-option" onclick="selectPayment('card')">
                        <input type="radio" name="payment" id="paymentCard" value="card">
                        <label for="paymentCard">
                            <i class="fas fa-credit-card"></i>
                            <div>
                                <strong>Credit/Debit Card</strong>
                                <p>Pay securely with your card</p>
                            </div>
                        </label>
                    </div>
                    <div class="payment-option" onclick="selectPayment('upi')">
                        <input type="radio" name="payment" id="paymentUPI" value="upi">
                        <label for="paymentUPI">
                            <i class="fas fa-mobile-alt"></i>
                            <div>
                                <strong>UPI Payment</strong>
                                <p>Pay using UPI apps</p>
                            </div>
                        </label>
                    </div>
                </div>
                <div class="checkout-buttons">
                    <button type="button" class="btn-back" onclick="goToStep(1)">Back</button>
                    <button type="button" class="btn-next" onclick="goToStep(3)">Next: Review Order</button>
                </div>
            </div>

            <!-- Step 3: Order Confirmation -->
            <div class="checkout-step-content" id="stepContent3" style="display: none;">
                <h4>Review Your Order</h4>
                <div class="order-review">
                    <div class="review-section">
                        <h5><i class="fas fa-user"></i> Customer Details</h5>
                        <p><strong>Name:</strong> <span id="reviewName"></span></p>
                        <p><strong>Phone:</strong> <span id="reviewPhone"></span></p>
                        <p><strong>Address:</strong> <span id="reviewAddress"></span></p>
                    </div>
                    <div class="review-section">
                        <h5><i class="fas fa-credit-card"></i> Payment Method</h5>
                        <p id="reviewPayment"></p>
                    </div>
                    <div class="review-section">
                        <h5><i class="fas fa-shopping-bag"></i> Order Items</h5>
                        <div id="reviewItems"></div>
                    </div>
                </div>
                <div class="order-summary">
                    <div class="total-amount">
                        <span>Total Amount:</span>
                        <span id="reviewTotal">Rs. 0.00</span>
                    </div>
                </div>
                <div class="checkout-buttons">
                    <button type="button" class="btn-back" onclick="goToStep(2)">Back</button>
                    <button type="button" class="btn-confirm" onclick="confirmOrder()">Confirm Order</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Order Success Modal -->
    <div class="modal" id="successModal">
        <div class="modal-content success-modal">
            <div class="success-icon">
                <i class="fas fa-check-circle"></i>
            </div>
            <h2>Order Placed Successfully!</h2>
            <p class="success-message">Your order has been confirmed and will be delivered soon.</p>
            <div class="order-details">
                <p><strong>Order ID:</strong> <span id="successOrderId"></span></p>
                <p><strong>Estimated Delivery:</strong> <span id="successDeliveryTime">30-45 minutes</span></p>
            </div>
            <button class="btn-success-close" onclick="closeSuccessModal()">Continue Shopping</button>
        </div>
    </div>

    <div id="alertContainer"></div>

    <!-- Login & Signup Modals from index.jsp -->
    <%@ include file="includes/auth-modals.jsp" %>

    <script src="js/foodexpress.js"></script>
    <script src="js/menu.js"></script>
</body>
</html>
