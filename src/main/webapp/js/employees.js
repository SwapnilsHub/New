// Load employees when page loads
window.addEventListener('DOMContentLoaded', loadAllEmployees);

// Add employee form submission
document.getElementById('addEmployeeForm').addEventListener('submit', function(e) {
    e.preventDefault();
    addEmployee();
});

function addEmployee() {
    const params = new URLSearchParams();
    params.append('action', 'add');
    params.append('name', document.getElementById('empName').value);
    params.append('phone', document.getElementById('empPhone').value);
    params.append('address', document.getElementById('empAddress').value);
    params.append('department', document.getElementById('empDepartment').value);
    params.append('dob', document.getElementById('empDob').value);
    params.append('joiningDate', document.getElementById('empJoiningDate').value);

    fetch('employee', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: params.toString()
    })
    .then(response => response.json())
    .then(data => {
        console.log('Server response:', data);
        if (data.success) {
            showAlert(data.message, 'success');
            document.getElementById('addEmployeeForm').reset();
            loadAllEmployees();
        } else {
            showAlert('Error: ' + data.message, 'error');
        }
    })
    .catch(error => {
        console.error('Fetch error:', error);
        showAlert('Error: ' + error, 'error');
    });
}

function loadAllEmployees() {
    fetch('employee?action=list')
        .then(response => response.json())
        .then(data => {
            displayEmployees(data);
        })
        .catch(error => showAlert('Error loading employees: ' + error, 'error'));
}

function searchEmployee() {
    const searchType = document.getElementById('searchType').value;
    const searchValue = document.getElementById('searchValue').value.trim();
    
    if (!searchValue) {
        showAlert('Please enter a search value', 'error');
        return;
    }
    
    const url = `employee?action=search&searchType=${searchType}&${searchType}=${encodeURIComponent(searchValue)}`;
    
    fetch(url)
        .then(response => response.json())
        .then(data => {
            if (searchType === 'id') {
                displayEmployees(data ? [data] : []);
            } else {
                displayEmployees(data);
            }
        })
        .catch(error => showAlert('Error searching: ' + error, 'error'));
}

function displayEmployees(employees) {
    const tableDiv = document.getElementById('employeeTable');
    
    if (!employees || employees.length === 0) {
        tableDiv.innerHTML = '<div class="empty-state"><h3>No employees found</h3></div>';
        return;
    }
    
    let html = `
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Phone</th>
                    <th>Address</th>
                    <th>Department</th>
                    <th>DOB</th>
                    <th>Joining Date</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
    `;
    
    employees.forEach(emp => {
        html += `
            <tr>
                <td>${emp.id}</td>
                <td>${emp.name}</td>
                <td>${emp.phone || 'N/A'}</td>
                <td>${emp.address || 'N/A'}</td>
                <td>${emp.department || 'N/A'}</td>
                <td>${emp.dob || 'N/A'}</td>
                <td>${emp.joiningDate || 'N/A'}</td>
                <td>
                    <button class="btn btn-danger" onclick="deleteEmployee(${emp.id})">Delete</button>
                </td>
            </tr>
        `;
    });
    
    html += '</tbody></table>';
    tableDiv.innerHTML = html;
}

function deleteEmployee(id) {
    if (!confirm('Are you sure you want to delete this employee?')) {
        return;
    }
    
    const formData = new FormData();
    formData.append('action', 'delete');
    formData.append('id', id);
    
    fetch('employee', {
        method: 'POST',
        body: formData
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            showAlert(data.message, 'success');
            loadAllEmployees();
        } else {
            showAlert('Error: ' + data.message, 'error');
        }
    })
    .catch(error => showAlert('Error: ' + error, 'error'));
}

function showAlert(message, type) {
    const alertDiv = document.getElementById('alertContainer');
    const alertClass = type === 'success' ? 'alert-success' : 'alert-error';
    alertDiv.innerHTML = `<div class="alert ${alertClass}">${message}</div>`;
    setTimeout(() => alertDiv.innerHTML = '', 5000);
}
