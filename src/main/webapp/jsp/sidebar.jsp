<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>


    <aside class="sidebar">
      <div class="logo">Vogue<span>Street</span></div>
      <nav>
        <a href="admin-dashboard" class="nav-item active">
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
        <a href="admin-categories" class="nav-item">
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
        <a href="logout" class="nav-item" style="margin-top:20px; border-top:1px solid #333; padding-top:16px;">
          <i class="fas fa-sign-out-alt"></i><span>Logout</span>
        </a>
      </nav>
    </aside>
    
<script>
window.addEventListener("pageshow", function (event) {

    if (event.persisted ||
        (performance.getEntriesByType("navigation")[0]?.type === "back_forward")) {

        window.location.href = "login";
    }

});
</script>