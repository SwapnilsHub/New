// Load orders when page loads
window.addEventListener('DOMContentLoaded', loadOrders);

function loadOrders() {
    const limit = document.getElementById('orderLimit').value;
    
    fetch(`order?action=recent&limit=${limit}`)
        .then(response => response.json())
        .then(data => {
            displayOrders(data);
        })
        .catch(error => {
            document.getElementById('ordersContainer').innerHTML = 
                `<div class="alert alert-error">Error loading orders: ${error}</div>`;
        });
}

function displayOrders(orders) {
    const container = document.getElementById('ordersContainer');
    
    if (!orders || orders.length === 0) {
        container.innerHTML = '<div class="empty-state"><h3>No orders found</h3><p>Be the first to place an order!</p></div>';
        return;
    }
    
    let html = '';
    
    orders.forEach(order => {
        const orderDate = new Date(order.orderDate).toLocaleString();
        const total = calculateTotal(order.items);
        
        html += `
            <div class="card" style="margin-bottom: 20px;">
                <div style="display: flex; justify-content: space-between; align-items: start; margin-bottom: 15px;">
                    <div>
                        <h4 style="color: #667eea; margin-bottom: 5px;">Order #${order.id}</h4>
                        <p style="color: #999; font-size: 0.9em;">${orderDate}</p>
                    </div>
                    <div style="text-align: right;">
                        <div style="background: #667eea; color: white; padding: 5px 15px; border-radius: 15px; 
                                    font-weight: bold;">
                            Rs. ${total.toFixed(2)}
                        </div>
                    </div>
                </div>
                
                <div style="background: #f8f9fa; padding: 15px; border-radius: 8px; margin-bottom: 15px;">
                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 10px;">
                        <div>
                            <strong>Customer:</strong> ${order.customerName}
                        </div>
                        <div>
                            <strong>Phone:</strong> ${order.phone}
                        </div>
                    </div>
                    <div style="margin-top: 10px;">
                        <strong>Address:</strong> ${order.address}
                    </div>
                </div>
                
                <div>
                    <h5 style="color: #764ba2; margin-bottom: 10px;">Order Items:</h5>
                    <table style="width: 100%; border-collapse: collapse;">
                        <thead style="background: #f8f9fa;">
                            <tr>
                                <th style="padding: 10px; text-align: left;">Item</th>
                                <th style="padding: 10px; text-align: center;">Quantity</th>
                                <th style="padding: 10px; text-align: right;">Unit Price</th>
                                <th style="padding: 10px; text-align: right;">Subtotal</th>
                            </tr>
                        </thead>
                        <tbody>
        `;
        
        order.items.forEach(item => {
            const subtotal = item.unitPrice * item.quantity;
            html += `
                <tr>
                    <td style="padding: 10px;">${item.foodName}</td>
                    <td style="padding: 10px; text-align: center;">${item.quantity}</td>
                    <td style="padding: 10px; text-align: right;">Rs. ${item.unitPrice}</td>
                    <td style="padding: 10px; text-align: right; font-weight: bold;">Rs. ${subtotal.toFixed(2)}</td>
                </tr>
            `;
        });
        
        html += `
                        </tbody>
                    </table>
                </div>
            </div>
        `;
    });
    
    container.innerHTML = html;
}

function calculateTotal(items) {
    if (!items || items.length === 0) return 0;
    return items.reduce((total, item) => total + (item.unitPrice * item.quantity), 0);
}
