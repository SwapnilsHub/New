<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Restaurants - FoodExpress</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/foodexpress.css">
    <link rel="stylesheet" href="css/restaurants.css">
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
                <li><a href="restaurants.jsp" class="active">Restaurants</a></li>
                <li><a href="admin.jsp">Admin</a></li>
            </ul>
        </nav>
        <div class="auth-buttons">
            <button class="btn btn-login" onclick="openLoginModal()">Login</button>
            <button class="btn btn-signup" onclick="openSignupModal()">Sign Up</button>
        </div>
    </header>

    <!-- Restaurants Hero -->
    <section class="restaurants-hero">
        <div class="hero-content">
            <h1>Partner Restaurants</h1>
            <p>Discover the best restaurants in your area</p>
        </div>
    </section>

    <!-- Search & Filter -->
    <section class="search-section">
        <div class="container">
            <div class="search-bar">
                <i class="fas fa-search"></i>
                <input type="text" id="restaurantSearch" placeholder="Search restaurants, cuisines...">
            </div>
        </div>
    </section>

    <!-- Restaurants Grid -->
    <section class="restaurants-section">
        <div class="container">
            <h2 class="section-title">Popular Restaurants</h2>
            <div class="restaurants-grid">
                <!-- Restaurant 1 -->
                <div class="restaurant-card">
                    <div class="restaurant-img">
                        <img src="https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=500" alt="Restaurant">
                        <div class="restaurant-badge">
                            <i class="fas fa-star"></i> 4.8
                        </div>
                    </div>
                    <div class="restaurant-content">
                        <h3>The Golden Spoon</h3>
                        <p class="restaurant-cuisine"><i class="fas fa-utensils"></i> Italian, Continental</p>
                        <p class="restaurant-location"><i class="fas fa-map-marker-alt"></i> Downtown, 2.3 km</p>
                        <div class="restaurant-footer">
                            <span class="delivery-time"><i class="fas fa-clock"></i> 30-40 min</span>
                            <a href="menu.jsp" class="btn-view-menu">View Menu</a>
                        </div>
                    </div>
                </div>

                <!-- Restaurant 2 -->
                <div class="restaurant-card">
                    <div class="restaurant-img">
                        <img src="https://images.unsplash.com/photo-1555396273-367ea4eb4db5?w=500" alt="Restaurant">
                        <div class="restaurant-badge">
                            <i class="fas fa-star"></i> 4.6
                        </div>
                    </div>
                    <div class="restaurant-content">
                        <h3>Burger Palace</h3>
                        <p class="restaurant-cuisine"><i class="fas fa-utensils"></i> American, Fast Food</p>
                        <p class="restaurant-location"><i class="fas fa-map-marker-alt"></i> City Center, 1.5 km</p>
                        <div class="restaurant-footer">
                            <span class="delivery-time"><i class="fas fa-clock"></i> 20-30 min</span>
                            <a href="menu.jsp" class="btn-view-menu">View Menu</a>
                        </div>
                    </div>
                </div>

                <!-- Restaurant 3 -->
                <div class="restaurant-card">
                    <div class="restaurant-img">
                        <img src="https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=500" alt="Restaurant">
                        <div class="restaurant-badge">
                            <i class="fas fa-star"></i> 4.9
                        </div>
                    </div>
                    <div class="restaurant-content">
                        <h3>Pizza Paradise</h3>
                        <p class="restaurant-cuisine"><i class="fas fa-utensils"></i> Italian, Pizza</p>
                        <p class="restaurant-location"><i class="fas fa-map-marker-alt"></i> West End, 3.1 km</p>
                        <div class="restaurant-footer">
                            <span class="delivery-time"><i class="fas fa-clock"></i> 25-35 min</span>
                            <a href="menu.jsp" class="btn-view-menu">View Menu</a>
                        </div>
                    </div>
                </div>

                <!-- Restaurant 4 -->
                <div class="restaurant-card">
                    <div class="restaurant-img">
                        <img src="https://images.unsplash.com/photo-1552566626-52f8b828add9?w=500" alt="Restaurant">
                        <div class="restaurant-badge">
                            <i class="fas fa-star"></i> 4.7
                        </div>
                    </div>
                    <div class="restaurant-content">
                        <h3>Asian Fusion</h3>
                        <p class="restaurant-cuisine"><i class="fas fa-utensils"></i> Chinese, Thai, Japanese</p>
                        <p class="restaurant-location"><i class="fas fa-map-marker-alt"></i> East Side, 2.8 km</p>
                        <div class="restaurant-footer">
                            <span class="delivery-time"><i class="fas fa-clock"></i> 35-45 min</span>
                            <a href="menu.jsp" class="btn-view-menu">View Menu</a>
                        </div>
                    </div>
                </div>

                <!-- Restaurant 5 -->
                <div class="restaurant-card">
                    <div class="restaurant-img">
                        <img src="https://images.unsplash.com/photo-1578474846511-04ba529f0b88?w=500" alt="Restaurant">
                        <div class="restaurant-badge">
                            <i class="fas fa-star"></i> 4.5
                        </div>
                    </div>
                    <div class="restaurant-content">
                        <h3>Healthy Bites</h3>
                        <p class="restaurant-cuisine"><i class="fas fa-utensils"></i> Healthy, Salads, Smoothies</p>
                        <p class="restaurant-location"><i class="fas fa-map-marker-alt"></i> North Plaza, 1.9 km</p>
                        <div class="restaurant-footer">
                            <span class="delivery-time"><i class="fas fa-clock"></i> 15-25 min</span>
                            <a href="menu.jsp" class="btn-view-menu">View Menu</a>
                        </div>
                    </div>
                </div>

                <!-- Restaurant 6 -->
                <div class="restaurant-card">
                    <div class="restaurant-img">
                        <img src="https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=500" alt="Restaurant">
                        <div class="restaurant-badge">
                            <i class="fas fa-star"></i> 4.8
                        </div>
                    </div>
                    <div class="restaurant-content">
                        <h3>Sweet Treats</h3>
                        <p class="restaurant-cuisine"><i class="fas fa-utensils"></i> Desserts, Bakery, Cafe</p>
                        <p class="restaurant-location"><i class="fas fa-map-marker-alt"></i> South Mall, 2.5 km</p>
                        <div class="restaurant-footer">
                            <span class="delivery-time"><i class="fas fa-clock"></i> 20-30 min</span>
                            <a href="menu.jsp" class="btn-view-menu">View Menu</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="why-partner">
        <div class="container">
            <h2 class="section-title">Why Partner With Us</h2>
            <div class="features-grid">
                <div class="feature-box">
                    <div class="feature-icon">
                        <i class="fas fa-users"></i>
                    </div>
                    <h3>Large Customer Base</h3>
                    <p>Reach thousands of hungry customers</p>
                </div>
                <div class="feature-box">
                    <div class="feature-icon">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <h3>Grow Your Business</h3>
                    <p>Increase sales with online ordering</p>
                </div>
                <div class="feature-box">
                    <div class="feature-icon">
                        <i class="fas fa-headset"></i>
                    </div>
                    <h3>24/7 Support</h3>
                    <p>Dedicated support for partners</p>
                </div>
            </div>
        </div>
    </section>

    <%@ include file="includes/auth-modals.jsp" %>

    <script src="js/foodexpress.js"></script>
    <script src="js/restaurants.js"></script>
</body>
</html>
