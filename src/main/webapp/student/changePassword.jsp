<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User" %>
<%
  User user = (User) session.getAttribute("user");

  // 🔴 Updated: role check for student
  if (user == null || !"student".equals(user.getRole())) {
    response.sendRedirect("../index.jsp"); 
    return;
  }

  String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html>
<head>
<title>Change Password</title>

<style>
  * { box-sizing:border-box; margin:0; padding:0; font-family:Arial,sans-serif; }
  body { background:#f0f2f5; display:flex; justify-content:center;
         align-items:center; min-height:100vh; }
  .box { background:white; padding:36px; border-radius:12px;
         width:380px; box-shadow:0 4px 20px rgba(0,0,0,0.1); }
  h2 { margin-bottom:20px; color:#1a1a2e; }
  input { width:100%; padding:11px; margin:6px 0 16px;
          border:1px solid #ddd; border-radius:6px; font-size:14px; }
  button { width:100%; padding:12px; background:#4a90d9;
           color:white; border:none; border-radius:6px;
           font-size:15px; cursor:pointer; }
  .error { background:#ffe0e0; color:#c0392b; padding:10px;
           border-radius:6px; margin-bottom:16px; font-size:14px; }
  a { display:block; text-align:center; margin-top:14px;
      color:#4a90d9; font-size:14px; text-decoration:none; }
</style>

</head>
<body>

<div class="box">
  <h2>🔑 Change Password</h2>

  <% if (error != null) { %>
    <div class="error"><%= error %></div>
  <% } %>

  <form action="../changePassword" method="post">
    <label>Current Password</label>
    <input type="password" name="oldPassword" required/>

    <label>New Password</label>
    <input type="password" name="newPassword" required/>

    <button type="submit">Update Password</button>
  </form>

  <!-- ✅ Back to student dashboard -->
  <a href="dashboard.jsp">← Back to Dashboard</a>
</div>

</body>
</html>