<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User" %>
<%
  User user = (User) session.getAttribute("user");
  if (user == null || !user.getRole().equals("admin")) {
    response.sendRedirect("../index.jsp"); return;
  }
  String success = request.getParameter("success");
%>
<!DOCTYPE html>
<html>
<head><title>Admin Dashboard</title>
<style>
  * { box-sizing: border-box; margin: 0; padding: 0; font-family: Arial, sans-serif; }
  body { background: #f0f2f5; }
  .navbar { background: #1a1a2e; color: white; padding: 16px 32px;
            display: flex; justify-content: space-between; align-items: center; }
  .navbar h1 { font-size: 20px; }
  .navbar a { color: #aaa; text-decoration: none; margin-left: 20px; font-size: 14px; }
  .navbar a:hover { color: white; }
  .content { padding: 32px; }
  h2 { color: #1a1a2e; margin-bottom: 24px; }
  .cards { display: grid; grid-template-columns: repeat(auto-fit, minmax(180px, 1fr)); gap: 20px; }
  .card { background: white; border-radius: 12px; padding: 28px 20px;
          text-align: center; text-decoration: none; color: #333;
          box-shadow: 0 2px 12px rgba(0,0,0,0.08); transition: transform 0.2s; }
  .card:hover { transform: translateY(-4px); }
  .card .icon { font-size: 36px; margin-bottom: 12px; }
  .card h3 { font-size: 15px; }
  .msg { background: #e0ffe0; color: #27ae60; padding: 10px 16px;
         border-radius: 8px; margin-bottom: 20px; }
</style>
</head>
<body>
<div class="navbar">
  <h1>📝 Online Exam System — Admin</h1>
  <div>
    <span style="color:#ccc">Welcome, <%= user.getUsername() %></span>
    <a href="../logout">Logout</a>
  </div>
</div>
<div class="content">
  <% if (success != null) { %><div class="msg"><%= success %></div><% } %>
  <h2>Admin Dashboard</h2>
  <div class="cards">
    <a href="papers.jsp" class="card"><div class="icon">📄</div><h3>Manage Papers</h3></a>
    <a href="students.jsp" class="card"><div class="icon">👨‍🎓</div><h3>Manage Students</h3></a>
    <a href="results.jsp" class="card"><div class="icon">📊</div><h3>View Results</h3></a>
    <a href="notices.jsp" class="card"><div class="icon">📢</div><h3>Notices</h3></a>
    <a href="changePassword.jsp" class="card"><div class="icon">🔑</div><h3>Change Password</h3></a>
  </div>
</div>
</body></html>