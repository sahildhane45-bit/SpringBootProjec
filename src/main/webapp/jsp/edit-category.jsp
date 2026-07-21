<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"%>
<%@ page import="com.voguestreet.bean.Category" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Admin · Edit Category</title>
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

    .alert {
      padding: 16px 20px;
      border-radius: 12px;
      margin-bottom: 20px;
      display: flex;
      align-items: center;
      gap: 12px;
    }
    .alert-success {
      background: #d4edda;
      color: #155724;
      border: 1px solid #c3e6cb;
    }
    .alert-danger {
      background: #f8d7da;
      color: #721c24;
      border: 1px solid #f5c6cb;
    }
    .alert i { font-size: 1.2rem; }

    .form-container {
      background: #fff;
      border-radius: 20px;
      padding: 32px;
      border: 1px solid #f0ede8;
      max-width: 550px;
    }
    .form-container .form-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 24px;
      padding-bottom: 16px;
      border-bottom: 1px solid #f0ede8;
    }
    .form-container .form-header h3 {
      font-size: 1.2rem;
      font-weight: 600;
    }
    .form-container .form-header .back-link {
      color: #777;
      font-size: 0.9rem;
      transition: 0.2s;
    }
    .form-container .form-header .back-link:hover {
      color: #b8915c;
    }

    .form-group {
      margin-bottom: 20px;
    }
    .form-group label {
      display: block;
      font-weight: 600;
      font-size: 0.85rem;
      margin-bottom: 6px;
      color: #333;
    }
    .form-group label .required {
      color: #e74c3c;
      margin-left: 2px;
    }
    .form-group input,
    .form-group select {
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
    .form-group input:focus,
    .form-group select:focus {
      border-color: #b8915c;
      background: #fff;
      box-shadow: 0 0 0 3px rgba(184, 145, 92, 0.1);
    }
    .form-group .help-text {
      font-size: 0.75rem;
      color: #999;
      margin-top: 4px;
    }
    .form-group .category-id-display {
      background: #f2efea;
      padding: 12px 16px;
      border-radius: 12px;
      font-weight: 600;
      color: #555;
      display: inline-block;
    }

    .icon-preview {
      display: flex;
      align-items: center;
      gap: 16px;
      margin-top: 8px;
      padding: 12px 16px;
      background: #f7f5f2;
      border-radius: 12px;
    }
    .icon-preview .preview-box {
      width: 48px;
      height: 48px;
      background: #b8915c;
      border-radius: 12px;
      display: flex;
      align-items: center;
      justify-content: center;
      color: #fff;
      font-size: 1.5rem;
    }
    .icon-preview .preview-text {
      color: #555;
      font-size: 0.85rem;
    }
    .icon-preview .preview-text strong {
      color: #1c1c1c;
    }

    .form-actions {
      display: flex;
      gap: 12px;
      margin-top: 24px;
      padding-top: 20px;
      border-top: 1px solid #f0ede8;
    }
    .btn-primary {
      background: #b8915c;
      color: #fff;
      padding: 12px 32px;
      border: none;
      border-radius: 60px;
      font-weight: 600;
      font-size: 0.95rem;
      cursor: pointer;
      transition: 0.2s;
      display: inline-flex;
      align-items: center;
      gap: 8px;
      font-family: inherit;
    }
    .btn-primary:hover {
      background: #a07d4a;
    }
    .btn-secondary {
      background: #f2efea;
      color: #1c1c1c;
      padding: 12px 32px;
      border: none;
      border-radius: 60px;
      font-weight: 600;
      font-size: 0.95rem;
      cursor: pointer;
      transition: 0.2s;
      display: inline-flex;
      align-items: center;
      gap: 8px;
      font-family: inherit;
    }
    .btn-secondary:hover {
      background: #e0ddd8;
    }
    .btn-danger {
      background: #e74c3c;
      color: #fff;
      padding: 12px 32px;
      border: none;
      border-radius: 60px;
      font-weight: 600;
      font-size: 0.95rem;
      cursor: pointer;
      transition: 0.2s;
      display: inline-flex;
      align-items: center;
      gap: 8px;
      font-family: inherit;
    }
    .btn-danger:hover {
      background: #c0392b;
    }

    .footer { background: #0f0f0f; color: #b0b0b0; margin-top: 40px; padding: 32px 0 20px; border-radius: 16px; }
    .footer .container { max-width: 1380px; margin: 0 auto; padding: 0 24px; display: grid; grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); gap: 30px; }
    .footer h5 { color: #fff; font-weight: 600; margin-bottom: 12px; font-size: 0.95rem; }
    .footer a { display: block; margin: 4px 0; font-size: 0.8rem; transition: 0.2s; }
    .footer a:hover { color: #fff; }
    .footer-bottom { border-top: 1px solid #222; margin-top: 24px; padding-top: 16px; text-align: center; font-size: 0.7rem; color: #666; }

    @media (max-width: 768px) { .sidebar { width: 200px; } .main-content { margin-left: 200px; padding: 16px; } .form-container { padding: 20px; } }
    @media (max-width: 576px) { 
      .sidebar { width: 60px; } 
      .sidebar .logo { font-size: 0; padding: 0 12px 20px 12px; } 
      .sidebar .logo span { font-size: 1.2rem; } 
      .sidebar .nav-item span { display: none; } 
      .sidebar .nav-item { padding: 14px 18px; justify-content: center; } 
      .main-content { margin-left: 60px; padding: 12px; } 
      .form-actions { flex-direction: column; }
      .form-actions .btn-primary,
      .form-actions .btn-secondary,
      .form-actions .btn-danger { width: 100%; justify-content: center; }
    }
  </style>
</head>
<body>
  <div class="admin-wrapper">
    <!-- ===== SIDEBAR ===== -->
    <aside class="sidebar">
      <div class="logo">Vogue<span>Street</span></div>
      <nav>
        <a href="admin-dashboard" class="nav-item">
          <i class="fas fa-chart-pie"></i><span>Dashboard</span>
        </a>
        <a href="admin-users" class="nav-item">
          <i class="fas fa-users"></i><span>Users</span>
        </a>
        <a href="admin-sellers" class="nav-item">
          <i class="fas fa-store-alt"></i><span>Sellers</span>
        </a>
        <a href="admin-products" class="nav-item">
          <i class="fas fa-box"></i><span>Products</span>
        </a>
        <a href="admin-categories" class="nav-item active">
          <i class="fas fa-tags"></i><span>Categories</span>
        </a>
        <a href="admin-orders" class="nav-item">
          <i class="fas fa-clipboard-list"></i><span>Orders</span>
        </a>
        <a href="admin-analytics" class="nav-item">
          <i class="fas fa-chart-line"></i><span>Analytics</span>
        </a>
        <a href="admin-contacts" class="nav-item">
          <i class="fas fa-envelope"></i><span>Contacts</span>
        </a>
        <a href="index" class="nav-item" style="margin-top:20px; border-top:1px solid #333; padding-top:16px;">
          <i class="fas fa-sign-out-alt"></i><span>Logout</span>
        </a>
      </nav>
    </aside>

    <!-- ===== MAIN CONTENT ===== -->
    <main class="main-content">
      <!-- ===== TOP BAR ===== -->
      <div class="top-bar">
        <h2><i class="fas fa-edit" style="color:#b8915c;"></i> Edit Category</h2>
        <div class="admin-info">
          <span><i class="far fa-calendar-alt"></i> July 2026</span>
          <span>|</span>
          <span>Admin</span>
          <div class="avatar">A</div>
        </div>
      </div>

      <!-- ===== SUCCESS ALERT ===== -->
      <div class="alert alert-success" style="display: none;" id="successAlert">
        <i class="fas fa-check-circle"></i>
        <span id="successMessage">Category updated successfully!</span>
      </div>

      <!-- ===== ERROR ALERT ===== -->
      <div class="alert alert-danger" style="display: none;" id="errorAlert">
        <i class="fas fa-exclamation-circle"></i>
        <span id="errorMessage">Failed to update category. Please try again.</span>
      </div>

      <!-- ===== FORM ===== -->
      <div class="form-container">
        <div class="form-header">
          <h3><i class="fas fa-tag" style="color:#b8915c;"></i> Category Information</h3>
          <a href="admin-categories" class="back-link"><i class="fas fa-arrow-left"></i> Back to Categories</a>
        </div>
        
        <%
		Category category = (Category)request.getAttribute("category");
		%>

        <form action="update-category" method="post">
          <input type="hidden" name="id" value="<%=category.getId()%>">

          <div class="form-group">
            <label>Category ID</label>
            <div class="category-id-display">
    			#<%=category.getId()%>
			</div>
          </div>

          <div class="form-group">
            <label>Category Name <span class="required">*</span></label>
            <input type="text" name="name" value="<%=category.getName()%>" required>
          </div>

          <div class="form-group">
            <label>Category Icon (Font Awesome class) <span class="required">*</span></label>
            <input type="text" name="icon" value="<%=category.getIcon()%>" required>
            <div class="help-text">Enter Font Awesome icon class (e.g., fa-female, fa-male, fa-child, fa-shopping-bag)</div>
          </div>

          <!-- Icon Preview -->
          <div class="icon-preview">
            <div class="preview-box" id="iconPreviewBox">
              <i class="fas fa-female" id="iconPreview"></i>
            </div>
            <div class="preview-text">
              <strong>Icon Preview</strong><br />
              <span id="iconClassName">fa-female</span>
            </div>
          </div>

          <div class="form-group">
            <label>Status <span class="required">*</span></label>
           <select name="status">
              <option value="active"
				<%=category.getStatus().equalsIgnoreCase("active") ? "selected" : ""%>>
				Active
				</option>
				
				<option value="inactive"
				<%=category.getStatus().equalsIgnoreCase("inactive") ? "selected" : ""%>>
				Inactive
				</option>
            </select>
          </div>

          <div class="form-actions">
            <button type="submit" class="btn-primary">
				    <i class="fas fa-save"></i>
				    Update Category
				</button>
            <button type="reset" class="btn-secondary"><i class="fas fa-undo"></i> Reset</button>
            <a href="admin-categories" class="btn-danger">
				    <i class="fas fa-times"></i>
				    Cancel
				</a>
          </div>
        </form>
      </div>

      <!-- ===== FOOTER ===== -->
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
    // ===== ICON PREVIEW LIVE UPDATE =====
    document.addEventListener('DOMContentLoaded', function() {
      const iconInput = document.getElementById('categoryIcon');
      const previewIcon = document.getElementById('iconPreview');
      const classNameDisplay = document.getElementById('iconClassName');
      
      iconInput.addEventListener('input', function() {
        const iconClass = this.value.trim() || 'fa-tag';
        previewIcon.className = 'fas ' + iconClass;
        classNameDisplay.textContent = iconClass;
      });
    });

    // ===== FORM SUBMIT =====
    function updateCategory(event) {
      event.preventDefault();
      
      // Get form values
      const name = document.getElementById('categoryName').value.trim();
      const icon = document.getElementById('categoryIcon').value.trim();
      const status = document.getElementById('categoryStatus').value;
      const id = document.getElementById('categoryId').value;
      
      // Validate
      if (!name) {
        showAlert('Please enter a category name.', true);
        return;
      }
      
      if (!icon) {
        showAlert('Please enter a Font Awesome icon class.', true);
        return;
      }
      
      // Create category object
      const category = {
        id: parseInt(id),
        name: name,
        icon: icon,
        status: status
      };
      
      console.log('Category updated:', category);
      
      // Show success message
      showAlert('Category updated successfully!', false);
      
      // You can add actual API call here
      // Example: 
      // fetch('/admin-categories?action=update', {
      //   method: 'POST',
      //   headers: { 'Content-Type': 'application/json' },
      //   body: JSON.stringify(category)
      // }).then(response => response.json())
      //   .then(data => {
      //     if (data.success) {
      //       showAlert('Category updated successfully!', false);
      //     } else {
      //       showAlert(data.message || 'Failed to update category.', true);
      //     }
      //   });
    }

    // ===== SHOW ALERT =====
    function showAlert(message, isError = false) {
      const successAlert = document.getElementById('successAlert');
      const errorAlert = document.getElementById('errorAlert');
      const successMessage = document.getElementById('successMessage');
      const errorMessage = document.getElementById('errorMessage');
      
      if (isError) {
        errorMessage.textContent = message;
        errorAlert.style.display = 'flex';
        successAlert.style.display = 'none';
        
        setTimeout(() => {
          errorAlert.style.display = 'none';
        }, 5000);
      } else {
        successMessage.textContent = message;
        successAlert.style.display = 'flex';
        errorAlert.style.display = 'none';
        
        setTimeout(() => {
          successAlert.style.display = 'none';
        }, 5000);
      }
      
      window.scrollTo({ top: 0, behavior: 'smooth' });
    }

    // ===== PREVENT ENTER KEY FROM SUBMITTING =====
    document.addEventListener('DOMContentLoaded', function() {
      const form = document.getElementById('editCategoryForm');
      form.addEventListener('keydown', function(e) {
        if (e.key === 'Enter' && e.target.tagName !== 'TEXTAREA') {
          e.preventDefault();
        }
      });
    });
  </script>
</body>
</html>