<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Admin · Orders</title>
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
    .table-container .header-actions .search-filters {
      display: flex;
      gap: 12px;
      flex-wrap: wrap;
      flex: 1;
    }
    .table-container .header-actions input,
    .table-container .header-actions select {
      padding: 10px 18px;
      border-radius: 60px;
      border: 1px solid #e0ddd8;
      background: #faf8f6;
      font-size: 0.85rem;
      outline: none;
    }
    .table-container .header-actions input:focus,
    .table-container .header-actions select:focus { border-color: #b8915c; }
    .table-container .header-actions input { flex: 1; min-width: 200px; }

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
    .status-badge.delivered { background: #d4edda; color: #155724; }
    .status-badge.shipped { background: #cce5ff; color: #004085; }
    .status-badge.processing { background: #fff3cd; color: #856404; }
    .status-badge.cancelled { background: #f8d7da; color: #721c24; }
    .actions a { margin: 0 6px; color: #777; transition: 0.2s; }
    .actions a:hover { color: #b8915c; }

    /* Order Details Modal */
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
      max-width: 600px;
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
      margin-bottom: 20px;
      border-bottom: 1px solid #f0ede8;
      padding-bottom: 16px;
    }
    .modal .modal-header h3 { font-size: 1.2rem; font-weight: 700; }
    .modal .modal-header .close-btn {
      background: none;
      border: none;
      font-size: 1.5rem;
      cursor: pointer;
      color: #999;
      transition: 0.2s;
    }
    .modal .modal-header .close-btn:hover { color: #1c1c1c; }
    .modal .detail-row {
      display: flex;
      justify-content: space-between;
      padding: 8px 0;
      border-bottom: 1px solid #f5f3f0;
    }
    .modal .detail-row .label { font-weight: 500; color: #777; }
    .modal .detail-row .value { font-weight: 600; }
    .modal .status-actions {
      display: flex;
      gap: 10px;
      margin-top: 16px;
      flex-wrap: wrap;
    }
    .modal .status-actions button {
      padding: 8px 20px;
      border-radius: 60px;
      border: none;
      font-weight: 600;
      cursor: pointer;
      transition: 0.2s;
      font-family: inherit;
      font-size: 0.85rem;
    }
    .modal .status-actions .btn-ship { background: #3498db; color: #fff; }
    .modal .status-actions .btn-ship:hover { background: #2980b9; }
    .modal .status-actions .btn-deliver { background: #2ecc71; color: #fff; }
    .modal .status-actions .btn-deliver:hover { background: #27ae60; }
    .modal .status-actions .btn-cancel { background: #e74c3c; color: #fff; }
    .modal .status-actions .btn-cancel:hover { background: #c0392b; }
    .modal .status-actions .btn-close-modal { background: #f2efea; color: #1c1c1c; }
    .modal .status-actions .btn-close-modal:hover { background: #e0ddd8; }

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
    .no-results {
      text-align: center;
      padding: 40px 20px;
      color: #999;
    }
    .no-results i { font-size: 2.5rem; display: block; margin-bottom: 8px; }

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
      .table-container .header-actions .search-filters { flex-direction: column; }
      .pagination-controls { flex-direction: column; align-items: center; }
      .modal { padding: 20px; }
    }
  </style>
</head>
<body>
  <div class="admin-wrapper">
    	  <%@ include file="sidebar.jsp" %>

    <main class="main-content">
      <div class="top-bar">
        <h2><i class="fas fa-clipboard-list" style="color:#b8915c;"></i> Order Management</h2>
        <div class="admin-info">
          <span><i class="far fa-calendar-alt"></i> June 2026</span>
          <span>|</span>
          <span>Admin</span>
          <div class="avatar">A</div>
        </div>
      </div>

      <div class="table-container">
        <div class="header-actions">
          <div class="search-filters">
            <input type="text" id="searchInput" placeholder="Search by order #, customer or seller..." onkeyup="searchOrders()" />
           <select id="statusFilter" onchange="filterOrders()">

			    <option value="all">All Status</option>
			    <option value="Processing">Processing</option>
			    <option value="Shipped">Shipped</option>
			    <option value="Delivered">Delivered</option>
			    <option value="Cancelled">Cancelled</option>
			
			</select>
          </div>
        </div>
        <div style="overflow-x:auto;">
          <table>
            <thead>
              <tr>
                <th>Order #</th>
                <th>Customer</th>
                <th>Seller</th>
                <th>Amount</th>
                <th>Status</th>
                <th>Date</th>
                <th>Actions</th>
              </tr>
            </thead>
            <%@ page import="java.util.List"%>
				<%@ page import="com.voguestreet.bean.Order"%>
				
				<%
				List<Order> orderList =
				(List<Order>)request.getAttribute("orderList");
				%>
				
				<tbody>
				
				<%
				if(orderList != null){
				
				for(Order o : orderList){
				%>
				
				<tr>
				
				<td>#VS-<%= o.getId() %></td>
				
				<td><%= o.getFullName() %></td>
				
				<td>VogueStreet</td>
				
				<td>₹ <%= o.getTotal() %></td>
				
				<td>
				
				<%
				if(o.getStatus().equals("Processing")){
				%>
				
				<span class="status-badge processing">
				Processing
				</span>
				
				<%
				}else if(o.getStatus().equals("Shipped")){
				%>
				
				<span class="status-badge shipped">
				Shipped
				</span>
				
				<%
				}else if(o.getStatus().equals("Delivered")){
				%>
				
				<span class="status-badge delivered">
				Delivered
				</span>
				
				<%
				}else{
				%>
				
				<span class="status-badge cancelled">
				Cancelled
				</span>
				
				<%
				}
				%>
				
				</td>
				
				<td><%= o.getOrderDate().toLocalDate() %></td>
				
				<td class="actions">

					    <a href="view-order?id=<%= o.getId() %>"
					       title="View Order">
					
					        <i class="fas fa-eye"></i>
					
					    </a>
					
					    <a href="update-order-status?id=<%= o.getId() %>&status=Shipped"
					       title="Mark as Shipped">
					
					        <i class="fas fa-shipping-fast"
					           style="color:#3498db;"></i>
					
					    </a>
					
					    <a href="update-order-status?id=<%= o.getId() %>&status=Delivered"
					       title="Mark as Delivered">
					
					        <i class="fas fa-check-circle"
					           style="color:#2ecc71;"></i>
					
					    </a>
					
					    <a href="update-order-status?id=<%= o.getId() %>&status=Cancelled"
					       title="Cancel Order"
					       onclick="return confirm('Cancel this order?')">
					
					        <i class="fas fa-times-circle"
					           style="color:#e74c3c;"></i>
					
					    </a>
					
					</td>
				
				</tr>
				
				<%
				}
				}
				%>
				
				</tbody>
          </table>
        </div>
        <div class="pagination-controls">
          <span id="showingInfo">Showing 1-5 of 1,892 orders</span>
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

  <!-- Order Details Modal -->
  <div class="modal-overlay" id="orderModal">
    <div class="modal">
      <div class="modal-header">
        <h3 id="modalOrderTitle"><i class="fas fa-clipboard-list" style="color:#b8915c;"></i> Order Details</h3>
        <button class="close-btn" onclick="closeOrderModal()">&times;</button>
      </div>
      <div id="orderDetailsContent">
        <!-- Dynamic content will be inserted here -->
      </div>
    </div>
  </div>

  <script>
    // Order Data -20 orders for demo
    
    function filterOrders() {

    let search =
        document.getElementById("searchInput")
        .value
        .toLowerCase();

    let status =
        document.getElementById("statusFilter")
        .value
        .toLowerCase();

    let rows =
        document.querySelectorAll("tbody tr");

    rows.forEach(function(row){

        let orderId =
            row.cells[0].innerText.toLowerCase();

        let customer =
            row.cells[1].innerText.toLowerCase();

        let payment =
            row.cells[2].innerText.toLowerCase();

        let total =
            row.cells[3].innerText.toLowerCase();

        let orderStatus =
            row.cells[4].innerText.trim().toLowerCase();

        let searchMatch =
                orderId.includes(search)
             || customer.includes(search)
             || payment.includes(search)
             || total.includes(search);

        let statusMatch =
                status=="all"
             || orderStatus==status;

        if(searchMatch && statusMatch){

            row.style.display="";

        }
        else{

            row.style.display="none";

        }

    });

}
   
  </script>
</body>
</html>