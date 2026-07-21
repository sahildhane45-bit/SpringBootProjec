<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
String error = (String) request.getAttribute("error");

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
  <title>VogueStreet · Reset Password</title>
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

    .reset-card {
      background: #fff;
      border-radius: 32px;
      padding: 48px 40px;
      box-shadow: 0 8px 40px rgba(0,0,0,0.06);
      border: 1px solid #f0ede8;
    }
    .reset-card .icon {
      font-size: 3rem;
      color: #b8915c;
      margin-bottom: 16px;
      display: block;
      text-align: center;
    }
    .reset-card h1 {
      font-size: 1.8rem;
      font-weight: 700;
      text-align: center;
      margin-bottom: 8px;
    }
    .reset-card .subtitle {
      color: #777;
      text-align: center;
      margin-bottom: 32px;
      font-size: 0.95rem;
    }
    .reset-card .subtitle strong {
      color: #1c1c1c;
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
    .form-group .password-wrapper {
      position: relative;
    }
    .form-group input {
      width: 100%;
      padding: 14px 18px;
      padding-right: 48px;
      border: 1px solid #e0ddd8;
      border-radius: 16px;
      font-size: 1rem;
      background: #faf8f6;
      outline: none;
      transition: 0.2s;
      font-family: inherit;
    }
    .form-group input:focus {
      border-color: #b8915c;
      background: #fff;
      box-shadow: 0 0 0 3px rgba(184, 145, 92, 0.1);
    }
    .form-group input.error {
      border-color: #e74c3c;
      background: #fef0ef;
    }
    .form-group input.success {
      border-color: #2ecc71;
      background: #f0faf5;
    }
    .form-group .toggle-password {
      position: absolute;
      right: 16px;
      top: 50%;
      transform: translateY(-50%);
      color: #999;
      cursor: pointer;
      transition: 0.2s;
      background: none;
      border: none;
      font-size: 1.1rem;
      padding: 4px;
    }
    .form-group .toggle-password:hover {
      color: #1c1c1c;
    }
    .form-group .password-strength {
      margin-top: 8px;
      height: 4px;
      background: #f2efea;
      border-radius: 4px;
      overflow: hidden;
      display: flex;
      gap: 4px;
    }
    .form-group .password-strength .bar {
      height: 100%;
      width: 25%;
      border-radius: 4px;
      transition: 0.3s;
      background: #e0ddd8;
    }
    .form-group .password-strength .bar.active.weak { background: #e74c3c; }
    .form-group .password-strength .bar.active.medium { background: #f39c12; }
    .form-group .password-strength .bar.active.strong { background: #2ecc71; }
    .form-group .password-strength-text {
      font-size: 0.7rem;
      color: #999;
      margin-top: 4px;
      text-align: right;
    }
    .form-group .help-text {
      font-size: 0.75rem;
      color: #999;
      margin-top: 4px;
    }
    .form-group .error-text {
      font-size: 0.75rem;
      color: #e74c3c;
      margin-top: 4px;
      display: none;
    }
    .form-group .error-text.show {
      display: block;
    }

    .password-requirements {
      background: #f7f5f2;
      border-radius: 12px;
      padding: 16px;
      margin-bottom: 20px;
    }
    .password-requirements .req {
      display: flex;
      align-items: center;
      gap: 10px;
      padding: 4px 0;
      font-size: 0.85rem;
      color: #999;
      transition: 0.2s;
    }
    .password-requirements .req.met {
      color: #2ecc71;
    }
    .password-requirements .req i {
      width: 18px;
      font-size: 0.8rem;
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
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
    }
    .btn-primary:hover {
      background: #b8915c;
    }
    .btn-primary:disabled {
      opacity: 0.6;
      cursor: not-allowed;
    }

    .back-link {
      display: inline-block;
      margin-top: 20px;
      color: #777;
      font-size: 0.9rem;
      transition: 0.2s;
      text-align: center;
      width: 100%;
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
      .reset-card { padding: 32px 24px; }
    }
  </style>
</head>
<body>
  <!-- ===== TOP BAR ===== -->
  <div class="top-bar">
    <div class="container-wide">
      <div><i class="fas fa-truck"></i> Free shipping over ₹750</div>
      <div><a href="login"><i class="far fa-user"></i> Sign in</a> <a href="register">Register</a></div>
    </div>
  </div>

  <!-- ===== HEADER ===== -->
  <header class="main-header">
    <div class="container-wide">
      <div class="logo">Vogue<span>Street</span></div>
      <div style="font-size:0.85rem; color:#777;">
        <i class="fas fa-lock"></i> Reset Password
      </div>
    </div>
  </header>

  <!-- ===== MAIN CONTENT ===== -->
  <main class="container">
    <div class="reset-card">
      <span class="icon"><i class="fas fa-key"></i></span>
      <h1>Create New Password</h1>
      <p class="subtitle">
        Enter a new password for <strong><%= session.getAttribute("resetEmail") %></strong>
      </p>

      <!-- Alert Messages -->
      <div class="alert alert-danger" style="display: none;" id="errorAlert">
        <i class="fas fa-exclamation-circle"></i>
        <span id="errorMessage">Passwords do not match. Please try again.</span>
      </div>

      <div class="alert alert-success" style="display: none;" id="successAlert">
        <i class="fas fa-check-circle"></i>
        <span id="successMessage">Password reset successfully!</span>
      </div>

      <!-- Reset Password Form -->
     <form action="update-password" method="post">
        <!-- New Password -->
        <div class="form-group">
          <label>New Password <span class="required">*</span></label>
          <div class="password-wrapper">
            <input type="password" id="newPassword" name="password" placeholder="Enter new password" required>
            <button type="button" class="toggle-password" onclick="togglePassword('newPassword', this)">
              <i class="fas fa-eye"></i>
            </button>
          </div>
          <div class="password-strength" id="strengthBar">
            <div class="bar" id="bar1"></div>
            <div class="bar" id="bar2"></div>
            <div class="bar" id="bar3"></div>
            <div class="bar" id="bar4"></div>
          </div>
          <div class="password-strength-text" id="strengthText">Enter a strong password</div>
          <div class="error-text" id="newPasswordError">Password must be at least 8 characters.</div>
        </div>

        <!-- Password Requirements -->
        <div class="password-requirements">
          <div class="req" id="reqLength"><i class="far fa-circle"></i> At least 8 characters</div>
          <div class="req" id="reqUppercase"><i class="far fa-circle"></i> One uppercase letter</div>
          <div class="req" id="reqLowercase"><i class="far fa-circle"></i> One lowercase letter</div>
          <div class="req" id="reqNumber"><i class="far fa-circle"></i> One number</div>
          <div class="req" id="reqSpecial"><i class="far fa-circle"></i> One special character</div>
        </div>

        <!-- Confirm Password -->
        <div class="form-group">
          <label>Confirm Password <span class="required">*</span></label>
          <div class="password-wrapper">
            <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Confirm new password" required>
            <button type="button" class="toggle-password" onclick="togglePassword('confirmPassword', this)">
              <i class="fas fa-eye"></i>
            </button>
          </div>
          <div class="error-text" id="confirmPasswordError">Passwords do not match.</div>
        </div>

        <button type="submit" class="btn-primary" id="resetBtn">
          <i class="fas fa-check"></i> Reset Password
        </button>
      </form>

      <a href="login" class="back-link"><i class="fas fa-arrow-left"></i> Back to Login</a>
    </div>
  </main>

  <!-- ===== FOOTER ===== -->
  <footer class="footer">
    <div class="container">
      <div><h5>VogueStreet</h5><a href="about">About us</a><a href="contact">Contact</a></div>
      <div><h5>Customer care</h5><a href="my-orders">My orders</a><a href="wishlist">Wishlist</a><a href="faq">FAQ</a></div>
      <div><h5>Policies</h5><a href="privacy-policy">Privacy</a><a href="terms">Terms</a></div>
      <div><h5>Connect</h5><a href="#"><i class="fab fa-instagram"></i> Instagram</a><a href="#"><i class="fab fa-youtube"></i> YouTube</a></div>
    </div>
    <div class="footer-bottom">&copy; 2026 VogueStreet — all prices in ₹</div>
  </footer>

  <script>
    // ===== TOGGLE PASSWORD VISIBILITY =====
    function togglePassword(inputId, button) {
      const input = document.getElementById(inputId);
      const icon = button.querySelector('i');
      
      if (input.type === 'password') {
        input.type = 'text';
        icon.className = 'fas fa-eye-slash';
      } else {
        input.type = 'password';
        icon.className = 'fas fa-eye';
      }
    }

    // ===== PASSWORD STRENGTH =====
    function validatePassword(password) {
      const reqLength = document.getElementById('reqLength');
      const reqUppercase = document.getElementById('reqUppercase');
      const reqLowercase = document.getElementById('reqLowercase');
      const reqNumber = document.getElementById('reqNumber');
      const reqSpecial = document.getElementById('reqSpecial');
      const errorEl = document.getElementById('newPasswordError');
      const input = document.getElementById('newPassword');

      // Check requirements
      const hasLength = password.length >= 8;
      const hasUppercase = /[A-Z]/.test(password);
      const hasLowercase = /[a-z]/.test(password);
      const hasNumber = /[0-9]/.test(password);
      const hasSpecial = /[!@#$%^&*(),.?":{}|<>]/.test(password);

      // Update requirement indicators
      updateRequirement(reqLength, hasLength);
      updateRequirement(reqUppercase, hasUppercase);
      updateRequirement(reqLowercase, hasLowercase);
      updateRequirement(reqNumber, hasNumber);
      updateRequirement(reqSpecial, hasSpecial);

      // Update strength bar
      const strength = getPasswordStrength(password);
      updateStrengthBar(strength);

      // Show/hide error
      if (password.length > 0 && !hasLength) {
        errorEl.classList.add('show');
        input.classList.add('error');
        input.classList.remove('success');
      } else if (password.length > 0) {
        errorEl.classList.remove('show');
        input.classList.remove('error');
        input.classList.add('success');
      } else {
        errorEl.classList.remove('show');
        input.classList.remove('error');
        input.classList.remove('success');
      }

      // Validate confirm password
      validateConfirmPassword();
    }

    function updateRequirement(el, met) {
      if (met) {
        el.classList.add('met');
        el.querySelector('i').className = 'fas fa-check-circle';
      } else {
        el.classList.remove('met');
        el.querySelector('i').className = 'far fa-circle';
      }
    }

    function getPasswordStrength(password) {
      let score = 0;
      if (password.length >= 8) score++;
      if (/[A-Z]/.test(password)) score++;
      if (/[a-z]/.test(password)) score++;
      if (/[0-9]/.test(password)) score++;
      if (/[!@#$%^&*(),.?":{}|<>]/.test(password)) score++;
      
      if (score <= 2) return 'weak';
      if (score <= 3) return 'medium';
      return 'strong';
    }

    function updateStrengthBar(strength) {
      const bars = [
        document.getElementById('bar1'),
        document.getElementById('bar2'),
        document.getElementById('bar3'),
        document.getElementById('bar4')
      ];
      const text = document.getElementById('strengthText');
      
      // Reset all bars
      bars.forEach(bar => {
        bar.className = 'bar';
      });
      
      if (strength === 'weak') {
        bars.forEach((bar, i) => {
          if (i < 2) bar.className = 'bar active weak';
        });
        text.textContent = 'Weak password';
        text.style.color = '#e74c3c';
      } else if (strength === 'medium') {
        bars.forEach((bar, i) => {
          if (i < 3) bar.className = 'bar active medium';
        });
        text.textContent = 'Medium password';
        text.style.color = '#f39c12';
      } else if (strength === 'strong') {
        bars.forEach(bar => {
          bar.className = 'bar active strong';
        });
        text.textContent = 'Strong password!';
        text.style.color = '#2ecc71';
      } else {
        text.textContent = 'Enter a strong password';
        text.style.color = '#999';
      }
    }

    // ===== CONFIRM PASSWORD VALIDATION =====
    function validateConfirmPassword() {
      const password = document.getElementById('newPassword').value;
      const confirm = document.getElementById('confirmPassword').value;
      const errorEl = document.getElementById('confirmPasswordError');
      const input = document.getElementById('confirmPassword');

      if (confirm.length > 0) {
        if (password === confirm) {
          errorEl.classList.remove('show');
          input.classList.remove('error');
          input.classList.add('success');
        } else {
          errorEl.classList.add('show');
          input.classList.add('error');
          input.classList.remove('success');
        }
      } else {
        errorEl.classList.remove('show');
        input.classList.remove('error');
        input.classList.remove('success');
      }
    }

    // ===== RESET PASSWORD =====
    function resetPassword(event) {
      event.preventDefault();
      
      const password = document.getElementById('newPassword').value;
      const confirm = document.getElementById('confirmPassword').value;
      
      // Validate
      if (password.length < 8) {
        showAlert('Password must be at least 8 characters.', true);
        return;
      }
      
      if (password !== confirm) {
        showAlert('Passwords do not match. Please try again.', true);
        return;
      }
      
      // Check strength
      const strength = getPasswordStrength(password);
      if (strength === 'weak') {
        showAlert('Please choose a stronger password.', true);
        return;
      }
      
      // Simulate API call
      const btn = document.getElementById('resetBtn');
      btn.disabled = true;
      btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Resetting...';
      
      setTimeout(() => {
        showAlert('Password reset successfully! Redirecting to login...', false);
        
        setTimeout(() => {
          window.location.href = 'login';
        }, 2000);
      }, 1500);
      
      // Actual API call example:
      // const data = { email: 'john@example.com', password: password };
      // fetch('/reset-password', {
      //   method: 'POST',
      //   headers: { 'Content-Type': 'application/json' },
      //   body: JSON.stringify(data)
      // }).then(response => response.json())
      //   .then(data => {
      //     if (data.success) {
      //       showAlert('Password reset successfully!', false);
      //       setTimeout(() => window.location.href = 'login', 2000);
      //     } else {
      //       showAlert(data.message || 'Failed to reset password.', true);
      //       btn.disabled = false;
      //       btn.innerHTML = '<i class="fas fa-check"></i> Reset Password';
      //     }
      //   });
    }

    // ===== SHOW ALERT =====
    function showAlert(message, isError = false) {
      const successAlert = document.getElementById('successAlert');
      const errorAlert = document.getElementById('errorAlert');
      const successMessage = document.getElementById('successMessage');
      const errorMessage = document.getElementById('errorMessage');
      const btn = document.getElementById('resetBtn');
      
      if (isError) {
        errorMessage.textContent = message;
        errorAlert.style.display = 'flex';
        successAlert.style.display = 'none';
        btn.disabled = false;
        btn.innerHTML = '<i class="fas fa-check"></i> Reset Password';
        
        setTimeout(() => {
          errorAlert.style.display = 'none';
        }, 4000);
      } else {
        successMessage.textContent = message;
        successAlert.style.display = 'flex';
        errorAlert.style.display = 'none';
        
        setTimeout(() => {
          successAlert.style.display = 'none';
        }, 4000);
      }
    }

    // ===== REAL-TIME CONFIRM VALIDATION =====
    document.getElementById('confirmPassword').addEventListener('input', validateConfirmPassword);
  </script>
</body>
</html>