<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.*,dao.*,java.util.*" %>
<%
  User user = (User) session.getAttribute("user");
  if (user == null || !user.getRole().equals("student")) {
    response.sendRedirect("../index.jsp"); return;
  }
  List<Paper> papers = new PaperDAO().getAllPapers();
  List<Notice> notices = new NoticeDAO().getAllNotices();
  ResultDAO resultDAO = new ResultDAO();
%>
<!DOCTYPE html><html><head><title>Student Dashboard</title>
<style>
  * { box-sizing:border-box; margin:0; padding:0; font-family:Arial,sans-serif; }
  body { background:#f0f2f5; }
  .navbar { background:#1a1a2e; color:white; padding:16px 32px;
            display:flex; justify-content:space-between; align-items:center; }
  .navbar a { color:#aaa; text-decoration:none; margin-left:20px; }
  .content { padding:32px; display:grid;
             grid-template-columns:2fr 1fr; gap:24px; }
  h2 { color:#1a1a2e; margin-bottom:16px; }
  .section { margin-bottom:28px; }
  .paper-card { background:white; border-radius:10px; padding:20px;
                margin-bottom:14px; box-shadow:0 2px 10px rgba(0,0,0,0.07);
                display:flex; justify-content:space-between; align-items:center; }
  .paper-card h4 { color:#1a1a2e; margin-bottom:4px; }
  .paper-card p { color:#888; font-size:13px; }
  .btn { padding:10px 20px; border:none; border-radius:6px;
         color:white; cursor:pointer; font-size:14px; text-decoration:none; }
  .btn-blue { background:#3498db; }
  .btn-gray { background:#aaa; cursor:not-allowed; }
  .notice-card { background:#fffde7; border-left:4px solid #f1c40f;
                 border-radius:8px; padding:14px; margin-bottom:12px; }
  .notice-card h4 { color:#1a1a2e; margin-bottom:4px; }
  .notice-card p { color:#555; font-size:13px; }
  .notice-card small { color:#aaa; font-size:12px; }
  .sidebar h2 { color:#1a1a2e; margin-bottom:16px; }
</style>
</head>
<body>
<div class="navbar">
  <h1>📝 Online Exam System</h1>
  <div>
    <span style="color:#ccc">👤 <%= user.getUsername() %></span>
    <a href="myResults.jsp">My Results</a>
    <a href="changePassword.jsp">Change Password</a>
    <a href="../logout">Logout</a>
  </div>
</div>
<div class="content">
  <div>
    <h2>Available Exams</h2>
    <% for (Paper p : papers) {
       boolean attempted = resultDAO.hasAttempted(user.getId(), p.getId()); %>
    <div class="paper-card">
      <div>
        <h4><%= p.getTitle() %></h4>
        <p><%= p.getDescription() %> &nbsp;|&nbsp; ⏱ <%= p.getDurationPerQuestion() %>s per question</p>
      </div>
      <% if (attempted) { %>
        <span class="btn btn-gray">Attempted ✓</span>
      <% } else { %>
        <a href="exam.jsp?paperId=<%= p.getId() %>" class="btn btn-blue">Start Exam</a>
      <% } %>
    </div>
    <% } %>
  </div>

  <div class="sidebar">
    <h2>📢 Notices</h2>
    <% for (Notice n : notices) { %>
    <div class="notice-card">
      <h4><%= n.getTitle() %></h4>
      <p><%= n.getMessage() %></p>
      <small><%= n.getPostedAt() %></small>
    </div>
    <% } %>
    <% if (notices.isEmpty()) { %>
      <p style="color:#aaa;font-size:14px">No notices posted yet.</p>
    <% } %>
  </div>
</div>
</body></html>