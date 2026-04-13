package controller;
import dao.NoticeDAO;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;

@WebServlet("/notice")
public class NoticeServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        NoticeDAO dao = new NoticeDAO();
        if ("add".equals(action)) {
            dao.addNotice(req.getParameter("title"), req.getParameter("message"));
        } else if ("delete".equals(action)) {
            dao.deleteNotice(Integer.parseInt(req.getParameter("id")));
        }
        res.sendRedirect("admin/notices.jsp");
    }
}