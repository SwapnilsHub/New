let cart = [];
let allMenuItems = [];

// Load menu items on page load
window.addEventListener('DOMContentLoaded', function() {
    loadMenuItems();
});

function loadMenuItems() {
    fetch('food')
        .then(response => response.json())
        .then(data => {
            const items = Array.isArray(data) ? data : [];
            allMenuItems = items.map(enrichItem);
            if (!Array.isArray(data)) {
                const message = (data && data.message) ? data.message : 'Unexpected response';
                showMenuError(message);
                return;
            }
            displayMenuItems(allMenuItems);
        })
        .catch(error => {
            showMenuError(error);
        });
}

function displayMenuItems(items) {
    const grid = document.getElementById('menuGrid');
    
    if (!Array.isArray(items)) {
        showMenuError('Invalid menu data');
        return;
    }
    if (items.length === 0) {
        grid.innerHTML = '<div class="empty-state"><h3>No items available</h3></div>';
        return;
    }
    
    grid.innerHTML = items.map(item => `
        <div class="menu-card" data-category="${(item.category || 'other').toLowerCase()}">
            <div class="menu-card-img">
                <img src="${(item.imageUrl || getItemImage(item.name, item.category))}" alt="${item.name}">
                <span class="menu-badge">${(item.tag || item.category || 'Special')}</span>
            </div>
            <div class="menu-card-content">
                <h3>${item.name}</h3>
                <p>${item.description || 'Delicious and freshly prepared'}</p>
                <div class="menu-card-footer">
                    <div class="menu-price">Rs. ${item.price.toFixed(2)}</div>
                    <button class="btn-add-cart" onclick="addToCart(${item.id}, '${item.name}', ${item.price}, '${item.category}')">
                        <i class="fas fa-plus"></i> Add
                    </button>
                </div>
            </div>
        </div>
    `).join('');
}

function showMenuError(error) {
    const grid = document.getElementById('menuGrid');
    const message = typeof error === 'string' ? error : (error && error.message ? error.message : 'Unknown error');
    grid.innerHTML = `<div class="alert alert-error">Error loading menu: ${message}</div>`;
}

function enrichItem(item) {
    const i = { ...item };
    if (!i.category || i.category.trim() === '') {
        i.category = deriveCategory(i.name);
    }
    return i;
}

function deriveCategory(name) {
    const n = (name || '').toLowerCase();
    if (n.includes('pizza')) return 'Pizza';
    if (n.includes('burger') || n.includes('fries')) return 'Burger';
    if (n.includes('coke') || n.includes('shake') || n.includes('coffee') || n.includes('tea')) return 'Beverage';
    if (n.includes('ice cream') || n.includes('cake') || n.includes('dessert')) return 'Dessert';
    return 'Special';
}

function getItemImage(name, category) {
    // Specific images for individual food items
    const foodImages = {
        'Veg Burger': 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400',
        'Chicken Burger': 'https://images.unsplash.com/photo-1551783514-1b73c3988d1a?w=400',
        'Cheese Burger': 'https://images.unsplash.com/photo-1553979459-22210c205c38?w=400',
        'French Fries': 'https://images.unsplash.com/photo-1597464141522-5f5f232b92c9?w=400',
        'Veg Pizza': 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400',
        'Chicken Pizza': 'https://images.unsplash.com/photo-1585238342024-78d387f4a707?w=400',
        'Paneer Pizza': 'https://images.unsplash.com/photo-1611443683030-15b004d2c7c9?w=400',
        'Coke': 'https://images.unsplash.com/photo-1606755962773-d324e0a13086?w=400',
        'Milk Shake': 'https://images.unsplash.com/photo-1542382257-80dedb725081?w=400',
        'Ice Cream': 'https://images.unsplash.com/photo-1563805042-7684c019e1cb?w=400'
    };
    
    // Category fallback images
    const categoryImages = {
        'Burger': 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400',
        'Pizza': 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400',
        'Beverage': 'https://images.unsplash.com/photo-1606755962773-d324e0a13086?w=400',
        'Dessert': 'https://images.unsplash.com/photo-1563805042-7684c019e1cb?w=400'
    };
    
    // Return specific food image if available, otherwise category image, otherwise default
    return foodImages[name] || categoryImages[category] || 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=400';
}

