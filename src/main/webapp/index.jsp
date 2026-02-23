<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FoodExpress - Online Food Delivery</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/foodexpress.css">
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
                <li><a href="#home">Home</a></li>
                <li><a href="menu.jsp">Menu</a></li>
                <li><a href="restaurants.jsp">Restaurants</a></li>
                <li><a href="admin.jsp">Admin</a></li>
            </ul>
        </nav>
        <div class="auth-buttons">
            <button class="btn btn-login" onclick="openLoginModal()">Login</button>
            <button class="btn btn-signup" onclick="openSignupModal()">Sign Up</button>
        </div>
    </header>

    <!-- Hero Section -->
    <section class="hero" id="home">
        <div class="hero-content">
            <h2>Delicious Food Delivered to Your Doorstep</h2>
            <p>Order from the best restaurants in town and get it delivered hot and fresh!</p>
            <a href="menu.jsp"><button class="btn-order">Order Now <i class="fas fa-arrow-right"></i></button></a>
        </div>
    </section>

    <!-- Features Section -->
    <section class="features" id="features">
        <div class="section-title">
            <h2>Why Choose FoodExpress?</h2>
            <p>We provide the best food delivery experience with quality and speed</p>
        </div>
        <div class="feature-cards">
            <div class="feature-card">
                <i class="fas fa-shipping-fast"></i>
                <h3>Fast Delivery</h3>
                <p>Get your food delivered within 30 minutes or less</p>
            </div>
            <div class="feature-card">
                <i class="fas fa-shield-alt"></i>
                <h3>Safe & Hygienic</h3>
                <p>All safety measures followed for contactless delivery</p>
            </div>
            <div class="feature-card">
                <i class="fas fa-star"></i>
                <h3>Quality Food</h3>
                <p>Fresh ingredients and best quality food guaranteed</p>
            </div>
        </div>
    </section>

    <!-- Food Categories -->
    <section class="food-categories">
        <div class="section-title">
            <h2>Popular Categories</h2>
            <p>Explore our wide variety of delicious cuisines</p>
        </div>
        <div class="categories">
            <div class="category">
                <div class="category-img">
                    <img src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400" alt="Burger">
                </div>
                <div class="category-content">
                    <h3>Burgers</h3>
                    <p>Juicy and delicious burgers</p>
                    <a href="menu.jsp" class="btn-category">Order Now</a>
                </div>
            </div>
            <div class="category">
                <div class="category-img">
                    <img src="https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400" alt="Pizza">
                </div>
                <div class="category-content">
                    <h3>Pizza</h3>
                    <p>Cheesy and hot pizzas</p>
                    <a href="menu.jsp" class="btn-category">Order Now</a>
                </div>
            </div>
            <div class="category">
                <div class="category-img">
                    <img src="https://images.unsplash.com/photo-1606755962773-d324e0a13086?w=400" alt="Desserts">
                </div>
                <div class="category-content">
                    <h3>Beverages</h3>
                    <p>Refreshing drinks</p>
                    <a href="menu.jsp" class="btn-category">Order Now</a>
                </div>
            </div>
        </div>
    </section>

    <!-- App Download Section -->
    <section class="app-download">
        <h2>Download Our Mobile App</h2>
        <p>Get exclusive deals and faster ordering experience on our mobile app</p>
        <div class="app-buttons">
            <a href="#" class="app-btn">
                <i class="fab fa-apple"></i>
                <div>
                    <small>Download on</small><br>
                    <strong>App Store</strong>
                </div>
            </a>
            <a href="#" class="app-btn">
                <i class="fab fa-google-play"></i>
                <div>
                    <small>Get it on</small><br>
                    <strong>Google Play</strong>
                </div>
            </a>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <div class="footer-content">
            <div class="footer-col">
                <h3>FoodExpress</h3>
                <p>Delivering happiness, one meal at a time.</p>
                <div class="social-icons">
                    <a href="#"><i class="fab fa-facebook"></i></a>
                    <a href="#"><i class="fab fa-twitter"></i></a>
                    <a href="#"><i class="fab fa-instagram"></i></a>
                    <a href="#"><i class="fab fa-youtube"></i></a>
                </div>
            </div>
            <div class="footer-col">
                <h3>Quick Links</h3>
                <ul>
                    <li><a href="#home">Home</a></li>
                    <li><a href="menu.jsp">Menu</a></li>
                    <li><a href="restaurants.jsp">Restaurants</a></li>
                    <li><a href="admin.jsp">Admin Panel</a></li>
                </ul>
            </div>
            <div class="footer-col">
                <h3>Support</h3>
                <ul>
                    <li><a href="#">Help Center</a></li>
                    <li><a href="#">Terms of Service</a></li>
                    <li><a href="#">Privacy Policy</a></li>
                    <li><a href="#">Contact Us</a></li>
                </ul>
            </div>
            <div class="footer-col">
                <h3>Contact</h3>
                <ul>
                    <li><i class="fas fa-phone"></i> +1 234 567 890</li>
                    <li><i class="fas fa-envelope"></i> info@foodexpress.com</li>
                    <li><i class="fas fa-map-marker-alt"></i> 123 Food Street, City</li>
                </ul>
            </div>
        </div>
        <div class="copyright">
            <p>&copy; 2025 FoodExpress. All rights reserved. | Built with JSP + JDBC + MySQL</p>
        </div>
    </footer>

    <!-- Login Modal -->
    <div class="login-modal" id="loginModal">
        <div class="login-container">
            <div class="login-left">
                <img src="https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=500" alt="Food">
            </div>
            <div class="login-right">
                <button class="close-btn" onclick="closeLoginModal()">&times;</button>
                <h2>Welcome Back!</h2>
                <p>Login to continue ordering delicious food</p>
                <form id="loginForm">
                    <div class="form-group">
                        <i class="fas fa-envelope"></i>
                        <input type="email" placeholder="Email" required>
                    </div>
                    <div class="form-group">
                        <i class="fas fa-lock"></i>
                        <input type="password" placeholder="Password" required>
                    </div>
                    <button type="submit" class="btn-submit">Login</button>
                    <p class="switch-form">Don't have an account? <a href="#" onclick="switchToSignup()">Sign Up</a></p>
                </form>
            </div>
        </div>
    </div>

    <!-- Signup Modal -->
    <div class="login-modal" id="signupModal">
        <div class="login-container">
            <div class="login-left">
                <img src="https://images.unsplash.com/photo-1565958011703-44f9829ba187?w=500" alt="Food">
            </div>
            <div class="login-right">
                <button class="close-btn" onclick="closeSignupModal()">&times;</button>
                <h2>Join FoodExpress!</h2>
                <p>Create an account to start ordering</p>
                <form id="signupForm">
                    <div class="form-group">
                        <i class="fas fa-user"></i>
                        <input type="text" placeholder="Full Name" required>
                    </div>
                    <div class="form-group">
                        <i class="fas fa-envelope"></i>
                        <input type="email" placeholder="Email" required>
                    </div>
                    <div class="form-group">
                        <i class="fas fa-phone"></i>
                        <input type="tel" placeholder="Phone Number" required>
                    </div>
                    <div class="form-group">
                        <i class="fas fa-lock"></i>
                        <input type="password" placeholder="Password" required>
                    </div>
                    <button type="submit" class="btn-submit">Sign Up</button>
                    <p class="switch-form">Already have an account? <a href="#" onclick="switchToLogin()">Login</a></p>
                </form>
            </div>
        </div>
    </div>

    <script src="js/foodexpress.js"></script>
</body>
</html>
