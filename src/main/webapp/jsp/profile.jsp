<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.voguestreet.bean.Register" %>


<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>VogueStreet · Profile</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" />
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,400;14..32,500;14..32,600;14..32,700&display=swap" rel="stylesheet" />
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: 'Inter', sans-serif; background: #f7f5f2; color: #1c1c1c; line-height: 1.5; }
    a { text-decoration: none; color: inherit; }
    .container { max-width: 1200px; margin: 0 auto; padding: 0 24px; }
    .top-bar { background: #0f0f0f; color: #b0b0b0; font-size: 0.75rem; padding: 6px 0; }
    .top-bar .container { display: flex; justify-content: space-between; flex-wrap: wrap; gap: 6px 20px; }
    .top-bar a { color: #b0b0b0; transition: 0.2s; margin: 0 4px; }
    .top-bar a:hover { color: #fff; }
    .main-header { background: #ffffff; box-shadow: 0 1px 8px rgba(0,0,0,0.03); padding: 16px 0; border-bottom: 1px solid #eee; }
    .main-header .container { display: flex; align-items: center; justify-content: space-between; flex-wrap: wrap; gap: 16px; }
    .logo { font-size: 1.9rem; font-weight: 700; letter-spacing: -0.5px; }
    .logo span { color: #b8915c; }
    .search-box { display: flex; flex: 1 1 300px; max-width: 520px; background: #f2efea; border-radius: 60px; padding: 4px 4px 4px 20px; align-items: center; }
    .search-box input { border: none; background: transparent; padding: 11px 0; width: 100%; outline: none; font-size: 0.9rem; }
    .search-box button { background: #1c1c1c; border: none; color: #fff; padding: 10px 26px; border-radius: 60px; cursor: pointer; font-weight: 600; font-size: 0.85rem; transition: 0.2s; }
    .search-box button:hover { background: #b8915c; }
    .nav-icons { display: flex; align-items: center; gap: 22px; font-size: 1.2rem; }
    .nav-icons a { position: relative; color: #1c1c1c; }
    .nav-icons a:hover { color: #b8915c; }
    .nav-icons .cart-badge { position: absolute; top: -10px; right: -12px; background: #b8915c; color: #fff; font-size: 0.6rem; font-weight: 700; padding: 2px 7px; border-radius: 30px; }
    .category-bar { background: #fff; border-bottom: 1px solid #f0ede8; padding: 8px 0; }
    .category-bar ul { display: flex; flex-wrap: wrap; gap: 28px; font-weight: 500; font-size: 0.85rem; }
    .category-bar ul li a { color: #2c2c2c; padding: 6px 0; border-bottom: 2px solid transparent; transition: 0.2s; }
    .category-bar ul li a:hover { border-bottom-color: #b8915c; color: #000; }
    .page-header { margin: 30px 0 20px; }
    .page-header h1 { font-size: 2.2rem; font-weight: 700; }
    .profile-grid { display: grid; grid-template-columns: 1fr 2fr; gap: 40px; margin: 30px 0; }
    .profile-sidebar { background: #fff; border-radius: 28px; padding: 32px 24px; border: 1px solid #f0ede8; text-align: center; }
    .profile-sidebar .avatar { font-size: 4rem; color: #b8915c; margin-bottom: 8px; }
    .profile-sidebar h3 { font-weight: 600; }
    .profile-sidebar p { color: #777; font-size: 0.9rem; }
    .profile-sidebar .menu { margin-top: 20px; text-align: left; }
    .profile-sidebar .menu a { display: block; padding: 10px 0; border-bottom: 1px solid #f0ede8; color: #555; transition: 0.2s; }
    .profile-sidebar .menu a:hover { color: #b8915c; }
    .profile-content { background: #fff; border-radius: 28px; padding: 32px; border: 1px solid #f0ede8; }
    .profile-content .form-group { margin-bottom: 16px; }
    .profile-content .form-group label { display: block; font-weight: 500; font-size: 0.85rem; margin-bottom: 4px; color: #333; }
    .profile-content .form-group input { width: 100%; padding: 12px 16px; border: 1px solid #e0ddd8; border-radius: 12px; font-size: 0.95rem; background: #faf8f6; outline: none; }
    .profile-content .form-group input:focus { border-color: #b8915c; }
    .btn-save { background: #1c1c1c; color: #fff; padding: 12px 32px; border: none; border-radius: 60px; font-weight: 600; cursor: pointer; transition: 0.2s; }
    .btn-save:hover { background: #b8915c; }
    .footer { background: #0f0f0f; color: #b0b0b0; margin-top: 70px; padding: 48px 0 24px; }
    .footer .container { display: grid; grid-template-columns: repeat(auto-fit, minmax(160px, 1fr)); gap: 36px; }
    .footer h5 { color: #fff; font-weight: 600; margin-bottom: 14px; font-size: 1rem; }
    .footer a { display: block; margin: 6px 0; font-size: 0.85rem; transition: 0.2s; }
    .footer a:hover { color: #fff; }
    .footer-bottom { border-top: 1px solid #222; margin-top: 34px; padding-top: 20px; text-align: center; font-size: 0.75rem; color: #666; }
    @media (max-width: 768px) { .profile-grid { grid-template-columns: 1fr; } .search-box { flex: 1 1 100%; } }
  </style>
</head>
<body>
<%@ include file="header.jsp"%>

<%
Register user1 = (Register)session.getAttribute("user");

if(user1 == null){
    response.sendRedirect("login");
    return;
}
%>
  <main class="container">
    <div class="page-header"><h1>My Profile</h1></div>
    <div class="profile-grid">
      <div class="profile-sidebar">
        <div class="avatar"><i class="fas fa-user-circle"></i></div>
        <h3><%= user1.getFullName() %></h3>
		<p><%= user1.getEmail() %></p>
        <div class="menu">
          <a href="profile"><i class="fas fa-user"></i> My Profile</a>
          <a href="my-orders"><i class="fas fa-box"></i> My Orders</a>
          <a href="wishlist"><i class="fas fa-heart"></i> Wishlist</a>
          		<%
				if(user != null){
				%>
				
				<a href="logout">Logout</a>
				
				<%
				}
				%>
        </div>
      </div>
      <div class="profile-content">
        <h3 style="margin-bottom:20px;">Personal Information</h3>
        <form action="updateprofile" method="post">

    <input type="hidden" name="id" value="<%= user1.getId() %>">

    <div class="form-group">
        <label>Full Name</label>
        <input type="text" name="fullName"
               value="<%= user1.getFullName() %>">
    </div>

    <div class="form-group">
        <label>Email</label>
        <input type="email" name="email"
               value="<%= user1.getEmail() %>">
    </div>

    <div class="form-group">
        <label>Phone Number</label>
        <input type="tel" name="mobile"
               value="<%= user1.getMobile() %>">
    </div>

    <div class="form-group">
        <label>Address</label>
        <input type="text" name="address"
               value="<%= user1.getAddress() %>">
    </div>

    <button type="submit" class="btn-save">
        Save Changes
    </button>

</form>
      </div>
    </div>
  </main>
  <%@ include file="footer.jsp" %>
</body>
</html>