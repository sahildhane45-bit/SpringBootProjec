<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
String error = (String)request.getAttribute("error");

if(error != null){
%>

<div class="alert alert-danger">
    <%= error %>
</div>

<%
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>VogueStreet · Verify OTP</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" />
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,400;14..32,500;14..32,600;14..32,700&display=swap" rel="stylesheet" />
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { 
      font-family: 'Inter', sans-serif; 
      background: #f7f5f2; 
      color: #1c1c1c; 
      line-height: 1.5; 
      min-height: 100vh;
      display: flex;
      flex-direction: column;
    }
    a { text-decoration: none; color: inherit; }

    .container { max-width: 480px; margin: 60px auto; padding: 0 24px; }
    
    .top-bar { background: #0f0f0f; color: #b0b0b0; font-size: 0.75rem; padding: 6px 0; }
    .top-bar .container-wide { max-width: 1380px; margin: 0 auto; padding: 0 24px; display: flex; justify-content: space-between; flex-wrap: wrap; gap: 6px 20px; }
    .top-bar a { color: #b0b0b0; transition: 0.2s; margin: 0 4px; }
    .top-bar a:hover { color: #fff; }

    .main-header { background: #ffffff; box-shadow: 0 1px 8px rgba(0,0,0,0.03); padding: 16px 0; border-bottom: 1px solid #eee; }
    .main-header .container-wide { max-width: 1380px; margin: 0 auto; padding: 0 24px; display: flex; align-items: center; justify-content: space-between; flex-wrap: wrap; gap: 16px; }
    .logo { font-size: 1.9rem; font-weight: 700; letter-spacing: -0.5px; }
    .logo span { color: #b8915c; }

    .verify-card {
      background: #fff;
      border-radius: 32px;
      padding: 48px 40px;
      box-shadow: 0 8px 40px rgba(0,0,0,0.06);
      border: 1px solid #f0ede8;
      text-align: center;
    }
    .verify-card .icon {
      font-size: 3.5rem;
      color: #b8915c;
      margin-bottom: 16px;
      display: block;
    }
    .verify-card h1 {
      font-size: 1.8rem;
      font-weight: 700;
      margin-bottom: 8px;
    }
    .verify-card .subtitle {
      color: #777;
      margin-bottom: 32px;
      font-size: 0.95rem;
    }
    .verify-card .subtitle strong {
      color: #1c1c1c;
    }

    .otp-input-container {
      display: flex;
      gap: 12px;
      justify-content: center;
      margin-bottom: 28px;
    }
    .otp-input-container input {
      width: 52px;
      height: 60px;
      text-align: center;
      font-size: 1.5rem;
      font-weight: 600;
      border: 2px solid #e0ddd8;
      border-radius: 12px;
      background: #faf8f6;
      outline: none;
      transition: 0.2s;
      font-family: inherit;
    }
    .otp-input-container input:focus {
      border-color: #b8915c;
      background: #fff;
      box-shadow: 0 0 0 3px rgba(184, 145, 92, 0.1);
    }
    .otp-input-container input:not(:placeholder-shown) {
      border-color: #b8915c;
    }

    .btn-primary {
      width: 100%;
      background: #1c1c1c;
      color: #fff;
      padding: 14px;
      border: none;
      border-radius: 60px;
      font-weight: 600;
      font-size: 1rem;
      cursor: pointer;
      transition: 0.2s;
      font-family: inherit;
    }
    .btn-primary:hover {
      background: #b8915c;
    }
    .btn-primary:disabled {
      opacity: 0.6;
      cursor: not-allowed;
    }

    .resend-section {
      margin-top: 20px;
      font-size: 0.9rem;
      color: #777;
    }
    .resend-section .timer {
      font-weight: 600;
      color: #1c1c1c;
    }
    .resend-section .resend-link {
      color: #b8915c;
      font-weight: 600;
      cursor: pointer;
      transition: 0.2s;
    }
    .resend-section .resend-link:hover {
      color: #a07d4a;
      text-decoration: underline;
    }
    .resend-section .resend-link.disabled {
      color: #999;
      cursor: not-allowed;
      pointer-events: none;
    }

    .back-link {
      display: inline-block;
      margin-top: 20px;
      color: #777;
      font-size: 0.9rem;
      transition: 0.2s;
    }
    .back-link:hover {
      color: #1c1c1c;
    }

    .alert {
      padding: 12px 16px;
      border-radius: 12px;
      margin-bottom: 20px;
      display: flex;
      align-items: center;
      gap: 10px;
      font-size: 0.9rem;
      text-align: left;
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
    .alert i { font-size: 1.1rem; }

    .footer { 
      background: #0f0f0f; 
      color: #b0b0b0; 
      margin-top: auto; 
      padding: 32px 0 20px; 
      border-radius: 16px 16px 0 0; 
    }
    .footer .container { max-width: 1380px; margin: 0 auto; padding: 0 24px; display: grid; grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); gap: 30px; }
    .footer h5 { color: #fff; font-weight: 600; margin-bottom: 12px; font-size: 0.95rem; }
    .footer a { display: block; margin: 4px 0; font-size: 0.8rem; transition: 0.2s; }
    .footer a:hover { color: #fff; }
    .footer-bottom { border-top: 1px solid #222; margin-top: 24px; padding-top: 16px; text-align: center; font-size: 0.7rem; color: #666; }

    @media (max-width: 480px) {
      .container { padding: 0 16px; margin: 30px auto; }
      .verify-card { padding: 32px 24px; }
      .otp-input-container { gap: 8px; }
      .otp-input-container input { width: 44px; height: 52px; font-size: 1.2rem; }
    }
  </style>
</head>
<body>
  <!-- ===== TOP BAR ===== -->
  <div class="top-bar">
    <div class="container-wide">
      <div><i class="fas fa-truck"></i> Free shipping over ₹750</div>
      <div><a href="login.html"><i class="far fa-user"></i> Sign in</a> <a href="register.html">Register</a></div>
    </div>
  </div>

  <!-- ===== HEADER ===== -->
  <header class="main-header">
    <div class="container-wide">
      <div class="logo">Vogue<span>Street</span></div>
      <div style="font-size:0.85rem; color:#777;">
        <i class="fas fa-lock"></i> Secure Verification
      </div>
    </div>
  </header>

  <!-- ===== MAIN CONTENT ===== -->
  <main class="container">
    <div class="verify-card">
      <span class="icon"><i class="fas fa-shield-alt"></i></span>
      <h1>Verify OTP</h1>
      <p class="subtitle">
        We've sent a 6-digit verification code to<br />
        <strong>joh****@example.com</strong>
      </p>

      <!-- Alert Messages -->
      <div class="alert alert-danger" style="display: none;" id="errorAlert">
        <i class="fas fa-exclamation-circle"></i>
        <span id="errorMessage">Invalid OTP. Please try again.</span>
      </div>

      <div class="alert alert-success" style="display: none;" id="successAlert">
        <i class="fas fa-check-circle"></i>
        <span id="successMessage">OTP verified successfully!</span>
      </div>

      <!-- OTP Input -->
      <form action="verify-otp" method="post">

    <div class="otp-input-container">

        <input type="text" maxlength="1" name="d1" required>
        <input type="text" maxlength="1" name="d2" required>
        <input type="text" maxlength="1" name="d3" required>
        <input type="text" maxlength="1" name="d4" required>
        <input type="text" maxlength="1" name="d5" required>
        <input type="text" maxlength="1" name="d6" required>

	    </div>
	
	    <button type="submit" class="btn-primary">
	        Verify OTP
	    </button>

	</form>
      <!-- Resend Section -->
      <div class="resend-section">
        <p>Didn't receive the code?</p>
        <div style="margin-top: 6px;">
          <span class="timer" id="timerDisplay">30s</span>
          <span>|</span>
          <span class="resend-link disabled" id="resendLink" onclick="resendOTP()">Resend OTP</span>
        </div>
      </div>

      <a href="login.html" class="back-link"><i class="fas fa-arrow-left"></i> Back to Login</a>
    </div>
  </main>

  <!-- ===== FOOTER ===== -->
  <footer class="footer">
    <div class="container">
      <div><h5>VogueStreet</h5><a href="about.html">About us</a><a href="contact.html">Contact</a></div>
      <div><h5>Customer care</h5><a href="my-orders.html">My orders</a><a href="wishlist.html">Wishlist</a><a href="faq.html">FAQ</a></div>
      <div><h5>Policies</h5><a href="privacy-policy.html">Privacy</a><a href="terms.html">Terms</a></div>
      <div><h5>Connect</h5><a href="#"><i class="fab fa-instagram"></i> Instagram</a><a href="#"><i class="fab fa-youtube"></i> YouTube</a></div>
    </div>
    <div class="footer-bottom">&copy; 2026 VogueStreet — all prices in ₹</div>
  </footer>

  <script>
    // ===== OTP INPUT NAVIGATION =====
    	function resendOTP(){

    window.location.href="resend-otp";

    const inputs = document.querySelectorAll(".otp-input");

    inputs.forEach((input,index)=>{

        input.addEventListener("input",function(){

            if(this.value.length==1 && index<inputs.length-1){

                inputs[index+1].focus();

            }

        });

        input.addEventListener("keydown",function(e){

            if(e.key==="Backspace" && this.value=="" && index>0){

                inputs[index-1].focus();

            }

        });

    });
}
   
  </script>
</body>
</html>