let foodItems = [];
let cart = [];

// Load food items when page loads
window.addEventListener('DOMContentLoaded', loadFoodItems);

function loadFoodItems() {
    fetch('food')
        .then(response => response.json())
        .then(data => {
            foodItems = data;
            displayFoodItems();
        })
        .catch(error => showAlert('Error loading menu: ' + error, 'error'));
}

function displayFoodItems() {
    const menuDiv = document.getElementById('foodMenu');
    if (foodItems.length === 0) {
        menuDiv.innerHTML = '<div class="empty-state"><h3>No items available</h3></div>';
        return;
    }
    
    let html = '';
    foodItems.forEach(item => {
        html += `
            <div class="food-item">
                <h3>${item.name}</h3>
                <p class="price">Rs. ${item.price}</p>
                <div style="margin-top: 15px;">
                    <input type="number" id="qty-${item.id}" min="1" value="1" 
                           style="width: 60px; margin-right: 10px;">
                    <button class="btn btn-primary" onclick="addToCart(${item.id})">Add to Cart</button>
                </div>
            </div>
        `;
    });
    menuDiv.innerHTML = html;
}

function addToCart(foodItemId) {
    const qtyInput = document.getElementById('qty-' + foodItemId);
    const quantity = parseInt(qtyInput.value) || 1;
    const foodItem = foodItems.find(item => item.id === foodItemId);
    
    if (!foodItem) return;
    
    const existingItem = cart.find(item => item.foodItemId === foodItemId);
    if (existingItem) {
        existingItem.quantity += quantity;
    } else {
        cart.push({
            foodItemId: foodItem.id,
            name: foodItem.name,
            price: foodItem.price,
            quantity: quantity
        });
    }
    
    updateCart();
    showAlert(`Added ${foodItem.name} to cart!`, 'success');
}

function removeFromCart(foodItemId) {
    cart = cart.filter(item => item.foodItemId !== foodItemId);
    updateCart();
}

function updateCart() {
    const cartItemsDiv = document.getElementById('cartItems');
    const cartTotalDiv = document.getElementById('cartTotal');
    
    if (cart.length === 0) {
        cartItemsDiv.innerHTML = '<p style="color: #999; text-align: center; padding: 20px;">Cart is empty</p>';
        cartTotalDiv.innerHTML = 'Total: Rs. 0.00';
        return;
    }
    
    let html = '';
    let total = 0;
    
    cart.forEach(item => {
        const itemTotal = item.price * item.quantity;
        total += itemTotal;
        html += `
            <div class="cart-item">
                <div style="display: flex; justify-content: space-between; align-items: center;">
                    <div>
                        <strong>${item.name}</strong><br>
                        <small>Rs. ${item.price} x ${item.quantity}</small>
                    </div>
                    <div style="text-align: right;">
                        <div style="font-weight: bold; color: #764ba2;">Rs. ${itemTotal.toFixed(2)}</div>
                        <button onclick="removeFromCart(${item.foodItemId})" 
                                style="background: #dc3545; color: white; border: none; padding: 5px 10px; 
                                       border-radius: 3px; cursor: pointer; font-size: 0.8em; margin-top: 5px;">
                            Remove
                        </button>
                    </div>
                </div>
            </div>
        `;
    });
    
    cartItemsDiv.innerHTML = html;
    cartTotalDiv.innerHTML = `Total: Rs. ${total.toFixed(2)}`;
}

function placeOrder() {
    if (cart.length === 0) {
        showAlert('Your cart is empty!', 'error');
        return;
    }
    
    const customerName = document.getElementById('customerName').value.trim();
    const customerPhone = document.getElementById('customerPhone').value.trim();
    const customerAddress = document.getElementById('customerAddress').value.trim();
    
    if (!customerName || !customerPhone || !customerAddress) {
        showAlert('Please fill in all customer details!', 'error');
        return;
    }
    
    const orderData = {
        customerName: customerName,
        phone: customerPhone,
        address: customerAddress,
        items: cart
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
            showAlert('Order placed successfully! Order ID: ' + data.data.id, 'success');
            cart = [];
            updateCart();
            document.getElementById('customerName').value = '';
            document.getElementById('customerPhone').value = '';
            document.getElementById('customerAddress').value = '';
        } else {
            showAlert('Error: ' + data.message, 'error');
        }
    })
    .catch(error => showAlert('Error placing order: ' + error, 'error'));
}

function showAlert(message, type) {
    const alertDiv = document.getElementById('alertContainer');
    const alertClass = type === 'success' ? 'alert-success' : 'alert-error';
    alertDiv.innerHTML = `<div class="alert ${alertClass}">${message}</div>`;
    setTimeout(() => alertDiv.innerHTML = '', 5000);
}
