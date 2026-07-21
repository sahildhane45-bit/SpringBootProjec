<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"%>

<%@ page import="java.util.List"%>
<%@ page import="com.voguestreet.bean.Contact"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Admin · Contacts</title>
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
      min-width: 300px;
    }
    .table-container .header-actions input:focus { border-color: #b8915c; }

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
    .status-badge.resolved { background: #d4edda; color: #155724; }
    .status-badge.pending { background: #fff3cd; color: #856404; }
    .status-badge.urgent { background: #f8d7da; color: #721c24; }
    .actions a { margin: 0 6px; color: #777; transition: 0.2s; }
    .actions a:hover { color: #b8915c; }
    .message-preview {
      max-width: 200px;
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
      color: #777;
      font-size: 0.85rem;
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
    }
  </style>
</head>
<body>
  <div class="admin-wrapper">
    	  <%@ include file="sidebar.jsp" %>

    <main class="main-content">
      <div class="top-bar">
        <h2><i class="fas fa-envelope" style="color:#b8915c;"></i> Contact Us Management</h2>
        <div class="admin-info">
          <span><i class="far fa-calendar-alt"></i> June 2026</span>
          <span>|</span>
          <span>Admin</span>
          <div class="avatar">A</div>
        </div>
      </div>

      <div class="table-container">
        <div class="header-actions">
          <input type="text" id="searchInput" placeholder="Search by name, email or subject..." onkeyup="searchContacts()" />
          <div style="display:flex; gap:8px;">
            <span style="padding:8px 16px; background:#f2efea; border-radius:60px; font-size:0.8rem; color:#555;">
              <i class="fas fa-clock"></i> <span id="pendingCount">8</span> pending
            </span>
          </div>
        </div>
        <div style="overflow-x:auto;">
          <table>
            <thead>
              <tr>
                <th>From</th>
                <th>Subject</th>
                <th>Message</th>
                <th>Date</th>
                <th>Status</th>
                <th>Actions</th>
              </tr>
            </thead>
            <tbody>

				<%
				List<Contact> contactList =
				(List<Contact>)request.getAttribute("contactList");
				
				if(contactList != null){
				
				    for(Contact c : contactList){
				%>
				
				<tr>
				
				    <td>
				        <strong><%= c.getFullName() %></strong><br>
				        <span style="font-size:12px;color:gray;">
				            <%= c.getEmail() %>
				        </span>
				    </td>
				
				    <td>
				        <%= c.getSubject() %>
				    </td>
				
				    <td>
				        <div class="message-preview">
				            <%= c.getMessage() %>
				        </div>
				    </td>
				
				    <td>-</td>
				
				    <td>

						<%
						if("Resolved".equals(c.getStatus())){
						%>
						
						    <span class="status-badge resolved">
						        Resolved
						    </span>
						
						<%
						}else{
						%>
						
						    <span class="status-badge pending">
						        Pending
						    </span>
						
						<%
						}
						%>
						
						</td>
				
				    <td class="actions">

					    <a href="reply-contact?id=<%= c.getId() %>">
					
					        <i class="fas fa-reply"></i>
					
					    </a>
					
					    <a href="resolve-contact?id=<%= c.getId() %>"
					       onclick="return confirm('Mark this message as resolved?')">
					
					        <i class="fas fa-check-circle"
					           style="color:green"></i>
					
					    </a>
					
					    <a href="delete-contact?id=<%= c.getId() %>"
					       onclick="return confirm('Delete this message?')">
					
					        <i class="fas fa-trash"
					           style="color:red"></i>
					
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
          <span id="showingInfo">Showing 1-5 of 24 inquiries</span>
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

  <script>
    // Contact Data
    const contacts = [
      { id: 1, name: "John Doe", email: "john@example.com", subject: "Order #VS-0042 Inquiry", message: "I haven't received my order yet. Can you please check the status?", date: "15 Jun 2026", time: "2 hours ago", status: "Urgent" },
      { id: 2, name: "Jane Smith", email: "jane@example.com", subject: "Return Request", message: "I would like to return the leather sneakers I ordered. The size doesn't fit.", date: "14 Jun 2026", time: "1 day ago", status: "Pending" },
      { id: 3, name: "Raj Kumar", email: "raj@example.com", subject: "Product Inquiry", message: "Do you have the wool blazer available in size XL? Looking for urgent delivery.", date: "13 Jun 2026", time: "2 days ago", status: "Resolved" },
      { id: 4, name: "Priya Sharma", email: "priya@example.com", subject: "Payment Issue", message: "My payment was deducted but order not confirmed. Transaction ID: TXN-123456", date: "12 Jun 2026", time: "3 days ago", status: "Urgent" },
      { id: 5, name: "Mike Johnson", email: "mike@example.com", subject: "General Feedback", message: "Loved the products! The quality is amazing. Will definitely order again.", date: "11 Jun 2026", time: "4 days ago", status: "Resolved" },
      { id: 6, name: "Sarah Williams", email: "sarah@example.com", subject: "Shipping Delay", message: "My order is delayed by 5 days. Can you please provide an update?", date: "10 Jun 2026", time: "5 days ago", status: "Pending" },
      { id: 7, name: "David Chen", email: "david@example.com", subject: "Size Exchange", message: "I received the wrong size. Need to exchange the product as soon as possible.", date: "09 Jun 2026", time: "6 days ago", status: "Pending" },
      { id: 8, name: "Emily Brown", email: "emily@example.com", subject: "Discount Inquiry", message: "Do you offer any discount codes for first-time buyers? Planning to place a large order.", date: "08 Jun 2026", time: "7 days ago", status: "Resolved" },
      { id: 9, name: "Robert Wilson", email: "robert@example.com", subject: "Order Cancellation", message: "I need to cancel my order #VS-0029. Please process the refund.", date: "07 Jun 2026", time: "8 days ago", status: "Urgent" },
      { id: 10, name: "Lisa Park", email: "lisa@example.com", subject: "Product Recommendation", message: "Can you recommend a good winter jacket for women? Looking for something warm.", date: "06 Jun 2026", time: "9 days ago", status: "Resolved" },
      { id: 11, name: "Tom Harris", email: "tom@example.com", subject: "International Shipping", message: "Do you ship internationally? I'm located in Singapore.", date: "05 Jun 2026", time: "10 days ago", status: "Pending" },
      { id: 12, name: "Amy Lee", email: "amy@example.com", subject: "Gift Card Inquiry", message: "Can I purchase a gift card for my friend's birthday? How does it work?", date: "04 Jun 2026", time: "11 days ago", status: "Resolved" }
    ];

    let currentPage = 1;
    const itemsPerPage = 5;
    let filteredContacts = [...contacts];

    function renderContacts(contactsToRender) {
      const tbody = document.getElementById('contactsTableBody');
      const startIndex = (currentPage - 1) * itemsPerPage;
      const endIndex = Math.min(startIndex + itemsPerPage, contactsToRender.length);
      const pageItems = contactsToRender.slice(startIndex, endIndex);

      if (pageItems.length === 0) {
        tbody.innerHTML = `
          <tr>
            <td colspan="6" style="text-align:center; padding:40px; color:#999;">
              <i class="fas fa-inbox" style="font-size:2rem; display:block; margin-bottom:8px;"></i>
              No contacts found
            </td>
          </tr>
        `;
      } else {
        tbody.innerHTML = pageItems.map(c => `
          <tr>
            <td><strong>${c.name}</strong><br /><span style="font-size:0.8rem; color:#777;">${c.email}</span></td>
            <td>${c.subject}</td>
            <td><div class="message-preview">${c.message}</div></td>
            <td>${c.date}<br /><span style="font-size:0.7rem; color:#999;">${c.time}</span></td>
            <td><span class="status-badge ${c.status.toLowerCase()}">${c.status}</span></td>
            <td class="actions">
              <a href="#" onclick="replyContact(${c.id})"><i class="fas fa-reply"></i></a>
              <a href="#" onclick="resolveContact(${c.id})"><i class="fas fa-check-circle" style="color:#2ecc71;"></i></a>
              <a href="#" onclick="deleteContact(${c.id})"><i class="fas fa-trash"></i></a>
            </td>
          </tr>
        `).join('');
      }

      // Update showing info
      const total = contactsToRender.length;
      const start = total === 0 ? 0 : startIndex + 1;
      const end = Math.min(endIndex, total);
      document.getElementById('showingInfo').textContent = total === 0 ? 'Showing 0 of 0 inquiries' : `Showing ${start}-${end} of ${total} inquiries`;

      // Update pending count
      const pendingCount = contacts.filter(c => c.status === 'Pending' || c.status === 'Urgent').length;
      document.getElementById('pendingCount').textContent = pendingCount;

      // Update pagination buttons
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
      // Previous button
      html += `<button onclick="changePage(${currentPage - 1})" ${currentPage === 1 ? 'disabled' : ''}><i class="fas fa-chevron-left"></i></button>`;

      // Page numbers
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

      // Next button
      html += `<button onclick="changePage(${currentPage + 1})" ${currentPage === totalPages ? 'disabled' : ''}><i class="fas fa-chevron-right"></i></button>`;

      container.innerHTML = html;
    }

    function changePage(page) {
      const totalPages = Math.ceil(filteredContacts.length / itemsPerPage);
      if (page < 1 || page > totalPages) return;
      currentPage = page;
      renderContacts(filteredContacts);
    }

    function searchContacts() {
      const query = document.getElementById('searchInput').value.toLowerCase().trim();
      
      if (query === '') {
        filteredContacts = [...contacts];
      } else {
        filteredContacts = contacts.filter(c => 
          c.name.toLowerCase().includes(query) || 
          c.email.toLowerCase().includes(query) || 
          c.subject.toLowerCase().includes(query) ||
          c.message.toLowerCase().includes(query)
        );
      }
      
      currentPage = 1;
      renderContacts(filteredContacts);
    }

    function replyContact(id) {
      alert(`Replying to contact #${id}`);
    }

    function resolveContact(id) {
      const contact = contacts.find(c => c.id === id);
      if (contact) {
        contact.status = 'Resolved';
        renderContacts(filteredContacts);
        alert(`Contact #${id} marked as resolved`);
      }
    }

    function deleteContact(id) {
      if (confirm(`Are you sure you want to delete contact #${id}?`)) {
        const index = contacts.findIndex(c => c.id === id);
        if (index !== -1) {
          contacts.splice(index, 1);
          filteredContacts = [...contacts];
          currentPage = 1;
          renderContacts(filteredContacts);
          alert(`Contact #${id} deleted successfully`);
        }
      }
    }

    // Initialize
    renderContacts(contacts);
  </script>
</body>
</html>