<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User" %>
<%
  User user = (User) session.getAttribute("user");
  Integer score = (Integer) session.getAttribute("lastScore");
  Integer total = (Integer) session.getAttribute("lastTotal");
  if (user == null || score == null) { response.sendRedirect("dashboard.jsp"); return; }
  int pct = (total > 0) ? (score * 100 / total) : 0;
  session.removeAttribute("lastScore");
  session.removeAttribute("lastTotal");
%>
<!DOCTYPE html><html><head><title>Result</title>
<style>
  * { box-sizing:border-box; margin:0; padding:0; font-family:Arial,sans-serif; }
  body { background:#1a1a2e; display:flex; justify-content:center;
         align-items:center; min-height:100vh; }
  .box { background:white; border-radius:16px; padding:48px; text-align:center;
         width:400px; box-shadow:0 20px 60px rgba(0,0,0,0.3); }
  .icon { font-size:64px; margin-bottom:16px; }
  h2 { color:#1a1a2e; margin-bottom:8px; }
  .score { font-size:56px; font-weight:bold; margin:20px 0;
           color:<%= pct >= 50 ? "#27ae60" : "#e74c3c" %>; }
  .label { color:#888; font-size:16px; margin-bottom:8px; }
  .pct { font-size:22px; color:<%= pct >= 50 ? "#27ae60" : "#e74c3c" %>;
         font-weight:bold; margin-bottom:28px; }
  .result-text { font-size:20px; font-weight:bold; padding:12px 24px;
                 border-radius:8px; margin-bottom:28px;
                 background:<%= pct >= 50 ? "#e0ffe0" : "#ffe0e0" %>;
                 color:<%= pct >= 50 ? "#27ae60" : "#e74c3c" %>; }
  a { display:inline-block; padding:14px 32px; background:#4a90d9;
      color:white; border-radius:8px; text-decoration:none;
      font-size:16px; font-weight:bold; }
</style>
</head>
<body>
<div class="box">
  <div class="icon"><%= pct >= 50 ? "🎉" : "😔" %></div>
  <h2>Exam Completed!</h2>
  <div class="score"><%= score %>/<%= total %></div>
  <p class="label">Your Score</p>
  <p class="pct"><%= pct %>%</p>
  <div class="result-text"><%= pct >= 50 ? "✅ PASSED" : "❌ FAILED" %></div>
  <a href="dashboard.jsp">Back to Dashboard</a>
</div>
</body></html>