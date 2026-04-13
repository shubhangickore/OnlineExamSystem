<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.*,dao.*,java.util.*" %>
<%
  User user = (User) session.getAttribute("user");
  if (user == null || !user.getRole().equals("admin")) {
    response.sendRedirect("../index.jsp"); return;
  }
  List<Notice> notices = new NoticeDAO().getAllNotices();
%>
<!DOCTYPE html><html><head><title>Notices</title>
<style>
  * { box-sizing:border-box; margin:0; padding:0; font-family:Arial,sans-serif; }
  body { background:#f0f2f5; }
  .navbar { background:#1a1a2e; color:white; padding:16px 32px;
            display:flex; justify-content:space-between; }
  .navbar a { color:#aaa; text-decoration:none; margin-left:16px; }
  .content { padding:32px; }
  h2 { color:#1a1a2e; margin-bottom:20px; }
  .form-box { background:white; padding:24px; border-radius:12px;
              margin-bottom:28px; box-shadow:0 2px 12px rgba(0,0,0,0.08); }
  input, textarea { width:100%; padding:10px; margin:6px 0 14px;
                    border:1px solid #ddd; border-radius:6px; font-size:14px; }
  .btn { padding:10px 20px; border:none; border-radius:6px;
         color:white; cursor:pointer; }
  .btn-green { background:#27ae60; }
  .btn-red { background:#e74c3c; }
  .notice-card { background:white; border-radius:10px; padding:20px;
                 margin-bottom:16px; box-shadow:0 2px 8px rgba(0,0,0,0.07);
                 display:flex; justify-content:space-between; align-items:flex-start; }
  .notice-card h4 { color:#1a1a2e; margin-bottom:6px; }
  .notice-card p { color:#555; font-size:14px; }
  .notice-card small { color:#aaa; font-size:12px; }
</style>
</head>
<body>
<div class="navbar">
  <b style="color:white">📢 Notices</b>
  <div><a href="dashboard.jsp">Dashboard</a><a href="../logout">Logout</a></div>
</div>
<div class="content">
  <h2>Manage Notices</h2>
  <div class="form-box">
    <h3 style="margin-bottom:16px">Post New Notice</h3>
    <form action="../notice" method="post">
      <input type="hidden" name="action" value="add"/>
      <input type="text" name="title" placeholder="Notice Title" required/>
      <textarea name="message" rows="3" placeholder="Notice message..." required></textarea>
      <button class="btn btn-green" type="submit">Post Notice</button>
    </form>
  </div>
  <% for (Notice n : notices) { %>
  <div class="notice-card">
    <div>
      <h4><%= n.getTitle() %></h4>
      <p><%= n.getMessage() %></p>
      <small><%= n.getPostedAt() %></small>
    </div>
    <form action="../notice" method="post">
      <input type="hidden" name="action" value="delete"/>
      <input type="hidden" name="id" value="<%= n.getId() %>"/>
      <button class="btn btn-red" onclick="return confirm('Delete notice?')">Delete</button>
    </form>
  </div>
  <% } %>
</div>
</body></html>