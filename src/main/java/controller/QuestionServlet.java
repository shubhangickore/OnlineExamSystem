package controller;
import dao.QuestionDAO;
import model.Question;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;

@WebServlet("/question")
public class QuestionServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        QuestionDAO dao = new QuestionDAO();
        int paperId = Integer.parseInt(req.getParameter("paperId"));

        if ("add".equals(action)) {
            Question q = new Question(0, paperId,
                req.getParameter("questionText"),
                req.getParameter("optionA"), req.getParameter("optionB"),
                req.getParameter("optionC"), req.getParameter("optionD"),
                req.getParameter("correctOption").toUpperCase());
            dao.addQuestion(q);
        } else if ("delete".equals(action)) {
            dao.deleteQuestion(Integer.parseInt(req.getParameter("id")));
        } else if ("update".equals(action)) {
            Question q = new Question(Integer.parseInt(req.getParameter("id")),
                paperId, req.getParameter("questionText"),
                req.getParameter("optionA"), req.getParameter("optionB"),
                req.getParameter("optionC"), req.getParameter("optionD"),
                req.getParameter("correctOption").toUpperCase());
            dao.updateQuestion(q);
        }
        res.sendRedirect("admin/questions.jsp?paperId=" + paperId);
    }
}