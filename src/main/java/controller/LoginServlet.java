package controller;
import dao.UserDAO;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");

        User user = new UserDAO().login(username, password);
        if (user != null) {
            HttpSession session = req.getSession();
            session.setAttribute("user", user);
            if (user.getRole().equals("admin"))
                res.sendRedirect("admin/dashboard.jsp");
            else
                res.sendRedirect("student/dashboard.jsp");
        } else {
            res.sendRedirect("index.jsp?error=Invalid+credentials");
        }
    }
}