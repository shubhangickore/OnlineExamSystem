package controller;
import dao.*;
import model.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;
import java.util.*;

@WebServlet("/exam")
public class ExamServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        int paperId = Integer.parseInt(req.getParameter("paperId"));

        List<Question> questions = new QuestionDAO().getQuestionsByPaper(paperId);
        int score = 0;
        for (Question q : questions) {
            String given = req.getParameter("q_" + q.getId());
            if (given != null && given.equalsIgnoreCase(q.getCorrectOption()))
                score++;
        }
        new ResultDAO().saveResult(user.getId(), paperId, score, questions.size());
        session.setAttribute("lastScore", score);
        session.setAttribute("lastTotal", questions.size());
        res.sendRedirect("student/result.jsp");
    }
}