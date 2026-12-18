package forestrisk;

import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.*;
import javax.servlet.http.*;

public final class ArticleServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        response.setHeader("Cache-Control", "private, no-store");
        response.setHeader("X-Content-Type-Options", "nosniff");
        String view = "/WEB-INF/article.jsp";
        try {
            String raw = request.getParameter("id");
            if (raw == null || !raw.matches("[1-9][0-9]{0,9}")) throw new NumberFormatException();
            int id = Integer.parseInt(raw);
            request.setAttribute("articleId", id);
            HttpSession session = request.getSession(false);
            Object uid = session == null ? null : session.getAttribute("user_id");
            Integer userId = uid instanceof Integer && (Integer) uid > 0 ? (Integer) uid : null;
            Article article = Article.open_article(id, userId);
            if (article == null) {
                response.setStatus(404);
                request.setAttribute("error", "Το άρθρο δεν είναι διαθέσιμο.");
            } else {
                request.setAttribute("article", article);
            }
        } catch (NumberFormatException ex) {
            response.setStatus(400);
            request.setAttribute("error", "Ο σύνδεσμος του άρθρου δεν είναι έγκυρος.");
        } catch (SQLException ex) {
            log("Article database operation failed", ex);
            response.setStatus(503);
            request.setAttribute("retry", true);
            request.setAttribute("error", "Η βιβλιοθήκη άρθρων δεν είναι διαθέσιμη. Δοκιμάστε ξανά αργότερα.");
        }
        request.getRequestDispatcher(view).forward(request, response);
    }
}
