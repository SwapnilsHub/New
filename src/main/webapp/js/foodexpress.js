// Login Modal Functions
function openLoginModal() {
    const m = document.getElementById('loginModal');
    if (m) m.style.display = 'flex';
}

function closeLoginModal() {
    const m = document.getElementById('loginModal');
    if (m) m.style.display = 'none';
}

function openSignupModal() {
    const m = document.getElementById('signupModal');
    if (m) m.style.display = 'flex';
}

function closeSignupModal() {
    const m = document.getElementById('signupModal');
    if (m) m.style.display = 'none';
}

function switchToSignup() {
    closeLoginModal();
    openSignupModal();
}

function switchToLogin() {
    closeSignupModal();
    openLoginModal();
}

window.addEventListener('click', function(event) {
    const loginModal = document.getElementById('loginModal');
    const signupModal = document.getElementById('signupModal');
    if (event.target === loginModal) {
        closeLoginModal();
    }
    if (event.target === signupModal) {
        closeSignupModal();
    }
});

// Form submissions
document.addEventListener('DOMContentLoaded', function() {
    const loginForm = document.getElementById('loginForm');
    const signupForm = document.getElementById('signupForm');
    
    if (loginForm) {
        loginForm.addEventListener('submit', function(e) {
            e.preventDefault();
            handleLogin();
        });
    }
    
    if (signupForm) {
        signupForm.addEventListener('submit', function(e) {
            e.preventDefault();
            handleSignup();
        });
    }
});

// Handle Login
function handleLogin() {
    const email = document.querySelector('#loginForm input[type="email"]').value;
    const password = document.querySelector('#loginForm input[type="password"]').value;
    
    const params = new URLSearchParams();
    params.append('action', 'login');
    params.append('email', email);
    params.append('password', password);
    
    fetch('auth', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: params.toString()
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            showNotification(data.message, 'success');
            closeLoginModal();
            updateAuthButtons(true, email);
            document.getElementById('loginForm').reset();
        } else {
            showNotification(data.message, 'error');
        }
    })
    .catch(error => {
        showNotification('Login failed: ' + error, 'error');
    });
}

// Handle Signup
function handleSignup() {
    const name = document.querySelector('#signupForm input[placeholder="Full Name"]').value;
    const email = document.querySelector('#signupForm input[type="email"]').value;
    const password = document.querySelector('#signupForm input[type="password"]').value;
    
    const params = new URLSearchParams();
    params.append('action', 'signup');
    params.append('name', name);
    params.append('email', email);
    params.append('password', password);
    
    fetch('auth', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: params.toString()
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            showNotification(data.message, 'success');
            closeSignupModal();
            updateAuthButtons(true, email);
            document.getElementById('signupForm').reset();
        } else {
            showNotification(data.message, 'error');
        }
    })
    .catch(error => {
        showNotification('Signup failed: ' + error, 'error');
    });
}

// Update auth buttons
function updateAuthButtons(isLoggedIn, email) {
    const authButtons = document.querySelector('.auth-buttons');
    if (isLoggedIn) {
        authButtons.innerHTML = `
            <span style="color: white; margin-right: 15px;">Welcome, ${email.split('@')[0]}</span>
            <button class="btn btn-login" onclick="handleLogout()">Logout</button>
        `;
    } else {
        authButtons.innerHTML = `
            <button class="btn btn-login" onclick="openLoginModal()">Login</button>
            <button class="btn btn-signup" onclick="openSignupModal()">Sign Up</button>
        `;
    }
}

// Handle Logout
function handleLogout() {
    const params = new URLSearchParams();
    params.append('action', 'logout');
    
    fetch('auth', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: params.toString()
    })
    .then(response => response.json())
    .then(data => {
        showNotification(data.message, 'success');
        updateAuthButtons(false);
    })
    .catch(error => {
        showNotification('Logout failed: ' + error, 'error');
    });
}

// Show notification
function showNotification(message, type) {
    const notification = document.createElement('div');
    notification.className = `notification ${type}`;
    notification.textContent = message;
    notification.style.cssText = `
        position: fixed;
        top: 100px;
        right: 20px;
        padding: 15px 25px;
        background: ${type === 'success' ? '#4CAF50' : '#f44336'};
        color: white;
        border-radius: 8px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        z-index: 10000;
        animation: slideIn 0.3s ease;
    `;
    
    document.body.appendChild(notification);
    
    setTimeout(() => {
        notification.style.animation = 'slideOut 0.3s ease';
        setTimeout(() => notification.remove(), 300);
    }, 3000);
}

// Smooth scrolling for anchor links
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function (e) {
        e.preventDefault();
        const target = document.querySelector(this.getAttribute('href'));
        if (target) {
            target.scrollIntoView({
                behavior: 'smooth',
                block: 'start'
            });
        }
    });
});