function setActiveFilter(category) {
    const mapping = { all: 'all', burgers: 'burger', pizza: 'pizza', beverages: 'beverage', desserts: 'dessert' };
    document.querySelectorAll('.filter-btn').forEach(btn => {
        const label = btn.textContent.trim().toLowerCase();
        btn.classList.toggle('active', mapping[label] === category);
    });
}

function filterMenu(category) {
    setActiveFilter(category);
    if (category === 'all') {
        displayMenuItems(allMenuItems);
        return;
    }
    const filtered = allMenuItems.filter(item => (item.category || '').toLowerCase() === category.toLowerCase());
    displayMenuItems(filtered);
}

function addToCart(id, name, price, category) {
    const existingItem = cart.find(item => item.id === id);
    
    if (existingItem) {
        existingItem.quantity++;
    } else {
        cart.push({ id, name, price, category, quantity: 1 });
    }
    
    updateCart();
    showNotification('Added to cart!', 'success');
}

function removeFromCart(id) {
    cart = cart.filter(item => item.id !== id);
    updateCart();
}

function updateQuantity(id, change) {
    const item = cart.find(item => item.id === id);
    if (item) {
        item.quantity += change;
        if (item.quantity <= 0) {
            removeFromCart(id);
        } else {
            updateCart();
        }
    }
}

function updateCart() {
    const cartItemsList = document.getElementById('cartItemsList');
    const cartCount = document.getElementById('cartCount');
    const cartTotal = document.getElementById('cartTotal');
    const checkoutBtn = document.querySelector('.btn-checkout');
    
    const totalItems = cart.reduce((sum, item) => sum + item.quantity, 0);
    const totalPrice = cart.reduce((sum, item) => sum + (item.price * item.quantity), 0);
    
    cartCount.textContent = totalItems;
    cartTotal.textContent = `Rs. ${totalPrice.toFixed(2)}`;
    if (checkoutBtn) checkoutBtn.disabled = cart.length === 0;
    
    if (cart.length === 0) {
        cartItemsList.innerHTML = '<p class="empty-cart">Your cart is empty</p>';
    } else {
        cartItemsList.innerHTML = cart.map(item => `
            <div class="cart-item">
                <div class="cart-item-img">
                    <img src="${getItemImage(item.name, item.category)}" alt="${item.name}">
                </div>
                <div class="cart-item-details">
                    <div class="cart-item-name">${item.name}</div>
                    <div class="cart-item-price">Rs. ${item.price.toFixed(2)}</div>
                    <div class="cart-item-qty">
                        <button class="qty-btn" onclick="updateQuantity(${item.id}, -1)">-</button>
                        <span>${item.quantity}</span>
                        <button class="qty-btn" onclick="updateQuantity(${item.id}, 1)">+</button>
                        <button class="cart-item-remove" onclick="removeFromCart(${item.id})">
                            <i class="fas fa-trash"></i>
                        </button>
                    </div>
                </div>
            </div>
        `).join('');
    }
}

function toggleCart() {
    document.getElementById('cartSidebar').classList.toggle('active');
}

let currentStep = 1;
let selectedPaymentMethod = 'cod';

function proceedToCheckout() {
    if (cart.length === 0) {
        showNotification('Your cart is empty!', 'error');
        return;
    }
    
    // Reset to step 1
    currentStep = 1;
    updateStepIndicator();
    showStep(1);
    
    // Clear form fields
    document.getElementById('checkoutName').value = '';
    document.getElementById('checkoutPhone').value = '';
    document.getElementById('checkoutAddress').value = '';
    
    // Set default payment method
    selectedPaymentMethod = 'cod';
    document.getElementById('paymentCOD').checked = true;
    
    document.getElementById('checkoutModal').classList.add('active');
    toggleCart();
}

function closeCheckout() {
    document.getElementById('checkoutModal').classList.remove('active');
    currentStep = 1;
    updateStepIndicator();
    showStep(1);
}

