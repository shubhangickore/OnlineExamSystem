package controller;
import dao.UserDAO;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        UserDAO dao = new UserDAO();
        if (dao.usernameExists(username)) {
            res.sendRedirect("index.jsp?error=Username+already+taken");
        } else {
            dao.register(username, password);
            res.sendRedirect("index.jsp?success=Account+created!+Please+login");
        }
    }
}