package controller;
import dao.PaperDAO;
import model.Paper;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;

@WebServlet("/paper")
public class PaperServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        PaperDAO dao = new PaperDAO();

        if ("add".equals(action)) {
            Paper p = new Paper(0, req.getParameter("title"),
                req.getParameter("description"),
                Integer.parseInt(req.getParameter("duration")));
            dao.addPaper(p);
        } else if ("delete".equals(action)) {
            dao.deletePaper(Integer.parseInt(req.getParameter("id")));
        } else if ("update".equals(action)) {
            Paper p = new Paper(Integer.parseInt(req.getParameter("id")),
                req.getParameter("title"), req.getParameter("description"),
                Integer.parseInt(req.getParameter("duration")));
            dao.updatePaper(p);
        }
        res.sendRedirect("admin/papers.jsp");
    }
}