function goToStep(step) {
    // Validate current step before moving
    if (step === 2) {
        // Validate step 1
        const name = document.getElementById('checkoutName').value.trim();
        const phone = document.getElementById('checkoutPhone').value.trim();
        const address = document.getElementById('checkoutAddress').value.trim();
        
        if (!name || !phone || !address) {
            showNotification('Please fill in all customer details!', 'error');
            return;
        }
    }
    
    currentStep = step;
    updateStepIndicator();
    showStep(step);
    
    // Update review section when going to step 3
    if (step === 3) {
        updateReviewSection();
    }
}

function updateStepIndicator() {
    // Update step indicators
    for (let i = 1; i <= 3; i++) {
        const stepElement = document.getElementById(`step${i}`);
        if (i <= currentStep) {
            stepElement.classList.add('active');
        } else {
            stepElement.classList.remove('active');
        }
    }
    
    // Update title
    const titles = ['Complete Your Order', 'Select Payment Method', 'Review Your Order'];
    document.getElementById('checkoutTitle').textContent = titles[currentStep - 1];
}

function showStep(step) {
    // Hide all steps
    for (let i = 1; i <= 3; i++) {
        document.getElementById(`stepContent${i}`).style.display = 'none';
    }
    
    // Show current step
    document.getElementById(`stepContent${step}`).style.display = 'block';
}

function selectPayment(method) {
    selectedPaymentMethod = method;
    
    // Update radio buttons
    document.getElementById('paymentCOD').checked = method === 'cod';
    document.getElementById('paymentCard').checked = method === 'card';
    document.getElementById('paymentUPI').checked = method === 'upi';
}

function updateReviewSection() {
    // Get customer details
    const name = document.getElementById('checkoutName').value;
    const phone = document.getElementById('checkoutPhone').value;
    const address = document.getElementById('checkoutAddress').value;
    
    // Update customer details
    document.getElementById('reviewName').textContent = name;
    document.getElementById('reviewPhone').textContent = phone;
    document.getElementById('reviewAddress').textContent = address;
    
    // Update payment method
    const paymentText = {
        'cod': 'Cash on Delivery',
        'card': 'Credit/Debit Card',
        'upi': 'UPI Payment'
    };
    document.getElementById('reviewPayment').textContent = paymentText[selectedPaymentMethod];
    
    // Update order items
    const reviewItems = document.getElementById('reviewItems');
    reviewItems.innerHTML = cart.map(item => `
        <div class="summary-item">
            <span>${item.name} x ${item.quantity}</span>
            <span>Rs. ${(item.price * item.quantity).toFixed(2)}</span>
        </div>
    `).join('');
    
    // Update total
    const totalPrice = cart.reduce((sum, item) => sum + (item.price * item.quantity), 0);
    document.getElementById('reviewTotal').textContent = `Rs. ${totalPrice.toFixed(2)}`;
}

function confirmOrder() {
    placeOrder();
}

function closeSuccessModal() {
    document.getElementById('successModal').classList.remove('active');
    closeCheckout();
}

// Handle checkout form submission
document.addEventListener('DOMContentLoaded', function() {
    const checkoutForm = document.getElementById('checkoutForm');
    if (checkoutForm) {
        checkoutForm.addEventListener('submit', function(e) {
            e.preventDefault();
            placeOrder();
        });
    }
});

function placeOrder() {
    const customerName = document.getElementById('checkoutName').value;
    const phone = document.getElementById('checkoutPhone').value;
    const address = document.getElementById('checkoutAddress').value;
    
    const orderData = {
        customerName: customerName,
        phone: phone,
        address: address,
        items: cart.map(item => ({
            foodItemId: item.id,
            quantity: item.quantity
        }))
    };
    
    fetch('order', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify(orderData)
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            // Show success modal with order details
            document.getElementById('successOrderId').textContent = '#' + data.data.id;
            document.getElementById('successModal').classList.add('active');
            
            // Clear cart and update UI
            cart = [];
            updateCart();
        } else {
            showNotification('Error: ' + data.message, 'error');
        }
    })
    .catch(error => {
        showNotification('Error placing order: ' + error, 'error');
    });
}
