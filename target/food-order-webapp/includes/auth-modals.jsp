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
