<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <title>Online Exam System</title>
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; font-family: Arial, sans-serif; }
    body { background: #1a1a2e; display: flex; justify-content: center;
           align-items: center; min-height: 100vh; }
    .container { background: white; border-radius: 12px; padding: 40px;
                 width: 420px; box-shadow: 0 20px 60px rgba(0,0,0,0.3); }
    h2 { text-align: center; color: #1a1a2e; margin-bottom: 8px; }
    .subtitle { text-align: center; color: #888; margin-bottom: 24px; font-size: 14px; }
    .tabs { display: flex; margin-bottom: 24px; border-bottom: 2px solid #eee; }
    .tab { flex: 1; padding: 10px; text-align: center; cursor: pointer;
           color: #888; font-weight: bold; }
    .tab.active { color: #4a90d9; border-bottom: 3px solid #4a90d9; margin-bottom: -2px; }
    .form-section { display: none; }
    .form-section.active { display: block; }
    input { width: 100%; padding: 12px; margin: 8px 0 16px;
            border: 1px solid #ddd; border-radius: 8px; font-size: 14px; }
    input:focus { outline: none; border-color: #4a90d9; }
    button { width: 100%; padding: 12px; background: #4a90d9;
             color: white; border: none; border-radius: 8px;
             font-size: 16px; cursor: pointer; font-weight: bold; }
    button:hover { background: #357abd; }
    .msg { padding: 10px; border-radius: 6px; margin-bottom: 16px;
           text-align: center; font-size: 14px; }
    .error { background: #ffe0e0; color: #c0392b; }
    .success { background: #e0ffe0; color: #27ae60; }
    label { font-size: 13px; color: #555; font-weight: bold; }
  </style>
</head>
<body>
<div class="container">
  <h2>📝 Online Exam System</h2>
  <p class="subtitle">Welcome! Please login or create an account</p>

  <% String error = request.getParameter("error");
     String success = request.getParameter("success"); %>
  <% if (error != null) { %><div class="msg error"><%= error %></div><% } %>
  <% if (success != null) { %><div class="msg success"><%= success %></div><% } %>

  <div class="tabs">
    <div class="tab active" onclick="showTab('login')">Login</div>
    <div class="tab" onclick="showTab('register')">Register</div>
  </div>

  <!-- LOGIN -->
  <div class="form-section active" id="loginSection">
    <form action="login" method="post">
      <label>Username</label>
      <input type="text" name="username" required placeholder="Enter username" />
      <label>Password</label>
      <input type="password" name="password" required placeholder="Enter password" />
      <button type="submit">Login</button>
    </form>
  </div>

  <!-- REGISTER (Students only) -->
  <div class="form-section" id="registerSection">
    <form action="register" method="post">
      <label>Username</label>
      <input type="text" name="username" required placeholder="Choose a username" />
      <label>Password</label>
      <input type="password" name="password" required placeholder="Choose a password" />
      <button type="submit" style="background:#27ae60">Create Account</button>
    </form>
    <p style="text-align:center;margin-top:12px;font-size:12px;color:#888">
      Student accounts only. Admin accounts are pre-configured.
    </p>
  </div>
</div>
<script>
  function showTab(tab) {
    document.querySelectorAll('.tab').forEach(t => t.classList.remove('active'));
    document.querySelectorAll('.form-section').forEach(s => s.classList.remove('active'));
    document.getElementById(tab + 'Section').classList.add('active');
    event.target.classList.add('active');
  }
</script>
</body>
</html>