package filter;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebFilter;
import java.io.*;

@WebFilter("/*")
public class AuthFilter implements Filter {
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;
        String uri = request.getRequestURI();

        boolean isPublic = uri.endsWith("index.jsp") || uri.contains("/login")
                        || uri.contains("/register") || uri.endsWith(".css")
                        || uri.endsWith(".js");

        if (isPublic) { chain.doFilter(req, res); return; }

        Object user = request.getSession(false) != null ?
                      request.getSession().getAttribute("user") : null;
        if (user == null) { response.sendRedirect(request.getContextPath() + "/index.jsp"); }
        else { chain.doFilter(req, res); }
    }
}