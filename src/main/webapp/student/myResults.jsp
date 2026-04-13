<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.*,dao.*,java.util.*" %>
<%
  User user = (User) session.getAttribute("user");
  if (user == null || !user.getRole().equals("student")) {
    response.sendRedirect("../index.jsp"); return;
  }
  List<Result> results = new ResultDAO().getResultsByStudent(user.getId());
%>
<!DOCTYPE html><html><head><title>My Results</title>
<style>
  * { box-sizing:border-box; margin:0; padding:0; font-family:Arial,sans-serif; }
  body { background:#f0f2f5; }
  .navbar { background:#1a1a2e; color:white; padding:16px 32px;
            display:flex; justify-content:space-between; }
  .navbar a { color:#aaa; text-decoration:none; margin-left:16px; }
  .content { padding:32px; }
  h2 { color:#1a1a2e; margin-bottom:20px; }
  table { width:100%; border-collapse:collapse; background:white;
          border-radius:12px; overflow:hidden;
          box-shadow:0 2px 12px rgba(0,0,0,0.08); }
  th { background:#1a1a2e; color:white; padding:14px; }
  td { padding:12px 14px; border-bottom:1px solid #eee; text-align:center; }
  .pass { color:#27ae60; font-weight:bold; }
  .fail { color:#e74c3c; font-weight:bold; }
</style>
</head>
<body>
<div class="navbar">
  <b style="color:white">📊 My Results</b>
  <div><a href="dashboard.jsp">Dashboard</a><a href="../logout">Logout</a></div>
</div>
<div class="content">
  <h2>My Exam History</h2>
  <table>
    <tr><th>Paper</th><th>Score</th><th>Total</th><th>%</th><th>Status</th><th>Date</th></tr>
    <% for (Result r : results) {
       int pct = r.getTotal() > 0 ? r.getScore() * 100 / r.getTotal() : 0; %>
    <tr>
      <td><%= r.getPaperTitle() %></td>
      <td><%= r.getScore() %></td>
      <td><%= r.getTotal() %></td>
      <td><%= pct %>%</td>
      <td class="<%= pct>=50?"pass":"fail" %>"><%= pct>=50?"PASS":"FAIL" %></td>
      <td><%= r.getAttemptedAt() %></td>
    </tr>
    <% } %>
  </table>
</div>
</body></html>