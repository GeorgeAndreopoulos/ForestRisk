package forestrisk;

import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.*;
import javax.servlet.http.*;

public final class BlogServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        response.setHeader("Cache-Control", "private, no-store");
        response.setHeader("X-Content-Type-Options", "nosniff");
        try {
            request.setAttribute("articles", Article.published());
        } catch (SQLException ex) {
            log("Blog database operation failed", ex);
            response.setStatus(503);
            request.setAttribute("error", "Η βιβλιοθήκη άρθρων δεν είναι διαθέσιμη. Δοκιμάστε ξανά αργότερα.");
        }
        request.getRequestDispatcher("/WEB-INF/blog.jsp").forward(request, response);
    }
}
