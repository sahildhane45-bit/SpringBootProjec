<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Admin · Sellers</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" />
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,400;14..32,500;14..32,600;14..32,700&display=swap" rel="stylesheet" />
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: 'Inter', sans-serif; background: #f7f5f2; color: #1c1c1c; line-height: 1.5; }
    a { text-decoration: none; color: inherit; }
    
    .admin-wrapper { display: flex; min-height: 100vh; }
    .sidebar {
      width: 260px;
      background: #1c1c1c;
      color: #b0b0b0;
      padding: 24px 0;
      position: fixed;
      height: 100vh;
      overflow-y: auto;
      z-index: 100;
    }
    .sidebar .logo { font-size: 1.5rem; font-weight: 700; color: #fff; padding: 0 24px 30px 24px; border-bottom: 1px solid #333; margin-bottom: 20px; }
    .sidebar .logo span { color: #b8915c; }
    .sidebar .nav-item {
      display: flex;
      align-items: center;
      gap: 14px;
      padding: 12px 24px;
      color: #b0b0b0;
      transition: 0.2s;
      cursor: pointer;
      border-left: 3px solid transparent;
    }
    .sidebar .nav-item:hover { background: #2a2a2a; color: #fff; }
    .sidebar .nav-item.active { background: #2a2a2a; color: #b8915c; border-left-color: #b8915c; }
    .sidebar .nav-item i { width: 20px; font-size: 1.1rem; }
    .sidebar .nav-item span { font-size: 0.9rem; font-weight: 500; }

    .main-content { margin-left: 260px; flex: 1; padding: 24px 32px; }
    .top-bar {
      background: #fff;
      padding: 16px 24px;
      border-radius: 16px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 28px;
      border: 1px solid #f0ede8;
    }
    .top-bar h2 { font-size: 1.4rem; font-weight: 600; }
    .top-bar .admin-info { display: flex; align-items: center; gap: 16px; }
    .top-bar .admin-info span { font-size: 0.9rem; color: #777; }
    .top-bar .admin-info .avatar { width: 40px; height: 40px; border-radius: 50%; background: #b8915c; color: #fff; display: flex; align-items: center; justify-content: center; font-weight: 600; }

    .table-container {
      background: #fff;
      border-radius: 20px;
      padding: 24px;
      border: 1px solid #f0ede8;
      overflow-x: auto;
    }
    .table-container .header-actions {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 20px;
      flex-wrap: wrap;
      gap: 12px;
    }
    .table-container .header-actions input {
      padding: 10px 18px;
      border-radius: 60px;
      border: 1px solid #e0ddd8;
      background: #faf8f6;
      font-size: 0.85rem;
      outline: none;
      min-width: 250px;
    }
    .table-container .header-actions input:focus { border-color: #b8915c; }
    .table-container .header-actions .btn-add {
      background: #b8915c;
      color: #fff;
      padding: 10px 24px;
      border-radius: 60px;
      font-weight: 600;
      border: none;
      cursor: pointer;
      transition: 0.2s;
    }
    .table-container .header-actions .btn-add:hover { background: #1c1c1c; }

    table { width: 100%; border-collapse: collapse; }
    table th { text-align: left; padding: 12px 8px; border-bottom: 2px solid #f0ede8; font-weight: 600; font-size: 0.85rem; color: #555; }
    table td { padding: 12px 8px; border-bottom: 1px solid #f0ede8; font-size: 0.9rem; }
    .status-badge {
      padding: 4px 14px;
      border-radius: 60px;
      font-size: 0.7rem;
      font-weight: 600;
      display: inline-block;
    }
    .status-badge.active { background: #d4edda; color: #155724; }
    .status-badge.inactive { background: #f8d7da; color: #721c24; }
    .status-badge.pending { background: #fff3cd; color: #856404; }
    .actions a { margin: 0 6px; color: #777; transition: 0.2s; }
    .actions a:hover { color: #b8915c; }
    .store-badge {
      background: #f2efea;
      padding: 2px 12px;
      border-radius: 60px;
      font-size: 0.75rem;
      display: inline-block;
    }

    .pagination-controls {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-top: 16px;
      font-size: 0.85rem;
      color: #777;
      flex-wrap: wrap;
      gap: 12px;
    }
    .pagination-controls .page-buttons {
      display: flex;
      gap: 8px;
    }
    .pagination-controls .page-buttons button {
      padding: 6px 14px;
      border-radius: 60px;
      border: 1px solid #e0ddd8;
      background: #fff;
      cursor: pointer;
      transition: 0.2s;
      font-family: inherit;
      font-size: 0.85rem;
    }
    .pagination-controls .page-buttons button:hover:not(:disabled) {
      background: #b8915c;
      color: #fff;
      border-color: #b8915c;
    }
    .pagination-controls .page-buttons button.active {
      background: #1c1c1c;
      color: #fff;
      border-color: #1c1c1c;
    }
    .pagination-controls .page-buttons button:disabled {
      opacity: 0.4;
      cursor: not-allowed;
    }

    /* Modal Styles */
    .modal-overlay {
      display: none;
      position: fixed;
      top: 0;
      left: 0;
      right: 0;
      bottom: 0;
      background: rgba(0,0,0,0.5);
      z-index: 1000;
      align-items: center;
      justify-content: center;
      padding: 20px;
    }
    .modal-overlay.active { display: flex; }
    .modal {
      background: #fff;
      border-radius: 28px;
      max-width: 550px;
      width: 100%;
      padding: 32px;
      max-height: 90vh;
      overflow-y: auto;
      animation: slideDown 0.3s ease;
    }
    @keyframes slideDown {
      from { transform: translateY(-30px); opacity: 0; }
      to { transform: translateY(0); opacity: 1; }
    }
    .modal .modal-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 24px;
    }
    .modal .modal-header h3 { font-size: 1.4rem; font-weight: 700; }
    .modal .modal-header .close-btn {
      background: none;
      border: none;
      font-size: 1.5rem;
      cursor: pointer;
      color: #999;
      transition: 0.2s;
    }
    .modal .modal-header .close-btn:hover { color: #1c1c1c; }
    .modal .form-group { margin-bottom: 18px; }
    .modal .form-group label {
      display: block;
      font-weight: 600;
      font-size: 0.85rem;
      margin-bottom: 6px;
      color: #333;
    }
    .modal .form-group input, .modal .form-group select {
      width: 100%;
      padding: 12px 16px;
      border: 1px solid #e0ddd8;
      border-radius: 12px;
      font-size: 0.95rem;
      background: #faf8f6;
      outline: none;
      transition: 0.2s;
      font-family: inherit;
    }
    .modal .form-group input:focus, .modal .form-group select:focus {
      border-color: #b8915c;
      background: #fff;
    }
    .modal .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
    .modal .btn-submit {
      width: 100%;
      background: #b8915c;
      color: #fff;
      padding: 14px;
      border: none;
      border-radius: 60px;
      font-weight: 600;
      font-size: 1rem;
      cursor: pointer;
      transition: 0.2s;
      margin-top: 8px;
    }
    .modal .btn-submit:hover { background: #1c1c1c; }

    .footer { background: #0f0f0f; color: #b0b0b0; margin-top: 40px; padding: 32px 0 20px; border-radius: 16px; }
    .footer .container { max-width: 1380px; margin: 0 auto; padding: 0 24px; display: grid; grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); gap: 30px; }
    .footer h5 { color: #fff; font-weight: 600; margin-bottom: 12px; font-size: 0.95rem; }
    .footer a { display: block; margin: 4px 0; font-size: 0.8rem; transition: 0.2s; }
    .footer a:hover { color: #fff; }
    .footer-bottom { border-top: 1px solid #222; margin-top: 24px; padding-top: 16px; text-align: center; font-size: 0.7rem; color: #666; }

    @media (max-width: 768px) { .sidebar { width: 200px; } .main-content { margin-left: 200px; padding: 16px; } }
    @media (max-width: 576px) { 
      .sidebar { width: 60px; } 
      .sidebar .logo { font-size: 0; padding: 0 12px 20px 12px; } 
      .sidebar .logo span { font-size: 1.2rem; } 
      .sidebar .nav-item span { display: none; } 
      .sidebar .nav-item { padding: 14px 18px; justify-content: center; } 
      .main-content { margin-left: 60px; padding: 12px; } 
      .table-container .header-actions { flex-direction: column; align-items: stretch; }
      .table-container .header-actions input { min-width: auto; }
      .pagination-controls { flex-direction: column; align-items: center; }
      .modal .form-row { grid-template-columns: 1fr; }
    }
  </style>
</head>
<body>
  <div class="admin-wrapper">
    	  <%@ include file="sidebar.jsp" %>

    <main class="main-content">
      <div class="top-bar">
        <h2><i class="fas fa-store-alt" style="color:#b8915c;"></i> Seller Management</h2>
        <div class="admin-info">
          <span><i class="far fa-calendar-alt"></i> June 2026</span>
          <span>|</span>
          <span>Admin</span>
          <div class="avatar">A</div>
        </div>
      </div>

      <div class="table-container">
        <div class="header-actions">
          <input type="text" id="searchInput" placeholder="Search sellers by name or store..." onkeyup="searchSellers()" />
          <button class="btn-add" onclick="openAddSellerModal()"><i class="fas fa-plus"></i> Add Seller</button>
        </div>
        <div style="overflow-x:auto;">
          <table>
            <thead>
              <tr>
                <th>Store Name</th>
                <th>Owner</th>
                <th>Email</th>
                <th>Products</th>
                <th>Status</th>
                <th>Actions</th>
              </tr>
            </thead>
            <tbody id="sellersTableBody">
              <!-- Sellers will be rendered by JavaScript -->
            </tbody>
          </table>
        </div>
        <div class="pagination-controls">
          <span id="showingInfo">Showing 1-4 of 86 sellers</span>
          <div class="page-buttons" id="paginationButtons">
            <!-- Pagination buttons will be rendered by JavaScript -->
          </div>
        </div>
      </div>

      <footer class="footer">
        <div class="container">
          <div><h5>VogueStreet</h5><a href="about">About us</a><a href="contact">Contact</a></div>
          <div><h5>Customer care</h5><a href="my-orders">My orders</a><a href="wishlist">Wishlist</a><a href="faq">FAQ</a></div>
          <div><h5>Policies</h5><a href="privacy-policy">Privacy</a><a href="terms">Terms</a></div>
          <div><h5>Connect</h5><a href="#"><i class="fab fa-instagram"></i> Instagram</a><a href="#"><i class="fab fa-youtube"></i> YouTube</a></div>
        </div>
        <div class="footer-bottom">&copy; 2026 VogueStreet · Admin Panel</div>
      </footer>
    </main>
  </div>

  <!-- Add Seller Modal -->
  <div class="modal-overlay" id="addSellerModal">
    <div class="modal">
      <div class="modal-header">
        <h3><i class="fas fa-store" style="color:#b8915c;"></i> Add New Seller</h3>
        <button class="close-btn" onclick="closeAddSellerModal()">&times;</button>
      </div>
      <form id="addSellerForm" onsubmit="addSeller(event)">
        <div class="form-group">
          <label>Store Name</label>
          <input type="text" id="storeName" placeholder="Enter store name" required />
        </div>
        <div class="form-group">
          <label>Owner Name</label>
          <input type="text" id="ownerName" placeholder="Enter owner full name" required />
        </div>
        <div class="form-group">
          <label>Email Address</label>
          <input type="email" id="sellerEmail" placeholder="Enter email address" required />
        </div>
        <div class="form-row">
          <div class="form-group">
            <label>Phone Number</label>
            <input type="tel" id="sellerPhone" placeholder="Enter phone number" />
          </div>
          <div class="form-group">
            <label>Status</label>
            <select id="sellerStatus">
              <option value="active">Active</option>
              <option value="pending">Pending</option>
              <option value="inactive">Inactive</option>
            </select>
          </div>
        </div>
        <div class="form-group">
          <label>Store Description</label>
          <input type="text" id="storeDesc" placeholder="Brief description of the store" />
        </div>
        <button type="submit" class="btn-submit"><i class="fas fa-check"></i> Add Seller</button>
      </form>
    </div>
  </div>

  <script>
    // Seller Data
    let sellers = [
      { id: 1, store: "Fashion Hub", owner: "Jane Smith", email: "jane@fashionhub.com", products: 24, status: "active" },
      { id: 2, store: "Trendy Wear", owner: "Mike Johnson", email: "mike@trendywear.com", products: 18, status: "active" },
      { id: 3, store: "Urban Style", owner: "Priya Sharma", email: "priya@urbanstyle.com", products: 12, status: "pending" },
      { id: 4, store: "Luxe Collection", owner: "David Chen", email: "david@luxe.com", products: 8, status: "inactive" }
    ];

    let currentPage = 1;
    const itemsPerPage = 4;
    let filteredSellers = [...sellers];
    let nextId = 5;

    function renderSellers(sellersToRender) {
      const tbody = document.getElementById('sellersTableBody');
      const startIndex = (currentPage - 1) * itemsPerPage;
      const endIndex = Math.min(startIndex + itemsPerPage, sellersToRender.length);
      const pageItems = sellersToRender.slice(startIndex, endIndex);

      if (pageItems.length === 0) {
        tbody.innerHTML = `
          <tr>
            <td colspan="6" style="text-align:center; padding:40px; color:#999;">
              <i class="fas fa-store-slash" style="font-size:2rem; display:block; margin-bottom:8px;"></i>
              No sellers found
            </td>
          </tr>
        `;
      } else {
        tbody.innerHTML = pageItems.map(s => `
          <tr>
            <td><span class="store-badge"><i class="fas fa-store"></i> ${s.store}</span></td>
            <td>${s.owner}</td>
            <td>${s.email}</td>
            <td>${s.products}</td>
            <td><span class="status-badge ${s.status}">${s.status.charAt(0).toUpperCase() + s.status.slice(1)}</span></td>
            <td class="actions">
              <a href="#" onclick="editSeller(${s.id})"><i class="fas fa-edit"></i></a>
              <a href="#" onclick="toggleSellerStatus(${s.id})">
                <i class="fas ${s.status === 'active' ? 'fa-ban' : 'fa-check'}" style="color:${s.status === 'active' ? '#e74c3c' : '#2ecc71'};"></i>
              </a>
              <a href="#" onclick="deleteSeller(${s.id})"><i class="fas fa-trash" style="color:#e74c3c;"></i></a>
            </td>
          </tr>
        `).join('');
      }

      const total = sellersToRender.length;
      const start = total === 0 ? 0 : startIndex + 1;
      const end = Math.min(endIndex, total);
      document.getElementById('showingInfo').textContent = total === 0 ? 'Showing 0 of 0 sellers' : `Showing ${start}-${end} of ${total} sellers`;
      updatePagination(total);
    }

    function updatePagination(totalItems) {
      const totalPages = Math.ceil(totalItems / itemsPerPage);
      const container = document.getElementById('paginationButtons');
      
      if (totalPages <= 1) {
        container.innerHTML = '';
        return;
      }

      let html = '';
      html += `<button onclick="changePage(${currentPage - 1})" ${currentPage === 1 ? 'disabled' : ''}><i class="fas fa-chevron-left"></i></button>`;

      const maxVisible = 5;
      let startPage = Math.max(1, currentPage - Math.floor(maxVisible / 2));
      let endPage = Math.min(totalPages, startPage + maxVisible - 1);
      
      if (endPage - startPage < maxVisible - 1) {
        startPage = Math.max(1, endPage - maxVisible + 1);
      }

      if (startPage > 1) {
        html += `<button onclick="changePage(1)">1</button>`;
        if (startPage > 2) html += `<span style="padding: 0 4px; color:#999;">…</span>`;
      }

      for (let i = startPage; i <= endPage; i++) {
        html += `<button onclick="changePage(${i})" class="${i === currentPage ? 'active' : ''}">${i}</button>`;
      }

      if (endPage < totalPages) {
        if (endPage < totalPages - 1) html += `<span style="padding: 0 4px; color:#999;">…</span>`;
        html += `<button onclick="changePage(${totalPages})">${totalPages}</button>`;
      }

      html += `<button onclick="changePage(${currentPage + 1})" ${currentPage === totalPages ? 'disabled' : ''}><i class="fas fa-chevron-right"></i></button>`;
      container.innerHTML = html;
    }

    function changePage(page) {
      const totalPages = Math.ceil(filteredSellers.length / itemsPerPage);
      if (page < 1 || page > totalPages) return;
      currentPage = page;
      renderSellers(filteredSellers);
    }

    function searchSellers() {
      const query = document.getElementById('searchInput').value.toLowerCase().trim();
      
      filteredSellers = sellers.filter(s => 
        s.store.toLowerCase().includes(query) || 
        s.owner.toLowerCase().includes(query) || 
        s.email.toLowerCase().includes(query)
      );
      
      currentPage = 1;
      renderSellers(filteredSellers);
    }

    // Modal Functions
    function openAddSellerModal() {
      document.getElementById('addSellerModal').classList.add('active');
      document.body.style.overflow = 'hidden';
    }

    function closeAddSellerModal() {
      document.getElementById('addSellerModal').classList.remove('active');
      document.body.style.overflow = 'auto';
      document.getElementById('addSellerForm').reset();
    }

    // Add Seller
    function addSeller(event) {
      event.preventDefault();
      
      const store = document.getElementById('storeName').value.trim();
      const owner = document.getElementById('ownerName').value.trim();
      const email = document.getElementById('sellerEmail').value.trim();
      const phone = document.getElementById('sellerPhone').value.trim();
      const status = document.getElementById('sellerStatus').value;
      const description = document.getElementById('storeDesc').value.trim();

      // Validate
      if (!store || !owner || !email) {
        alert('Please fill in all required fields (Store Name, Owner, Email).');
        return;
      }

      // Check if email already exists
      if (sellers.some(s => s.email === email)) {
        alert('A seller with this email already exists.');
        return;
      }

      // Add new seller
      const newSeller = {
        id: nextId++,
        store: store,
        owner: owner,
        email: email,
        products: 0,
        status: status,
        phone: phone,
        description: description
      };

      sellers.push(newSeller);
      filteredSellers = [...sellers];
      
      // Reset and close modal
      closeAddSellerModal();
      
      // Refresh the view
      currentPage = Math.ceil(filteredSellers.length / itemsPerPage);
      renderSellers(filteredSellers);
      
      alert(`✅ Seller "${store}" added successfully!`);
    }

    function editSeller(id) {
      const seller = sellers.find(s => s.id === id);
      if (seller) {
        // Pre-fill the form with seller data
        document.getElementById('storeName').value = seller.store;
        document.getElementById('ownerName').value = seller.owner;
        document.getElementById('sellerEmail').value = seller.email;
        document.getElementById('sellerPhone').value = seller.phone || '';
        document.getElementById('sellerStatus').value = seller.status;
        document.getElementById('storeDesc').value = seller.description || '';
        
        // Change form to edit mode
        const form = document.getElementById('addSellerForm');
        form.onsubmit = function(e) {
          e.preventDefault();
          updateSeller(id);
        };
        
        // Change button text
        document.querySelector('.modal .btn-submit').innerHTML = '<i class="fas fa-save"></i> Update Seller';
        document.querySelector('.modal-header h3').innerHTML = '<i class="fas fa-edit" style="color:#b8915c;"></i> Edit Seller';
        
        openAddSellerModal();
      }
    }

    function updateSeller(id) {
      const seller = sellers.find(s => s.id === id);
      if (!seller) return;

      const store = document.getElementById('storeName').value.trim();
      const owner = document.getElementById('ownerName').value.trim();
      const email = document.getElementById('sellerEmail').value.trim();
      const phone = document.getElementById('sellerPhone').value.trim();
      const status = document.getElementById('sellerStatus').value;
      const description = document.getElementById('storeDesc').value.trim();

      if (!store || !owner || !email) {
        alert('Please fill in all required fields.');
        return;
      }

      // Check if email already exists (excluding current seller)
      if (sellers.some(s => s.email === email && s.id !== id)) {
        alert('A seller with this email already exists.');
        return;
      }

      seller.store = store;
      seller.owner = owner;
      seller.email = email;
      seller.status = status;
      seller.phone = phone;
      seller.description = description;

      closeAddSellerModal();
      filteredSellers = [...sellers];
      renderSellers(filteredSellers);
      
      alert(`✅ Seller "${store}" updated successfully!`);
      
      // Reset form to add mode
      resetFormToAddMode();
    }

    function resetFormToAddMode() {
      const form = document.getElementById('addSellerForm');
      form.onsubmit = addSeller;
      document.querySelector('.modal .btn-submit').innerHTML = '<i class="fas fa-check"></i> Add Seller';
      document.querySelector('.modal-header h3').innerHTML = '<i class="fas fa-store" style="color:#b8915c;"></i> Add New Seller';
      document.getElementById('addSellerForm').reset();
    }

    function toggleSellerStatus(id) {
      const seller = sellers.find(s => s.id === id);
      if (seller) {
        const newStatus = seller.status === 'active' ? 'inactive' : 'active';
        seller.status = newStatus;
        filteredSellers = [...sellers];
        renderSellers(filteredSellers);
        alert(`Seller "${seller.store}" status changed to ${newStatus}`);
      }
    }

    function deleteSeller(id) {
      const seller = sellers.find(s => s.id === id);
      if (seller && confirm(`Are you sure you want to delete seller: "${seller.store}"?`)) {
        const index = sellers.findIndex(s => s.id === id);
        if (index !== -1) {
          sellers.splice(index, 1);
          filteredSellers = [...sellers];
          if (currentPage > Math.ceil(filteredSellers.length / itemsPerPage)) {
            currentPage = Math.ceil(filteredSellers.length / itemsPerPage) || 1;
          }
          renderSellers(filteredSellers);
          alert(`Seller "${seller.store}" deleted successfully`);
        }
      }
    }

    // Close modal on overlay click
    document.getElementById('addSellerModal').addEventListener('click', function(e) {
      if (e.target === this) {
        closeAddSellerModal();
        resetFormToAddMode();
      }
    });

    // Close modal with Escape key
    document.addEventListener('keydown', function(e) {
      if (e.key === 'Escape') {
        closeAddSellerModal();
        resetFormToAddMode();
      }
    });

    // Initialize
    renderSellers(sellers);
  </script>
</body>
</html>