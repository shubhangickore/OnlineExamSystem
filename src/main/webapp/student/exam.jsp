<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.*,dao.*,java.util.*" %>
<%
  User user = (User) session.getAttribute("user");
  if (user == null || !user.getRole().equals("student")) {
    response.sendRedirect("../index.jsp"); return;
  }
  int paperId = Integer.parseInt(request.getParameter("paperId"));
  Paper paper = new PaperDAO().getPaperById(paperId);
  List<Question> questions = new QuestionDAO().getQuestionsByPaper(paperId);
  if (new ResultDAO().hasAttempted(user.getId(), paperId)) {
    response.sendRedirect("dashboard.jsp"); return;
  }
%>
<!DOCTYPE html><html><head><title>Exam: <%= paper.getTitle() %></title>
<style>
  * { box-sizing:border-box; margin:0; padding:0; font-family:Arial,sans-serif; }
  body { background:#1a1a2e; color:white; }
  .header { background:#16213e; padding:20px 32px;
            display:flex; justify-content:space-between; align-items:center; }
  .timer-box { background:#e74c3c; padding:10px 24px; border-radius:8px;
               font-size:22px; font-weight:bold; }
  .exam-area { padding:40px; max-width:700px; margin:0 auto; }
  .question-block { display:none; }
  .question-block.active { display:block; }
  .q-number { color:#aaa; font-size:14px; margin-bottom:8px; }
  .q-text { font-size:20px; margin-bottom:28px; line-height:1.5; }
  .options { display:grid; gap:12px; }
  .option { background:#16213e; border:2px solid #2d3561; border-radius:10px;
            padding:16px 20px; cursor:pointer; font-size:16px;
            transition:all 0.2s; display:flex; align-items:center; gap:14px; }
  .option:hover { border-color:#4a90d9; background:#1a2a5e; }
  .option input { width:18px; height:18px; cursor:pointer; }
  .option.selected { border-color:#27ae60; background:#1a3a2e; }
  .progress { background:#16213e; height:6px; border-radius:3px; margin-bottom:32px; }
  .progress-fill { background:#4a90d9; height:100%; border-radius:3px;
                   transition:width 0.3s; }
  .nav-btn { padding:12px 28px; border:none; border-radius:8px;
             font-size:16px; cursor:pointer; font-weight:bold; margin-top:28px; }
  .btn-next { background:#4a90d9; color:white; }
  .btn-submit { background:#27ae60; color:white; }
  .skipped { color:#f39c12; font-size:13px; margin-top:10px; }
</style>
</head>
<body>
<div class="header">
  <div>
    <h2>📝 <%= paper.getTitle() %></h2>
    <small style="color:#aaa"><%= questions.size() %> questions • <%= paper.getDurationPerQuestion() %>s each</small>
  </div>
  <div class="timer-box" id="timer">⏱ <%= paper.getDurationPerQuestion() %>s</div>
</div>

<div class="exam-area">
  <div class="progress"><div class="progress-fill" id="progress" style="width:0%"></div></div>

  <form action="../exam" method="post" id="examForm">
    <input type="hidden" name="paperId" value="<%= paperId %>"/>
    <% int idx = 0; for (Question q : questions) { %>
    <div class="question-block <%= idx == 0 ? "active" : "" %>" id="qblock_<%= idx %>">
      <p class="q-number">Question <%= idx+1 %> of <%= questions.size() %></p>
      <p class="q-text"><%= q.getQuestionText() %></p>
      <div class="options">
        <% String[] opts = {q.getOptionA(), q.getOptionB(), q.getOptionC(), q.getOptionD()};
           String[] vals = {"A","B","C","D"};
           for (int o = 0; o < 4; o++) { %>
        <label class="option" id="opt_<%= idx %>_<%= vals[o] %>">
          <input type="radio" name="q_<%= q.getId() %>" value="<%= vals[o] %>"
                 onchange="selectOption(<%= idx %>, '<%= vals[o] %>')"/>
          <b><%= vals[o] %>.</b> <%= opts[o] %>
        </label>
        <% } %>
      </div>
      <% if (idx < questions.size()-1) { %>
        <button type="button" class="nav-btn btn-next" onclick="nextQuestion(<%= idx %>)">Next →</button>
      <% } else { %>
        <button type="submit" class="nav-btn btn-submit"
                onclick="return confirm('Submit exam? You cannot change answers after this.')">
          Submit Exam ✓
        </button>
      <% } %>
      <p class="skipped" id="skip_<%= idx %>"></p>
    </div>
    <% idx++; } %>
  </form>
</div>

<script>
  var total = <%= questions.size() %>;
  var duration = <%= paper.getDurationPerQuestion() %>;
  var current = 0;
  var timeLeft = duration;
  var timerInterval;

  function updateProgress() {
    document.getElementById('progress').style.width = ((current / total) * 100) + '%';
  }

  function startTimer() {
    clearInterval(timerInterval);
    timeLeft = duration;
    document.getElementById('timer').textContent = '⏱ ' + timeLeft + 's';
    timerInterval = setInterval(function() {
      timeLeft--;
      document.getElementById('timer').textContent = '⏱ ' + timeLeft + 's';
      if (timeLeft <= 5) document.getElementById('timer').style.background = '#c0392b';
      else document.getElementById('timer').style.background = '#e74c3c';
      if (timeLeft <= 0) {
        clearInterval(timerInterval);
        autoAdvance();
      }
    }, 1000);
  }

  function autoAdvance() {
    if (current < total - 1) {
      document.getElementById('skip_' + current).textContent = '⚠ Time up — moved to next question';
      nextQuestion(current);
    } else {
      document.getElementById('examForm').submit();
    }
  }

  function nextQuestion(idx) {
    document.getElementById('qblock_' + idx).classList.remove('active');
    current = idx + 1;
    document.getElementById('qblock_' + current).classList.add('active');
    updateProgress();
    startTimer();
  }

  function selectOption(idx, val) {
    var opts = document.querySelectorAll('[id^="opt_' + idx + '_"]');
    opts.forEach(function(o) { o.classList.remove('selected'); });
    document.getElementById('opt_' + idx + '_' + val).classList.add('selected');
  }

  // Start timer on load
  startTimer();
  updateProgress();
</script>
</body></html>