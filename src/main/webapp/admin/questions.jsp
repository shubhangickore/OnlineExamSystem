<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.*,dao.*,java.util.*" %>
<%
  User user = (User) session.getAttribute("user");
  if (user == null || !user.getRole().equals("admin")) {
    response.sendRedirect("../index.jsp"); return;
  }
  int paperId = Integer.parseInt(request.getParameter("paperId"));
  Paper paper = new PaperDAO().getPaperById(paperId);
  List<Question> questions = new QuestionDAO().getQuestionsByPaper(paperId);
%>
<!DOCTYPE html><html><head><title>Questions</title>
<style>
  * { box-sizing:border-box; margin:0; padding:0; font-family:Arial,sans-serif; }
  body { background:#f0f2f5; }
  .navbar { background:#1a1a2e; color:white; padding:16px 32px;
            display:flex; justify-content:space-between; }
  .navbar a { color:#aaa; text-decoration:none; margin-left:16px; }
  .content { padding:32px; }
  h2 { color:#1a1a2e; margin-bottom:6px; }
  .sub { color:#888; margin-bottom:20px; font-size:14px; }
  .form-box { background:white; padding:24px; border-radius:12px;
              margin-bottom:28px; box-shadow:0 2px 12px rgba(0,0,0,0.08); }
  input, select { width:100%; padding:10px; margin:6px 0 12px;
                  border:1px solid #ddd; border-radius:6px; font-size:14px; }
  .btn { padding:10px 20px; border:none; border-radius:6px;
         color:white; cursor:pointer; font-size:14px; }
  .btn-green { background:#27ae60; }
  .btn-red { background:#e74c3c; }
  .grid { display:grid; grid-template-columns:1fr 1fr; gap:12px; }
  table { width:100%; border-collapse:collapse; background:white;
          border-radius:12px; overflow:hidden;
          box-shadow:0 2px 12px rgba(0,0,0,0.08); }
  th { background:#1a1a2e; color:white; padding:14px; text-align:left; }
  td { padding:12px 14px; border-bottom:1px solid #eee; font-size:14px; }
</style>
</head>
<body>
<div class="navbar">
  <b style="color:white">❓ Questions — <%= paper.getTitle() %></b>
  <div><a href="papers.jsp">Back to Papers</a><a href="../logout">Logout</a></div>
</div>
<div class="content">
  <h2>Questions for: <%= paper.getTitle() %></h2>
  <p class="sub">Timer: <%= paper.getDurationPerQuestion() %> seconds per question</p>

  <div class="form-box">
    <h3 style="margin-bottom:16px">Add Question</h3>
    <form action="../question" method="post">
      <input type="hidden" name="action" value="add"/>
      <input type="hidden" name="paperId" value="<%= paperId %>"/>
      <input type="text" name="questionText" placeholder="Question Text" required/>
      <div class="grid">
        <input type="text" name="optionA" placeholder="Option A" required/>
        <input type="text" name="optionB" placeholder="Option B" required/>
        <input type="text" name="optionC" placeholder="Option C" required/>
        <input type="text" name="optionD" placeholder="Option D" required/>
      </div>
      <select name="correctOption" required>
        <option value="">-- Correct Answer --</option>
        <option value="A">A</option>
        <option value="B">B</option>
        <option value="C">C</option>
        <option value="D">D</option>
      </select>
      <button class="btn btn-green" type="submit">+ Add Question</button>
    </form>
  </div>

  <table>
    <tr><th>#</th><th>Question</th><th>A</th><th>B</th><th>C</th><th>D</th><th>Ans</th><th>Action</th></tr>
    <% int i = 1; for (Question q : questions) { %>
    <tr>
      <td><%= i++ %></td>
      <td><%= q.getQuestionText() %></td>
      <td><%= q.getOptionA() %></td>
      <td><%= q.getOptionB() %></td>
      <td><%= q.getOptionC() %></td>
      <td><%= q.getOptionD() %></td>
      <td><b><%= q.getCorrectOption() %></b></td>
      <td>
        <form action="../question" method="post" style="display:inline">
          <input type="hidden" name="action" value="delete"/>
          <input type="hidden" name="id" value="<%= q.getId() %>"/>
          <input type="hidden" name="paperId" value="<%= paperId %>"/>
          <button class="btn btn-red" onclick="return confirm('Delete?')">Delete</button>
        </form>
      </td>
    </tr>
    <% } %>
  </table>
</div>
</body></html>