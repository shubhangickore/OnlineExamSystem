package controller;
import dao.UserDAO;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;

@WebServlet("/changePassword")
public class ChangePasswordServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        String oldPass = req.getParameter("oldPassword");
        String newPass = req.getParameter("newPassword");

        if (!user.getPassword().equals(oldPass)) {
            res.sendRedirect((user.getRole().equals("admin") ?
                "admin" : "student") + "/changePassword.jsp?error=Wrong+current+password");
            return;
        }
        new UserDAO().changePassword(user.getId(), newPass);
        // update session
        user.setPassword(newPass);
        session.setAttribute("user", user);
        String redirect = user.getRole().equals("admin") ?
            "admin/dashboard.jsp" : "student/dashboard.jsp";
        res.sendRedirect(redirect + "?success=Password+changed!");
    }
}