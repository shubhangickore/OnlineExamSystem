<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.*,dao.*,java.util.*" %>
<%
  User user = (User) session.getAttribute("user");
  if (user == null || !user.getRole().equals("admin")) {
    response.sendRedirect("../index.jsp"); return;
  }
  List<Paper> papers = new PaperDAO().getAllPapers();
%>
<!DOCTYPE html><html><head><title>Manage Papers</title>
<style>
  * { box-sizing: border-box; margin:0; padding:0; font-family:Arial,sans-serif; }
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
         color:white; cursor:pointer; font-size:14px; }
  .btn-green { background:#27ae60; }
  .btn-red { background:#e74c3c; }
  .btn-blue { background:#3498db; }
  table { width:100%; border-collapse:collapse; background:white;
          border-radius:12px; overflow:hidden;
          box-shadow:0 2px 12px rgba(0,0,0,0.08); }
  th { background:#1a1a2e; color:white; padding:14px; text-align:left; }
  td { padding:12px 14px; border-bottom:1px solid #eee; }
  tr:hover { background:#f9f9f9; }
</style>
</head>
<body>
<div class="navbar">
  <b style="color:white">📄 Manage Papers</b>
  <div><a href="dashboard.jsp">Dashboard</a><a href="../logout">Logout</a></div>
</div>
<div class="content">
  <h2>Exam Papers</h2>

  <!-- Add Paper -->
  <div class="form-box">
    <h3 style="margin-bottom:16px">Add New Paper</h3>
    <form action="../paper" method="post">
      <input type="hidden" name="action" value="add"/>
      <input type="text" name="title" placeholder="Paper Title" required/>
      <input type="text" name="description" placeholder="Description"/>
      <input type="number" name="duration" placeholder="Seconds per question (e.g. 30)" value="30" required/>
      <button class="btn btn-green" type="submit">+ Add Paper</button>
    </form>
  </div>

  <!-- Papers Table -->
  <table>
    <tr><th>Title</th><th>Description</th><th>Sec/Question</th><th>Actions</th></tr>
    <% for (Paper p : papers) { %>
    <tr>
      <td><%= p.getTitle() %></td>
      <td><%= p.getDescription() %></td>
      <td><%= p.getDurationPerQuestion() %>s</td>
      <td>
        <a href="questions.jsp?paperId=<%= p.getId() %>">
          <button class="btn btn-blue">Questions</button>
        </a>
        <form action="../paper" method="post" style="display:inline">
          <input type="hidden" name="action" value="delete"/>
          <input type="hidden" name="id" value="<%= p.getId() %>"/>
          <button class="btn btn-red" onclick="return confirm('Delete this paper?')">Delete</button>
        </form>
      </td>
    </tr>
    <% } %>
  </table>
</div>
</body></html>